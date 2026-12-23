package test

import (
	"context"
	"fmt"
	"io/fs"
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"testing"
	"time"

	"github.com/gruntwork-io/terratest/modules/core/v2/files"
	"github.com/gruntwork-io/terratest/modules/core/v2/random"
	"github.com/gruntwork-io/terratest/modules/terraform/v2"
	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"
)

var preventDestroy = regexp.MustCompile(`prevent_destroy\s*=\s*true`)

func copyFixture(t *testing.T, fixture string) string {
	t.Helper()
	root, err := files.CopyTerraformFolderToTemp("..", "terratest-"+fixture)
	require.NoError(t, err)
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	require.NoError(t, filepath.WalkDir(filepath.Join(root, "modules"), func(path string, d fs.DirEntry, err error) error {
		if err != nil || d.IsDir() || filepath.Ext(path) != ".tf" {
			return err
		}
		src, err := os.ReadFile(path)
		if err != nil {
			return err
		}
		return os.WriteFile(path, preventDestroy.ReplaceAll(src, []byte("prevent_destroy = false")), 0o600)
	}))
	return filepath.Join(root, "test", "fixtures", fixture)
}

func deploy(t *testing.T, fixture string, vars map[string]any) *terraform.Options {
	t.Helper()
	if os.Getenv("ARM_SUBSCRIPTION_ID") == "" {
		t.Skip("sin ARM_SUBSCRIPTION_ID: no se despliega en Azure")
	}
	suffix := strings.ToLower(random.UniqueID())
	all := map[string]any{
		"resource_group_name": fmt.Sprintf("rg-tt-%s-%s", fixture, suffix),
		"location":            location(),
		"suffix":              "tt" + suffix,
	}
	for k, v := range vars {
		all[k] = v
	}
	opts := terraform.WithDefaultRetryableErrors(t, &terraform.Options{
		TerraformBinary: "terraform",
		TerraformDir:    copyFixture(t, fixture),
		Vars:            all,
		NoColor:         true,
	})
	t.Cleanup(func() { terraform.DestroyContext(t, context.Background(), opts) })
	terraform.InitAndApplyAndIdempotentContext(t, t.Context(), opts)
	return opts
}

func location() string {
	if l := os.Getenv("TEST_LOCATION"); l != "" {
		return l
	}
	return "eastus2"
}

func status(t *testing.T, url string) int {
	t.Helper()
	req, err := http.NewRequestWithContext(t.Context(), http.MethodGet, url, nil)
	require.NoError(t, err)
	res, err := (&http.Client{Timeout: 30 * time.Second}).Do(req)
	if err != nil {
		t.Logf("%s: %v", url, err)
		return 0
	}
	defer res.Body.Close()
	return res.StatusCode
}

func TestFixturesValidate(t *testing.T) {
	for _, fixture := range []string{"base", "services", "aks"} {
		t.Run(fixture, func(t *testing.T) {
			dir := copyFixture(t, fixture)
			tf, err := filepath.Glob(filepath.Join(dir, "..", "..", "..", "modules", "*", "main.tf"))
			require.NoError(t, err)
			require.NotEmpty(t, tf)
			for _, f := range tf {
				src, err := os.ReadFile(f)
				require.NoError(t, err)
				assert.False(t, preventDestroy.Match(src), "%s conserva prevent_destroy", f)
			}
			terraform.InitAndValidateContext(t, t.Context(), &terraform.Options{TerraformBinary: "terraform", TerraformDir: dir, NoColor: true})
		})
	}
}

func TestBase(t *testing.T) {
	t.Parallel()
	opts := deploy(t, "base", nil)
	assert.Contains(t, terraform.OutputMapContext(t, t.Context(), opts, "subnet_ids"), "snet-a")
	assert.Contains(t, terraform.OutputMapContext(t, t.Context(), opts, "zone_ids"), "vault")
}

func TestServices(t *testing.T) {
	t.Parallel()
	opts := deploy(t, "services", nil)
	for _, output := range []string{"storage_url", "registry_url", "key_vault_url"} {
		code := status(t, terraform.OutputContext(t, t.Context(), opts, output))
		assert.True(t, code == 0 || code >= 400, "%s respondió %d sin credenciales", output, code)
	}
}

func TestAKS(t *testing.T) {
	if testing.Short() {
		t.Skip("lenta: solo en la suite completa")
	}
	t.Parallel()
	group := os.Getenv("TEST_AKS_ADMIN_GROUP")
	if group == "" && os.Getenv("ARM_SUBSCRIPTION_ID") != "" {
		t.Fatal("falta TEST_AKS_ADMIN_GROUP (object ID del grupo administrador)")
	}
	opts := deploy(t, "aks", map[string]any{"admin_group_object_id": group})
	issuer := strings.TrimSuffix(terraform.OutputContext(t, t.Context(), opts, "oidc_issuer_url"), "/")
	assert.Equal(t, http.StatusOK, status(t, issuer+"/.well-known/openid-configuration"))
}

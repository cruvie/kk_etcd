package config

import (
	"os"
	"path/filepath"
	"testing"
)

func TestInitConfigLoadsTOML(t *testing.T) {
	path := filepath.Join(t.TempDir(), "config.toml")
	content := []byte(`
port = 3456
debug_mode = true
root_password = "secret"

[etcd]
endpoints = ["http://127.0.0.1:2379", "http://127.0.0.1:2380"]

[jwt]
key = "test-key"
expire_time = 30
`)
	if err := os.WriteFile(path, content, 0o600); err != nil {
		t.Fatal(err)
	}

	Config = config{}
	InitConfig(path)

	if Config.Port != 3456 {
		t.Fatalf("unexpected port: %d", Config.Port)
	}
	if !Config.DebugMode {
		t.Fatal("debug mode should be enabled")
	}
	if Config.RootPassword != "secret" {
		t.Fatalf("unexpected root password: %q", Config.RootPassword)
	}
	if len(Config.Etcd.Endpoints) != 2 {
		t.Fatalf("unexpected endpoint count: %d", len(Config.Etcd.Endpoints))
	}
	if Config.JWT.Key != "test-key" || Config.JWT.ExpireTime != 30 {
		t.Fatalf("unexpected JWT config: %+v", Config.JWT)
	}
}

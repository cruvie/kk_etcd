package config

import (
	"log/slog"
	"os"

	"gitee.com/cruvie/kk_kit/go/kk_env"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
	"github.com/pelletier/go-toml/v2"
)

var Config config

const defaultConfigPath = "internal/config/config.toml"

type config struct {
	Port         int    `toml:"port"`
	DebugMode    bool   `toml:"debug_mode"`
	RootPassword string `toml:"root_password"`
	Etcd         struct {
		Endpoints []string `toml:"endpoints"`
	} `toml:"etcd"`
	JWT struct {
		Key        string `toml:"key"`
		ExpireTime int    `toml:"expire_time"`
	} `toml:"jwt"`
}

func InitConfig(configPaths ...string) {
	configPath := os.Getenv("KK_ETCD_CONFIG")
	if len(configPaths) > 0 && configPaths[0] != "" {
		configPath = configPaths[0]
	}
	if configPath == "" {
		configPath = defaultConfigPath
	}

	data, err := os.ReadFile(configPath)
	if err != nil {
		slog.Error("unable to read config file", "path", configPath, "err", err)
		panic(err)
	}

	err = toml.Unmarshal(data, &Config)
	if err != nil {
		slog.Error("unable to unmarshal config.toml", "err", err)
		panic(err)
	}
}

var LogCfg kk_stage.ConfigLog

func InitLog(stage *kk_stage.Stage) {
	if Config.DebugMode {
		kk_env.SetEnv(kk_env.Dev)
	} else {
		kk_env.SetEnv(kk_env.Prod)
	}
	LogCfg = kk_stage.ConfigLog{
		Lumberjack: kk_stage.DefaultLogConfig(consts.ServiceName),
		Format:     kk_stage.FormatJSON,
	}
	LogCfg.Init()
	if Config.DebugMode {
		LogCfg.ChangeLevel(slog.LevelDebug)
	}
}

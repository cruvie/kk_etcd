package config

import (
	"log/slog"
	"os"

	"gitee.com/cruvie/kk_kit/go/kk_env"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
	"gopkg.in/yaml.v3"
)

var Config config

const defaultConfigPath = "internal/config/config.yml"

type config struct {
	Port         int    `yaml:"Port"`
	DebugMode    bool   `yaml:"DebugMode"`
	RootPassword string `yaml:"RootPassword"`
	Etcd         struct {
		Endpoints []string `yaml:"Endpoints"`
	} `yaml:"Etcd"`
	JWT struct {
		Key        string `yaml:"Key"`
		ExpireTime int    `yaml:"ExpireTime"`
	} `yaml:"JWT"`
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

	err = yaml.Unmarshal(data, &Config)
	if err != nil {
		slog.Error("unable to unmarshal config.yaml", "err", err)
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

//go:build integration

package kk_etcd_test

import (
	"context"
	"log"
	"log/slog"
	"os"
	"testing"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
	"github.com/cruvie/kk_etcd/src_go/kk_etcd"
)

func TestSnapshot(t *testing.T) {
	closeFunc := initTestEnv()
	defer func() {
		err := closeFunc()
		if err != nil {
			log.Println(err)
		}
	}()

	mgrBackup := kk_etcd.NewBackupClient()
	pBFile, err := mgrBackup.Snapshot(context.Background(), &api_def.Snapshot_Input{})
	if err != nil {
		slog.Error("Failed to create snapshot", "err", err)
		return
	}
	workDir, _ := os.Getwd()
	backupFileName := workDir + "/" + pBFile.GetName()
	err = os.WriteFile(backupFileName, pBFile.GetFile(), 0o644)
	if err != nil {
		slog.Error("Failed to write backup data to file", "err", err)
	}
}

func TestSnapshotRestore(t *testing.T) {
	closeFunc := initTestEnv()
	defer func() {
		err := closeFunc()
		if err != nil {
			log.Println(err)
		}
	}()
	mgrBackup := kk_etcd.NewBackupClient()
	err, response := mgrBackup.SnapshotRestore(context.Background(), &api_def.SnapshotRestore_Input{})
	if err != nil {
		log.Println(err)
	}
	log.Println(response)
}

func TestSnapshotInfo(t *testing.T) {
	closeFunc := initTestEnv()
	defer func() {
		err := closeFunc()
		if err != nil {
			log.Println(err)
		}
	}()
	mgrBackup := kk_etcd.NewBackupClient()
	snapshotPath := os.Getenv("KK_ETCD_TEST_SNAPSHOT")
	if snapshotPath == "" {
		t.Skip("KK_ETCD_TEST_SNAPSHOT is not configured")
	}
	bytes, err := os.ReadFile(snapshotPath)
	if err != nil {
		slog.Error("Failed to read file", "err", err)
	}
	response, err := mgrBackup.SnapshotInfo(context.Background(), &api_def.SnapshotInfo_Input{File: bytes})
	if err != nil {
		log.Println(err)
		return
	}
	log.Println(response.GetInfo())
}

func TestAllKVsBackup(t *testing.T) {
	closeFunc := initTestEnv()
	defer func() {
		err := closeFunc()
		if err != nil {
			log.Println(err)
		}
	}()
	mgrBackup := kk_etcd.NewBackupClient()
	pbFile, err := mgrBackup.AllKVsBackup(context.Background(), &api_def.AllKVsBackup_Input{})
	if err != nil {
		log.Println(err)
		return
	}
	log.Println(pbFile.GetName())
	log.Println(string(pbFile.GetFile()))
}

func TestAllKVsRestore(t *testing.T) {
	closeFunc := initTestEnv()
	defer func() {
		err := closeFunc()
		if err != nil {
			log.Println(err)
		}
	}()
	mgrBackup := kk_etcd.NewBackupClient()
	jsonStr := `{"ListKV":[{"Key":"testkvbackup1","Value":"{\"UserName\":\"ww\",\"Password\":\"$2a$04$qM0YyMWVX0yz/rcVco8H/OVFBeYh/Wbc0drklFfS29BsDTekuK\"}","Key":"testkvbackup2","Value":"dsafsd\ndasfsdf"}]}`

	err, response := mgrBackup.AllKVsRestore(context.Background(), &api_def.AllKVsRestore_Input{File: []byte(jsonStr)})
	if err != nil {
		log.Println(err)
		return
	}
	log.Println(response)
}

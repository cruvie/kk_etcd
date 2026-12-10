package roleDelete

import (
	"context"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func (x *Api) Service(stage *kk_stage.Stage) error {
	span := stage.StartTrace("service")
	defer span.End()

	_, err := global_model.GetClient(stage).RoleDelete(context.Background(), x.In.GetName())
	if err != nil {
		return err
	}
	return nil
}

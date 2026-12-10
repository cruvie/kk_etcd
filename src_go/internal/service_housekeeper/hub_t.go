package service_housekeeper

import (
	"encoding/json"

	"gitee.com/cruvie/kk_kit/go/kk_sync"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"google.golang.org/protobuf/encoding/protojson"
)

type hubT struct {
	*kk_sync.Map[string, *kk_sync.Slice[*models.PBServiceRegistration]]
}

func newHubT() *hubT {
	return &hubT{
		Map: kk_sync.NewMap[string, *kk_sync.Slice[*models.PBServiceRegistration]](),
	}
}

func (x *hubT) MarshalJSON() ([]byte, error) {
	m := make(map[string][]json.RawMessage)
	data := x.Data()
	for k, v := range data {
		for _, registration := range v.Data() {
			raw, err := protojson.Marshal(registration)
			if err != nil {
				return nil, err
			}
			m[k] = append(m[k], json.RawMessage(raw))
		}
	}

	return json.Marshal(m)
}

func (x *hubT) UnmarshalJSON(b []byte) error {
	tmp := make(map[string][]json.RawMessage)
	if err := json.Unmarshal(b, &tmp); err != nil {
		return err
	}

	for k, rawList := range tmp {
		slice := kk_sync.NewSlice[*models.PBServiceRegistration]()
		for _, raw := range rawList {
			registration := &models.PBServiceRegistration{}
			if err := protojson.Unmarshal(raw, registration); err != nil {
				return err
			}
			slice.Append(registration)
		}
		x.Set(k, slice)
	}

	return nil
}

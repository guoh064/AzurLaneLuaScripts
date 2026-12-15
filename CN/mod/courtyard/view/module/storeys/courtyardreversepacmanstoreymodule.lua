local slot0_0
slot0_0 = class("CourtYardReversePacmanStoreyModule", import(".CourtYardStoreyModule"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.bg.localScale = Vector3(1, 1, 1)
end

slot0_0.GetDefaultBgm = function(slot0)
	return pg.voice_bgm.ReversePacmanHomeScene.default_bgm
end

slot0_0.InitPedestalModule = function(slot0)
	slot0.pedestalModule = CourtYardReversePacmanPedestalModule.New(slot0.data, slot0.bg)
end

return slot0_0

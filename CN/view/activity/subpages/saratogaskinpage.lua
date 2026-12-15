local slot0_0
slot0_0 = class("SaratogaSkinPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.shopBtn = slot0.bg:Find("btn_list/shop")
	slot0.fightBtn = slot0.bg:Find("btn_list/fight")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
			warp = NewShopsScene.TYPE_ACTIVITY,
			actId = slot0_1.activity.id
		})
	end)
	onButton(slot0_1, slot0_1.fightBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end)
end

return slot0_0

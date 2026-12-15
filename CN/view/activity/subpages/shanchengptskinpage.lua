slot0 = class("ShanChengPtSkinPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.shop = slot0.bg:Find("go")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot5, slot1_1
	slot1_1 = getProxy(ActivityProxy)
	slot5 = slot0_1.activity
	slot1_1 = slot1_1:GetShopActivityByRes(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot5:getConfig("config_client").pt_id
	}))

	onButton(slot0_1, slot0_1.shop, function ()
		local slot4
		slot4 = slot1_1

		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
			warp = NewShopsScene.TYPE_ACTIVITY,
			actId = slot4 and slot1_1.id
		})
	end)
end

return slot0

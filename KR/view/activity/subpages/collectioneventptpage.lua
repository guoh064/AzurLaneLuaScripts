slot0 = class("CollectionEventPtPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.helpBtn = slot0.bg:Find("help")
	slot0.shopBtn = slot0.bg:Find("shop")
	slot0.eventBtn = slot0.bg:Find("event")
	slot0.resTF = slot0.bg:Find("res")
	slot0.resIcon = slot0.resTF:Find("icon"):GetComponent(typeof(Image))
	slot0.resNum = slot0.resTF:Find("num"):GetComponent(typeof(Text))
end

slot0.OnDataSetting = function(slot0)
	slot0.shopId = slot0.activity:getConfig("config_client").shopActID
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.commission_event_tip.tip
		})
	end)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
			warp = NewShopsScene.TYPE_ACTIVITY,
			actId = slot0_1.shopId
		})
	end)
	onButton(slot0_1, slot0_1.eventBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
	end)

	slot1 = getProxy(PlayerProxy):getData().id

	if PlayerPrefs.GetInt("ACTIVITY_TYPE_EVENT_" .. slot0_1.activity.id .. "_" .. slot1) == 0 then
		PlayerPrefs.SetInt("ACTIVITY_TYPE_EVENT_" .. slot0_1.activity.id .. "_" .. slot1, 1)
		getProxy(ActivityProxy):updateActivity(slot0_1.activity)
	end
end

slot0.OnUpdateFlush = function(slot0)
	slot0.resNum.text = getProxy(ShopsProxy):getActivityShopById(slot0.shopId):GetResList()[1]:getOwnedCount()
end

return slot0

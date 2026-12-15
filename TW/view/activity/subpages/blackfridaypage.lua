local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("BlackFridayPage", import("...base.BaseActivityPage"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0.OnInit = function(slot0)
	slot0.shopBtn = slot0._tf:Find("AD/shop_btn")
	slot0.uiList = UIItemList.New(slot0._tf:Find("AD/list"), slot0._tf:Find("AD/list/award"))
	slot0.finishCntTxt = slot0._tf:Find("AD/Text"):GetComponent(typeof(Text))
	slot0.helpBtn = slot0._tf:Find("AD/help")
end

slot0.OnDataSetting = function(slot0)
	local slot1
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end

	slot0.endTime = slot0.activity.stopTime
	slot1 = slot0.activity:getConfig("config_client")

	if slot1 and slot1[1] and type(slot1[1]) == "table" then
		slot0.endTime = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1[1])
	end
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	if not IsNil(slot0_1.helpBtn) then
		onButton(slot0_1, slot0_1.helpBtn, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.blackfriday_help.tip
			})
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.shopBtn, function ()
		if slot0_1.endTime <= pg.TimeMgr.GetInstance():GetServerTime() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP, {
				page = NewSkinShopScene.PAGE_RETURN
			})
		end
	end, SFX_PANEL)

	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAward(slot1 + 1, slot2)
		end
	end)
end

slot0.GetState = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1 <= slot0.finishCnt
	slot4 = table.contains(slot0.finishList, slot0.ptData.targets[slot1])

	if slot4 then
		return slot3_0
	elseif not slot4 and slot2 then
		return slot2_0
	else
		return slot1_0
	end
end

slot0.UpdateAward = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot4_1
	slot3 = slot0_1.awards[slot1_1]
	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot2, slot4_1)
	setActive(slot2:Find("icon_bg/count"), slot4_1.count > 0)

	slot2:Find("icon_bg/frame"):GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)
	slot5 = slot0_1:GetState(slot1_1)

	setActive(slot2:Find("got"), slot5 == slot3_0)
	setActive(slot2:Find("get"), slot5 == slot2_0)
	setActive(slot2:Find("lock"), slot5 == slot1_0)

	if slot5 == slot2_0 then
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot0_1.ptData.targets[slot1_1]
			})
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot4_1)
		end, SFX_PANEL)
	end
end

slot0.OnUpdateFlush = function(slot0)
	slot0.awards = slot0.ptData.dropList
	slot0.finishCnt = slot0.ptData.count
	slot0.finishList = slot0.ptData.activity.data1_list
	slot0.finishCntTxt.text = "X" .. slot0.finishCnt

	slot0.uiList:align(#slot0.awards)
end

slot0.OnDestroy = function(slot0)
end

return slot0

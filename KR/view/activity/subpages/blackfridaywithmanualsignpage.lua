local slot0_0
slot0_0 = class("BlackFridayWithManualSignPage", import(".BlackFridayPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.signList = UIItemList.New(slot0._tf:Find("AD/singlist"), slot0._tf:Find("AD/singlist/Award"))
	slot0.signBtn = slot0._tf:Find("AD/signBtn")

	setText(slot0.signBtn:Find("Text"), i18n("SkinMagazinePage2_tip"))
end

slot0_0.GetPageLink = function(slot0)
	return {
		slot0.activity:getConfig("config_client")[2]
	}
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)

	slot0.signInActId = slot0.activity:getConfig("config_client")[2]
end

slot0_0.FlushSignBtn = function(slot0_1)
	local slot1_1
	slot1_1 = getProxy(ActivityProxy):getActivityById(slot0_1.signInActId)

	onButton(slot0_1, slot0_1.signBtn, function ()
		slot0_1:Sign(slot1_1)
	end, SFX_PANEL)
	setActive(slot0_1.signBtn, not (not slot1_1 or slot1_1:isEnd()) and slot1_1:AnyAwardCanGet())
end

slot0_0.FlushSignActivity = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0.signInActId)

	if not slot1 or slot1:isEnd() then
		slot0:FlushEmptyList()
	else
		slot0:FlushSignList(slot1)
	end
end

slot0_0.FlushEmptyList = function(slot0)
	slot0.signList:align(0)
end

slot0_0.FlushSignList = function(slot0_1, slot1_1)
	local slot3, slot5, slot2_1, slot4_1, slot6_1
	slot2_1 = slot1_1:GetDropList()
	slot3 = slot1_1:GetCanGetAwardIndexList()
	slot4_1 = {}
	slot5 = slot1_1:getConfig("config_client")
	slot6_1 = type(slot5)
	slot6_1 = slot6_1 == "table" and slot5 or {}

	slot0_1.signList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1:GetAwardState(slot1 + 1)

			slot0_1:UpdateSignAward(slot1_1, slot3, slot2_1[slot1 + 1], slot2)

			if slot3 == ManualSignActivity.STATE_GOT then
				table.insert(slot4_1, slot6_1[slot1 + 1])
			end
		end
	end)
	slot0_1.signList:align(#slot2_1)
	slot0_1:TryPlayStory(slot4_1)
end

slot0_0.TryPlayStory = function(slot0, slot1)
	local slot2
	if #slot1 <= 0 then
		return
	end

	slot2 = _.select(slot1, function (slot0)
		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0)
	end)

	if #slot2 > 0 then
		pg.NewStoryMgr.GetInstance():SeriesPlay(slot2)
	end
end

slot0_0.UpdateSignAward = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	updateDrop(slot4, slot3)
	setActive(slot4:Find("got"), slot2_1 == ManualSignActivity.STATE_GOT)
	setActive(slot4:Find("get"), slot2_1 == ManualSignActivity.STATE_CAN_GET)
	onButton(slot0_1, slot4, function ()
		if slot2_1 == ManualSignActivity.STATE_CAN_GET then
			slot0_1:Sign(slot1_1)
		end
	end, SFX_PANEL)
end

slot0_0.Sign = function(slot0, slot1)
	pg.m02:sendNotification(GAME.ACT_MANUAL_SIGN, {
		activity_id = slot1.id,
		cmd = ManualSignActivity.OP_GET_AWARD
	})
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	slot0:FlushSignActivity()
	slot0:FlushSignBtn()
end

return slot0_0

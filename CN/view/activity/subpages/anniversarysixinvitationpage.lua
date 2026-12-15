slot0 = class("AnniversarySixInvitationPage", import("...base.BaseActivityPage"))

slot0.OnDataSetting = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.rtMarks = slot1:Find("AD/progress")
	slot1 = slot0_1._tf
	slot0_1.rtFinish = slot1:Find("AD/award")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("AD/btn_list")

	onButton(slot0_1, slot1:Find("go"), function ()
		local slot0, slot1
		slot1 = getProxy(ActivityProxy)
		slot0 = underscore.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP), function (slot0)
			return slot0:getConfig("config_id") == 3
		end)

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND)

		if slot1 and not slot1:isEnd() then
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.ANNIVERSARY_ISLAND_SEA, {
				wraps = SixthAnniversaryIslandScene.SHOP
			})
		else
			slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
				mediator = SixthAnniversaryIslandShopMediator,
				viewComponent = SixthAnniversaryIslandShopLayer
			}))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1
		})
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot4, slot6, slot11
	slot1, slot2 = slot0.ptData:GetResProgress()
	slot3 = slot0.ptData:CanGetAward()
	slot4 = slot0.ptData:CanGetNextAward()
	slot5 = slot0._tf:Find("AD/btn_list")

	setActive(slot5:Find("get"), slot3)
	setActive(slot5:Find("got"), not slot4)
	setActive(slot5:Find("go"), not slot3 and slot4)

	slot1 = (not slot4 or math.min(slot1, slot2)) and slot2 + 1
	slot6 = slot0.rtMarks.childCount

	for slot10 = 1, slot6 do
		slot11 = slot0.rtMarks:GetChild(slot10 - 1)

		setActive(slot11:Find("mark"), slot10 < slot1)
		setActive(slot11:Find("icon"), slot10 == slot1)
	end

	setGray(slot0.rtFinish:Find("Image"), not slot4)
	setActive(slot0.rtFinish:Find("got"), not slot4)
end

return slot0

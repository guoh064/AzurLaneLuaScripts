local slot0_0, slot1_0
slot0_0 = class("RyzaPtRePage", import("view.activity.CorePage.CorePtTemplatePage"))
slot1_0 = 9

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.kalaSpine = slot0.bg:Find("shadow/kala")
	slot0.kalaAnim = slot0.kalaSpine:GetComponent("SpineAnimUI")
	slot0.puniSpine = slot0.bg:Find("puni")
	slot0.puniAnim = slot0.puniSpine:GetComponent("SpineAnimUI")
	slot0.feedBtn = slot0.bg:Find("feed_btn")
	slot0.clickMask = slot0.bg:Find("click_mask")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	slot0_1:InitAnimData()
	onButton(slot0_1, slot0_1.feedBtn, function ()
		local slot0, slot1, slot3, slot6, slot7_2
		slot0 = {}

		table.insert(slot0, function (slot0)
			slot0_1:PlayFeedAnim(slot0)
		end)

		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
			{
				slot1.type,
				slot1.id,
				slot1.count
			}
		})

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})
		end)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1
	slot0_0.super.OnUpdateFlush(slot0)

	slot1 = slot0.ptData:GetLevelProgress()

	if isActive(slot0.getBtn) and slot0.specialPhase[slot1] then
		setActive(slot0.getBtn, false)
		setActive(slot0.feedBtn, true)
	else
		setActive(slot0.feedBtn, false)
	end
end

slot0_0.UpdateSpineIdle = function(slot0, slot1)
	slot0.kalaAnim:SetAction("pt_ui", 0)

	if slot0.puniPhaseCfg[#slot0.puniPhaseCfg] < slot1 then
		slot3, slot4, slot5 = slot0:GetAnimName(slot0.puniPhaseCfg[math.random(#slot0.puniPhaseCfg)])

		slot0.puniAnim:SetAction(slot3, 0)
		slot0:PlayIdleFeedAnim(slot4, slot5)
	else
		slot0.puniAnim:SetAction(slot0:GetAnimName(), 0)
	end
end

slot0_0.PlayIdleFeedAnim = function(slot0_1, slot1, slot2_1)
	slot0_1:PlayKalaAnim()
	slot0_1.puniAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.puniAnim:SetActionCallBack(nil)
			slot0_1.puniAnim:SetAction(slot2_1, 0)
		end
	end)
	slot0_1.puniAnim:SetAction(slot1, 0)
end

slot0_0.PlayFeedAnim = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.clickMask, true)

	slot2 = pg.UIMgr.GetInstance()

	slot2:OverlayPanel(slot0_1.clickMask)
	slot0_1:PlayKalaAnim()
	slot0_1:PlayPuniChangeAnim(function ()
		setActive(slot0_1.clickMask, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.clickMask, slot0_1.bg)

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.PlayKalaAnim = function(slot0_1, slot1_1)
	slot0_1.kalaAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.kalaAnim:SetActionCallBack(nil)
			slot0_1.kalaAnim:SetAction("pt_ui", 0)

			if slot1_1 then
				slot1_1()
			end
		end
	end)
	slot0_1.kalaAnim:SetAction("event_weishi", 0)
end

slot0_0.PlayPuniChangeAnim = function(slot0_1, slot1_1)
	local slot2, slot3, slot4_1
	slot2, slot3, slot4_1 = slot0_1:GetAnimName()

	slot0_1.puniAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.puniAnim:SetActionCallBack(nil)
			slot0_1.puniAnim:SetAction(slot4_1, 0)

			if slot1_1 then
				slot1_1()
			end
		end
	end)
	slot0_1.puniAnim:SetAction(slot3, 0)
end

slot0_0.InitAnimData = function(slot0)
	local slot3, slot8
	slot0.puniPhaseCfg = slot0.activity:getConfig("config_client").puni_phase
	slot0.specialPhase = {}

	for slot4, slot5 in ipairs(slot0.puniPhaseCfg) do
		slot0.specialPhase[slot5] = true
	end

	slot0.phase2anims = {}
	slot1, slot2 = slot0.ptData:GetLevelProgress()
	slot3 = 1

	for slot7 = 1, slot0.puniPhaseCfg[#slot0.puniPhaseCfg] do
		slot8 = {}

		table.insert(slot8, "normal_" .. slot3)

		if slot0.specialPhase[slot7] then
			table.insert(slot8, "action" .. slot3)
			table.insert(slot8, "normal_" .. slot3 + 1)

			slot3 = slot3 + 1
		end

		table.insert(slot0.phase2anims, slot8)
	end
end

slot0_0.GetAnimName = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1 and slot1 or slot0.ptData:GetLevelProgress()

	if slot0.puniPhaseCfg[#slot0.puniPhaseCfg] < slot2 then
		return "normal_" .. math.random(slot1_0)
	else
		slot3 = slot0.phase2anims[slot2]

		return slot3[1], slot3[2], slot3[3]
	end
end

slot0_0.OnShowFlush = function(slot0)
	slot0:UpdateSpineIdle(slot0.ptData:GetLevelProgress())
end

slot0_0.OnDestroy = function(slot0)
	if isActive(slot0.clickMask) then
		setActive(slot0.clickMask, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.clickMask, slot0.bg)
	end
end

return slot0_0

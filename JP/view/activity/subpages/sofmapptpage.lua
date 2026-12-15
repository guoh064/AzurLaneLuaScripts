local slot0_0
slot0_0 = class("SofmapPTPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.FADE_TIME = 0.5
slot0_0.SHOW_TIME = 1
slot0_0.FADE_OUT_TIME = 0.5
slot0_0.SpineActionByStep = {
	4,
	8,
	12,
	16,
	20
}

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3, slot1_1
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1_1 = slot0_1.bg
	slot0_1.shop = slot1_1:Find("shop")
	slot0_1.shopAnim = GetComponent(slot0_1.shop, "SpineAnimUI")
	slot1_1 = slot0_1.bg
	slot0_1.sdContainer = slot1_1:Find("sdcontainer")
	slot0_1.spine = nil
	slot1_1 = GetSpineRequestPackage.New("mingshi_5", function (slot0)
		local slot1
		SetParent(slot0, slot0_1.sdContainer)

		slot0_1.spine = slot0
		slot0_1.spine.transform.localScale = Vector3.one
		slot1 = slot0_1.spine:GetComponent("SpineAnimUI")

		if slot1 then
			slot1:SetAction("stand", 0)
		end

		slot0_1.spineLRQ = nil
	end)
	slot0_1.spineLRQ = slot1_1:Start()
	slot3 = slot0_1.bg

	onButton(slot0_1, slot3:Find("sdBtn"), function ()
		slot0_1:showBubble()
	end, SFX_PANEL)

	slot1_1 = slot0_1.bg
	slot0_1.levelBtn = slot1_1:Find("level_btn")
	slot1_1 = slot0_1.bg
	slot0_1.ptBtn = slot1_1:Find("pt_btn")
	slot1_1 = slot0_1.bg
	slot0_1.bubble = slot1_1:Find("bubble")
	slot1_1 = slot0_1.bubble
	slot0_1.bubbleText = slot1_1:Find("Text")
	slot0_1.bubbleCG = GetComponent(slot0_1.bubble, "CanvasGroup")
	slot0_1.showBubbleTag = false

	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1,
			callback = function ()
				slot0_1:showBubble(i18n("sofmapsd_3"))
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.levelBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.sofmap_attention.tip
		})
	end, SFX_PANEL)

	slot1_1 = resDrop

	onButton(slot0_1, slot0_1.ptBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = slot1_1
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, (slot3 >= 1 and setColorStr(slot1, "#68E9F4FF") or slot1) .. "/" .. slot2)

	slot4, slot5, slot6 = slot0.ptData:GetLevelProgress()

	if slot4 <= slot0_0.SpineActionByStep[1] then
		slot0.shopAnim:SetAction("stand2", 0)
	elseif slot4 <= slot0_0.SpineActionByStep[2] then
		slot0.shopAnim:SetAction("stand1", 0)
	elseif slot4 <= slot0_0.SpineActionByStep[3] then
		slot0.shopAnim:SetAction("stand1x2", 0)
	elseif slot4 <= slot0_0.SpineActionByStep[4] then
		slot0.shopAnim:SetAction("stand1x4", 0)
	elseif slot4 <= slot0_0.SpineActionByStep[5] then
		slot0.shopAnim:SetAction("stand1x8", 0)
	end

	if not slot0.showBubbleTag then
		slot0:showBubble()

		slot0.showBubbleTag = true
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.spineLRQ then
		slot0.spineLRQ:Stop()

		slot0.spineLRQ = nil
	end

	if slot0.spine then
		slot0.spine.transform.localScale = Vector3.one

		pg.PoolMgr.GetInstance():ReturnSpineChar("mingshi_5", slot0.spine)

		slot0.spine = nil
	end
end

slot0_0.showBubble = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = nil

	if not slot1 then
		if isActive(slot0_1.battleBtn) then
			slot2 = i18n("sofmapsd_1")
		elseif isActive(slot0_1.getBtn) then
			slot2 = i18n("sofmapsd_2")
		elseif isActive(slot0_1.gotBtn) then
			slot2 = i18n("sofmapsd_4")
		end
	else
		slot2 = slot1
	end

	setText(slot0_1.bubbleText, slot2)

	slot3_1 = function(slot0)
		slot0_1.bubbleCG.alpha = slot0

		setLocalScale(slot0_1.bubble, Vector3.one * slot0)
	end

	slot4_1 = function()
		local slot0
		slot0 = LeanTween.value(go(slot0_1.bubble), 1, 0, slot0_0.FADE_OUT_TIME)
		slot0 = slot0:setOnUpdate(System.Action_float(slot3_1))

		slot0:setOnComplete(System.Action(function ()
			setActive(slot0_1.bubble, false)
		end))
	end

	LeanTween.cancel(go(slot0_1.bubble))
	setActive(slot0_1.bubble, true)

	slot5 = LeanTween.value(go(slot0_1.bubble), 0, 1, slot0_0.FADE_TIME)
	slot5 = slot5:setOnUpdate(System.Action_float(slot3_1))

	slot5:setOnComplete(System.Action(function ()
		LeanTween.delayedCall(go(slot0_1.bubble), slot0_0.SHOW_TIME, System.Action(slot4_1))
	end))
end

return slot0_0

local slot0_0
slot0_0 = class("ALYPtPage", import("..CorePageNewPtTemplatePage"))

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_0.super.OnInit(slot0_1)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("bg/Image_back")
	slot0_1.anim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1.anim

	slot1:Play("anim_AlyptPage_BackImage")

	slot1 = slot0_1.anim
	slot0_1.animEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetStartEvent(function ()
		slot0_1._tf:GetComponent(typeof(Animation)):Play("anim_AlyptPage_In")
	end)

	slot1 = slot0_1._tf
	slot0_1._tfanim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tfanim
	slot0_1._tfanimEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1._tfanimEvent

	slot1:SetEndEvent(function ()
		setActive(slot0_1._tf:Find("bg/Image_back_Loop"), true)
		setActive(slot0_1._tf:Find("bg/VX"), true)
	end)

	slot0_1.itemAlpha = 0

	setCanvasGroupAlpha(slot0_1.awardTpl, slot0_1.itemAlpha)

	slot1 = slot0_1._tf
	slot0_1.awardanimEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.awardanimEvent

	slot1:SetTriggerEvent(function (slot0)
		slot0_1.itemAlpha = 1

		setCanvasGroupAlpha(slot0_1.awardTpl, slot0_1.itemAlpha)

		for slot5 = 0, slot0_1.content.transform.childCount - 1 do
			local slot6_2
			slot6_2 = slot0_1.content
			slot6_2 = slot6_2:GetChild(slot5)

			onDelayTick(function ()
				if slot0_1._state == slot0_0.STATES.DESTROY then
					return
				end

				setCanvasGroupAlpha(slot6_2, slot0_1.itemAlpha)
				quickPlayAnimation(slot6_2, "anim_AlyptPage_awardtpl_In")
			end, 0.08)
		end

		onDelayTick(function ()
			if slot0_1._state == slot0_0.STATES.DESTROY then
				return
			end

			quickPlayAnimation(slot0_1.sptf, "anim_AlyptPage_sp_award_In")
		end, 0.08)
	end)
end

slot0_0.UpdateAward = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot4_1
	slot3 = slot1 + 1
	slot4_1 = slot0_1.awardList[slot3].drop

	updateDrop(slot2:Find("icon"), slot4_1)
	setText(slot2:Find("pt"), slot0_1.awardList[slot3].target)

	slot5 = slot3 <= slot0_1.ptData:GetLevel()
	slot6 = not slot5 and slot3 <= slot0_1.ptData:GetMaxAvailableTargetIndex()

	setText(slot2:Find("got/got_text"), i18n("yumia_pt_4"))
	setActive(slot2:Find("got"), slot5)
	setActive(slot2:Find("get"), slot6)
	setActive(slot2:Find("lock"), not slot5 and not slot6)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	setText(slot0._tf:Find("Text (Legacy)", slot0.shopBtn), i18n("yumia_pt_3"))
	setText(slot0._tf:Find("Text (Legacy)", slot0.getBtn), i18n("yumia_pt_2"))
	setText(slot0.bg:Find("rule_bg/rule_text"), i18n("yumia_pt_1"))
	setText(slot0._tf:Find("pt_bg/Text (Legacy)", slot0.bg), i18n("yumia_pt_tip"))
end

slot0_0.UpdateNextAward = function(slot0, slot1)
	slot1 = math.min(slot1, 1)

	for slot5, slot6 in pairs(slot0.importantPos) do
		if slot1 + slot0_0.AWARD_OFFSET < slot6.pos then
			slot0:UpdateAward(slot6.index - 1, slot0.spAward)

			break
		elseif slot5 == #slot0.importantPos then
			slot0:UpdateAward(slot6.index - 1, slot0.spAward)
		end
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1
	slot1 = slot0_0.OFFSET * slot0.ptData:GetLevel()

	if isActive(slot0._tf) then
		slot0.scrollCom:ScrollTo(math.clamp(slot0.scrollCom:HeadIndexToValue(slot0.ptData:GetLevel()) / slot0.impTotalPos + slot1, 0, 1), true)
	end

	setText(slot0.get, i18n("word_got_pt"))
	setText(slot0.ptCount, slot0.ptData.count)
end

slot0_0.OnHideFlush = function(slot0_1)
	onDelayTick(function ()
		for slot3 = 0, slot0_1.content.transform.childCount - 1 do
			slot0_1.content:GetChild(slot3):GetComponent(typeof(Animation)):Stop()
			setCanvasGroupAlpha(slot0_1.content:GetChild(slot3), 0)
		end
	end, 0.08)
	onDelayTick(function ()
		setCanvasGroupAlpha(slot0_1.sptf, 0)
	end, 0.08)
end

return slot0_0

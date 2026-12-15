local slot0, slot1_0
slot0 = class("ChildishnessSchoolPtPage", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ChildishnessSchoolPtPage"
end

slot0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.scrollPanel = slot0._tf:Find("window/panel")
	slot0.UIlist = UIItemList.New(slot0._tf:Find("window/panel/list"), slot0._tf:Find("window/panel/list/item"))
	slot0.ptTF = slot0._tf:Find("window/top/pt")
	slot0.totalTxt = slot0._tf:Find("window/top/pt/Text"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.getBtn = slot0._tf:Find("window/btn_get")
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1.anim:Play("anim_kinder_schoolPT_out")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1.anim:Play("anim_kinder_schoolPT_out")
	end, SFX_PANEL)
	slot0_1:Show()

	slot0_1.anim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1.anim:GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:closeView()
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.Show = function(slot0)
	slot0:UpdatePtData()
	slot0:updateResIcon(slot0.ptData:GetRes(), slot0.ptData.type)
	slot0:UpdateList(slot0.ptData.dropList, slot0.ptData.targets, slot0.ptData.level)

	slot0.totalTxt.text = slot0.ptData.count

	Canvas.ForceUpdateCanvases()
end

slot0.UpdateList = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	assert(#slot1_1 == #slot2_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot6
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot1_1[slot1 + 1]

			setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)
			setText(slot2:Find("target/Text"), slot2_1[slot1 + 1])

			if slot2:Find("target/icon") then
				if slot0_1.resIcon == "" then
					slot0_1.resIcon = nil
				end

				if slot0_1.resIcon then
					LoadImageSpriteAsync(slot0_1.resIcon, "", slot2:Find("target/icon"), false)
				end

				setActive(slot2:Find("target/icon"), slot0_1.resIcon)
			end

			slot5_2 = Drop.Create(slot3)

			updateDrop(slot2:Find("award/mask"), slot5_2, {
				hideName = true
			})

			if slot5_2.type == DROP_TYPE_ITEM and slot5_2:getSubClass():getConfig("type") == 9 then
				setActive(slot2:Find("award/specialFrame"), true)
			else
				setActive(slot2:Find("award/specialFrame"), false)
			end

			onButton(slot0_1, slot2:Find("award"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)

			slot6 = slot0_1.ptData:GetDroptItemState(slot1 + 1)

			if slot6 == ActivityPtData.STATE_LOCK then
				setActive(slot2:Find("mask_get"), false)
				setActive(slot2:Find("mask_got"), false)
			elseif slot6 == ActivityPtData.STATE_CAN_GET then
				setActive(slot2:Find("mask_get"), true)
				setActive(slot2:Find("mask_got"), false)
			else
				setActive(slot2:Find("mask_get"), false)
				setActive(slot2:Find("mask_got"), true)
			end
		end
	end)
	slot0_1.UIlist:align(#slot1_1)

	slot4 = slot0_1.scrollPanel:GetComponent("ScrollRect")

	scrollTo(slot0_1.scrollPanel, 0, 1 - slot3 * 145 / (#slot2_1 * 145 - 7 - 591))

	if slot0_1.ptData:CanGetAward() then
		setActive(slot0_1.getBtn, true)
		onButton(slot0_1, slot0_1.getBtn, function ()
			local slot0, slot1, slot3, slot5, slot8, slot9_2
			slot0 = {}
			slot1 = {}
			slot3 = slot0_1.ptData:GetCurrLevel()

			for slot7 = slot0_1.ptData:GetLevel() + 1, slot3 do
				slot8 = slot1_1[slot7]
				slot9_2 = false

				for slot13, slot14 in pairs(slot1) do
					if slot14[1] == slot8[1] and slot14[2] == slot8[2] then
						slot9_2 = true
						slot14[3] = slot14[3] + slot8[3]

						break
					end
				end

				if not slot9_2 then
					table.insert(slot1, slot8)
				end
			end

			slot5 = getProxy(PlayerProxy):getRawData()
			slot8, slot9_2 = Task.StaticJudgeOverflow(slot5.gold, slot5.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot1)

			if slot8 then
				table.insert(slot0, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("award_max_warning"),
						items = slot9_2,
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot0, function ()
				local slot0
				slot0 = slot0_1.ptData:GetCurrTarget()

				slot0_1:emit(ChildishnessSchoolPtMediator.EVENT_PT_OPERATION, {
					cmd = 4,
					activity_id = slot0_1.ptData:GetId(),
					arg1 = slot0
				})
			end)
		end, SFX_PANEL)
	else
		setActive(slot0_1.getBtn, false)
		removeOnButton(slot0_1.getBtn)
	end
end

slot1_0 = {
	nil,
	true,
	false,
	false,
	false,
	false
}

slot0.updateResIcon = function(slot0, slot1, slot2)
	if defaultValue(slot1_0[slot2], true) then
		slot0.resIcon = slot1:getIcon()
	end

	setActive(slot0.ptIcon, slot0.resIcon)

	if slot0.resIcon then
		LoadImageSpriteAsync(slot0.resIcon, "", slot0.totalTitleIcon, false)
	end
end

slot0.UpdatePtData = function(slot0)
	slot0.ptData = ActivityPtData.New(getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_PT_ACT_ID))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0

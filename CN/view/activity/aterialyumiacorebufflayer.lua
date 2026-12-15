slot0 = class("AterialYumiaCoreBuffLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AterialYumiaCoreBuffLayer"
end

slot0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
	slot0.config = slot1:getConfig("config_client").core_tasks
end

slot0.init = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.rtBg = slot1:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.btnReturn = slot1:Find("adapt/bottom/btn_return")

	onButton(slot0_1, slot0_1.btnReturn, function ()
		if slot0_1.inAnim then
			return
		end

		slot0_1.inAnim = true

		quickPlayAnimation(slot0_1._tf, "Anim_AteriaYumiaCoreBuffLayer_Out")
	end, SFX_CANCEL)

	slot1 = slot0_1._tf
	slot0_1.rtUpgrade = slot1:Find("upgrade")

	setActive(slot0_1.rtUpgrade, false)

	slot3 = slot0_1.rtUpgrade

	onButton(slot0_1, slot3:Find("top/btn_back"), function ()
		if slot0_1.inAnim then
			return
		end

		slot0_1.inAnim = true

		quickPlayAnimation(slot0_1.rtUpgrade, "Anim_AteriaYumiaCoreBuffLayer_upgrade_Out")
	end, SFX_CANCEL)

	slot1 = slot0_1.rtUpgrade
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetEndEvent(function ()
		slot0_1.inAnim = false

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.rtUpgrade, slot0_1._tf)
		setActive(slot0_1.rtUpgrade, false)
	end)

	slot1 = slot0_1._tf
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetEndEvent(function ()
		slot0_1.inAnim = false

		slot0_1:closeView()
	end)
end

slot0.didEnter = function(slot0)
	slot0:UpdateView()
end

slot0.UpdateView = function(slot0_1)
	local slot8, slot12
	for slot4_1, slot5 in ipairs(slot0_1.config) do
		local slot6_1
		slot6_1 = {}

		for slot10, slot11 in ipairs(slot5) do
			slot12 = getProxy(TaskProxy):getTaskVO(slot11)

			if slot12 and slot12:isReceive() then
				table.insert(slot6_1, slot12)
			end
		end

		slot8 = slot0_1.rtBg
		slot8 = slot8:Find(tostring(slot4_1))

		setText(slot8:Find("name/Text"), i18n("yumia_buff_name_" .. slot4_1))
		setText(slot8:Find("name/level"), string.format("LV.<size=30>%s</size>", #slot6_1))
		UIItemList.StaticAlign(slot8:Find("buffs"), slot8:Find("buffs/tpl"), #slot6_1, function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				GetImageSpriteFromAtlasAsync(Drop.Create(slot6_1[slot1]:getConfig("award_display")[1]):getIcon(), "", slot2, false)
			end
		end)
		onButton(slot0_1, slot8, function ()
			local slot5
			slot0_1:ShowUpgrade(slot4_1)
			pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtUpgrade)
			setActive(slot0_1.rtUpgrade, true)

			for slot3_2 = 1, 4 do
				local slot4_2
				slot4_2 = slot0_1.rtUpgrade:Find("main/ring"):Find("lv" .. slot3_2)

				setCanvasGroupAlpha(slot4_2, 0)

				slot5 = {}

				if slot3_2 > 1 then
					table.insert(slot5, function (slot0)
						onDelayTick(slot0, (slot3_2 - 1) * 0.08)
					end)
				end

				seriesAsync(slot5, function ()
					quickPlayAnimation(slot4_2, string.format("Anim_AteriaYumiaCoreBuffLayer_lv%d_In", slot3_2))
				end)
			end
		end, SFX_PANEL)
	end
end

slot0.ShowUpgrade = function(slot0_1, slot1, slot2)
	local slot3, slot8, slot10, slot11, slot12, slot13, slot4_1, slot5_1, slot6_1, slot7_1
	slot1 = slot1 or slot0_1.index
	slot0_1.index = slot1
	slot3 = slot0_1.config[slot1]
	slot4_1 = 0

	for slot8, slot9 in ipairs(slot3) do
		slot10 = getProxy(TaskProxy):getTaskVO(slot9)
		slot11 = slot0_1.rtUpgrade:Find("main/ring"):Find("lv" .. slot8)
		slot12 = slot10:isReceive()

		if slot12 then
			slot4_1 = slot8
			slot13 = Drop.Create(slot10:getConfig("award_display")[1])

			GetImageSpriteFromAtlasAsync(slot13:getIcon(), "", slot11:Find("active/icon"), false)
			setText(slot11:Find("active/icon/name"), slot13:getName())
			setText(slot11:Find("active/icon/Text"), slot13.desc)
		else
			setText(slot11:Find("inactive/Text"), i18n("yumia_buff_4", slot8))
		end

		if slot2 and not isActive(slot11:Find("active")) and slot12 then
			quickPlayAnimation(slot11, "Anim_AteriaYumiaCoreBuffLayer_active")
		end

		setActive(slot11:Find("active"), slot12)
		setActive(slot11:Find("inactive"), not slot12)
	end

	slot5_1 = slot0_1.rtUpgrade:Find("main/content")

	setText(slot5_1:Find("icon/core_name"), i18n("yumia_buff_name_" .. slot1))
	setText(slot5_1:Find("icon/desc"), i18n("yumia_buff_desc_" .. slot1))

	if slot2 then
		slot6_1 = slot5_1:GetComponent(typeof(DftAniEvent))

		slot6_1:SetEndEvent(function ()
			local slot1
			slot1 = slot5_1

			setText(slot1:Find("icon/level"), string.format("LV.<size=50><color=#ffffff00>%s</color></size>", slot4_1))

			slot1 = slot5_1

			setText(slot1:Find("icon/level/number"), string.format("<size=50>%s</size>", slot4_1))
			onNextTick(function ()
				setCanvasGroupAlpha(slot5_1:Find("icon/level/number"), 1)
			end)
		end)
		quickPlayAnimation(slot5_1, "Anim_AteriaYumiaCoreBuffLayer_active_Level")
	else
		setText(slot5_1:Find("icon/level"), string.format("LV.<size=50><color=#ffffff00>%s</color></size>", slot4_1))
		setText(slot5_1:Find("icon/level/number"), string.format("<size=50>%s</size>", slot4_1))
	end

	slot6_1 = getProxy(TaskProxy):getTaskVO(slot3[math.min(slot4_1 + 1, #slot3)])
	slot7_1 = slot6_1:getGiveDrops()

	setText(slot5_1:Find("cost/Text"), i18n("yumia_buff_1"))
	UIItemList.StaticAlign(slot5_1:Find("cost/container"), slot5_1:Find("cost/container/IconTpl"), #slot7_1, function (slot0, slot1, slot2_2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot7_1[slot1]

			updateDrop(slot2_2, slot3_2)
			setText(slot2_2:Find("icon_bg/count"), string.format("%d/%d", slot3_2:getOwnedCount(), slot3_2.count))
			onButton(slot0_1, slot2_2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
			setCanvasGroupAlpha(slot2_2, 0)

			if slot1 > 1 then
				onDelayTick(function ()
					quickPlayAnimation(slot2_2, "Anim_AteriaYumiaCoreBuffLayer_tpl")
				end, 0.08 * (slot1 - 1))
			else
				quickPlayAnimation(slot2_2, "Anim_AteriaYumiaCoreBuffLayer_tpl")
			end
		end
	end)

	slot8 = slot6_1:getTaskStatus()

	setActive(slot5_1:Find("btn_lock"), slot8 == 0)
	setText(slot5_1:Find("btn_lock/Text"), i18n("yumia_buff_2"))
	setActive(slot5_1:Find("btn_confirm"), slot8 == 1)
	setText(slot5_1:Find("btn_confirm/Text"), i18n("yumia_buff_2"))
	setActive(slot5_1:Find("btn_finish"), slot8 == 2)
	setText(slot5_1:Find("btn_finish/Text"), i18n("yumia_buff_3"))
	onButton(slot0_1, slot5_1:Find("btn_confirm"), function ()
		slot0_1:emit(AterialYumiaCoreBuffMediator.SUBMIT_TASK, slot6_1.id)
	end, SFX_CONFIRM)
end

slot0.willExit = function(slot0)
	if isActive(slot0.rtUpgrade) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtUpgrade, slot0._tf)
		setActive(slot0.rtUpgrade, false)
	end
end

slot0.onBackPressed = function(slot0)
	if isActive(slot0.rtUpgrade) then
		triggerButton(slot0.rtUpgrade:Find("top/btn_back"))
	else
		triggerButton(slot0.btnReturn)
	end
end

return slot0

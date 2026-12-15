local slot0, slot1_0
slot0 = class("PtAwardWindow")

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	slot0_1._tf = slot1
	slot0_1.binder = slot2
	slot3 = slot0_1._tf
	slot0_1.scrollPanel = slot3:Find("window/panel")
	slot4 = slot0_1._tf
	slot5 = slot0_1._tf
	slot0_1.UIlist = UIItemList.New(slot4:Find("window/panel/list"), slot5:Find("window/panel/list/item"))
	slot3 = slot0_1._tf
	slot0_1.ptTF = slot3:Find("window/pt")
	slot3 = slot0_1._tf
	slot3 = slot3:Find("window/pt/Text")
	slot0_1.totalTxt = slot3:GetComponent(typeof(Text))
	slot3 = slot0_1._tf
	slot3 = slot3:Find("window/pt/title")
	slot0_1.totalTitleTxt = slot3:GetComponent(typeof(Text))
	slot3 = slot0_1._tf
	slot3 = slot3:Find("window/pt/icon/image")
	slot0_1.totalTitleIcon = slot3:GetComponent(typeof(Image))
	slot3 = slot0_1._tf
	slot0_1.closeBtn = slot3:Find("window/top/btnBack")
	slot3 = slot0_1._tf
	slot0_1.ptIcon = slot3:Find("window/pt/icon")
	slot3 = slot0_1._tf
	slot0_1.getBtn = slot3:Find("window/btn_get")

	onButton(slot0_1.binder, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1.binder, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1.binder, slot0_1.getBtn, function ()
		local slot0, slot2, slot6, slot7_2
		if not slot0_1.ptData or slot0_1.ptData:GetMaxAvailableTargetIndex() == slot0_1.ptData:GetLevel() then
			return
		end

		slot0 = {}
		slot2 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot2.gold, slot2.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot0_1.ptData:GetAllAvailableAwards())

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
			local slot0
			slot0 = slot0_1.ptData:GetCurrTarget()

			slot0_1.binder:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 4,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot0,
				callback = function ()
					slot0_1:Refresh()
				end
			})
		end)
	end, SFX_PANEL)
end

slot0.UpdateList = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	assert(#slot1_1 == #slot2_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot7, slot8
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot3 = slot1_1[slot1 + 1]
			slot5 = GetPerceptualSize(slot0_1.resTitle)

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
				setActive(slot2:Find("target/mark"), slot0_1.resIcon)
			end

			setText(slot2:Find("target/title"), slot0_1.resTitle)

			slot6_2 = Drop.Create(slot3)

			updateDrop(slot2:Find("award"), slot6_2, {
				hideName = true
			})
			onButton(slot0_1.binder, slot2:Find("award"), function ()
				slot0_1.binder:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)
			setActive(slot2:Find("award/mask"), slot1 + 1 <= slot3_1)

			if not IsNil(slot2:Find("mask")) then
				if slot4_1 then
					slot7 = pg.TimeMgr.GetInstance()
					slot8 = slot4_1[slot1 + 1]

					setActive(slot2:Find("mask"), slot7:GetServerTime() < slot8)
					setText(slot2:Find("mask/Text"), i18n("unlock_date_tip", slot7:STimeDescS(slot8, "%m"), slot7:STimeDescS(slot8, "%d")))
				else
					setActive(slot2:Find("mask"), false)
				end
			end
		end
	end)
	slot0_1.UIlist:align(#slot1_1)
	scrollTo(slot0_1.scrollPanel, 0, 1 - slot3_1 * 166 / (#slot2_1 * 166 + 20 - 570))
end

slot0.Show = function(slot0, slot1)
	slot6 = slot1.resDrop
	slot0.blur = slot1.blur
	slot0.ptActId = slot1.ptActId
	slot0.resIcon = nil

	slot0:UpdateTitle(slot1.type)
	slot0:updateResIcon(slot1.resDrop, slot1.type)
	slot0:UpdateList(slot1.dropList, slot1.targets, slot1.level, slot1.unlockStamps)

	slot0.totalTxt.text = slot1.count
	slot0.totalTitleTxt.text = slot0.cntTitle

	Canvas.ForceUpdateCanvases()
	setActive(slot0._tf, true)

	if slot0.blur then
		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	end

	slot0:Refresh()
end

slot0.UpdateTitle = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ""

	switch(slot1, {
		function ()
			local slot2
			slot2 = i18n("target_get_tip")
			slot0_1.cntTitle = i18n("pt_total_count", slot2_1)
			slot0_1.resTitle = slot2
			slot0_1.cntTitle = string.gsub(slot0_1.cntTitle, "：", "")
		end,
		function ()
			local slot2
			slot2 = i18n("pt_cosume", slot2_1)
			slot0_1.cntTitle = i18n("pt_total_count", i18n("pt_cosume", slot2_1))
			slot0_1.resTitle = slot2
			slot0_1.cntTitle = string.gsub(slot0_1.cntTitle, "：", "")
		end,
		function ()
			local slot2
			slot2 = i18n("pt_ship_goal")
			slot0_1.cntTitle = i18n("pt_ship_now")
			slot0_1.resTitle = slot2
		end,
		function ()
			local slot2
			slot2 = i18n("cumulative_victory_target_tip")
			slot0_1.cntTitle = i18n("cumulative_victory_now_tip")
			slot0_1.resTitle = slot2
		end,
		function ()
			local slot2
			slot2 = i18n("npcfriendly_count")
			slot0_1.cntTitle = i18n("npcfriendly_total_count")
			slot0_1.resTitle = slot2
		end,
		function ()
			local slot2
			slot2 = i18n("activity_yanhua_tip2")
			slot0_1.cntTitle = i18n("activity_yanhua_tip3")
			slot0_1.resTitle = slot2
		end,
		[9.0] = 2,
		[8.0] = 1
	}, function ()
		local slot2
		slot2 = i18n("target_get_tip")
		slot0_1.cntTitle = i18n("pt_total_count", slot2_1)
		slot0_1.resTitle = slot2
		slot0_1.cntTitle = string.gsub(slot0_1.cntTitle, "：", "")
	end)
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

slot0.Refresh = function(slot0)
	local slot1
	if slot0.ptActId then
		slot1 = getProxy(ActivityProxy):getActivityById(slot0.ptActId)

		if not slot0.ptData then
			slot0.ptData = ActivityPtData.New(slot1)
		else
			slot0.ptData:Update(slot1)
		end

		setActive(slot0.getBtn:Find("off"), slot0.ptData:GetMaxAvailableTargetIndex() == slot0.ptData:GetLevel())
		setActive(slot0.getBtn:Find("on"), slot0.ptData:GetMaxAvailableTargetIndex() ~= slot0.ptData:GetLevel())
	end
end

slot0.Hide = function(slot0)
	if slot0.blur then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	end

	setActive(slot0._tf, false)
end

slot0.Dispose = function(slot0)
	slot0:Hide()
	removeOnButton(slot0._tf)
	removeOnButton(slot0.closeBtn)
end

return slot0

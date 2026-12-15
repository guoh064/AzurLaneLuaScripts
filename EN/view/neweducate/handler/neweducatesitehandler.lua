local slot0_0
slot0_0 = class("NewEducateSiteHandler")
slot0_0.TPL_TYPE = {
	TEXT = 2,
	DROP = 4,
	CONDITION = 1,
	ARROWS = 5,
	OPTION = 3
}

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2
	pg.DelegateInfo.New(slot0_1)

	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot0_1.windowTF = slot0_1._tf:Find("window")
	slot0_1.titleTF = slot0_1.windowTF:Find("title/Text")
	slot0_1.closeBtn = slot0_1.windowTF:Find("close_btn")

	setActive(slot0_1.closeBtn, false)

	slot0_1.endOptionsTF = slot0_1.windowTF:Find("end_options")
	slot0_1.endBtn = slot0_1.endOptionsTF:Find("end_btn")

	setScrollText(slot0_1.endBtn:Find("mask/Text"), i18n("child2_site_exit"))
	setActive(slot0_1.endOptionsTF, false)

	slot0_1.againBtn = slot0_1.endOptionsTF:Find("again_btn")

	setScrollText(slot0_1.againBtn:Find("mask/Text"), i18n("child2_site_again"))

	slot0_1.closeBtn2 = slot0_1._tf:Find("close")

	setActive(slot0_1.closeBtn2, false)

	slot0_1.scrollrect = slot0_1.windowTF:Find("content/view")
	slot0_1.contentTF = slot0_1.scrollrect:Find("mask/content")
	slot0_1.optionsTF = slot0_1.windowTF:Find("content/options")
	slot0_1.optionUIList = UIItemList.New(slot0_1.optionsTF, slot0_1.optionsTF:Find("tpl"))
	slot2 = slot0_1.optionUIList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateOption(slot1, slot2)
		end
	end)

	slot0_1.tpls = {
		[slot0_0.TPL_TYPE.CONDITION] = slot0_1._tf:Find("window/tpls/tpl_condition"),
		[slot0_0.TPL_TYPE.TEXT] = slot0_1._tf:Find("window/tpls/tpl_text"),
		[slot0_0.TPL_TYPE.OPTION] = slot0_1._tf:Find("window/tpls/tpl_option"),
		[slot0_0.TPL_TYPE.DROP] = slot0_1._tf:Find("window/tpls/tpl_drop"),
		[slot0_0.TPL_TYPE.ARROWS] = slot0_1._tf:Find("window/tpls/tpl_arrows")
	}
	slot0_1.imageColorTFs = {
		slot0_1.windowTF:Find("title"),
		slot0_1.windowTF:Find("line"),
		slot0_1.tpls[slot0_0.TPL_TYPE.TEXT]:Find("name_container/left/Image"),
		slot0_1.tpls[slot0_0.TPL_TYPE.TEXT]:Find("name_container/right/Image")
	}
	slot0_1.textColorTFs = {
		slot0_1.tpls[slot0_0.TPL_TYPE.TEXT]:Find("name_container/left"),
		slot0_1.tpls[slot0_0.TPL_TYPE.TEXT]:Find("name_container/right"),
		slot0_1.tpls[slot0_0.TPL_TYPE.OPTION]:Find("text"),
		slot0_1.tpls[slot0_0.TPL_TYPE.DROP]:Find("tpl/content/value")
	}
	slot0_1.charName = getProxy(NewEducateProxy):GetCurChar():getConfig("name")
	slot0_1.playerName = getProxy(PlayerProxy):getRawData():GetName()
	slot0_1.passNodeIds = {}
	slot0_1.optionIds = {}
	slot0_1.dropRecords = {}
	slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED
end

slot0_0.SetSite = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1, slot5_1
	setActive(slot0_1._go, true)

	slot0_1.siteId = slot1
	slot2_1 = pg.child2_site_display[slot1]
	slot0_1.siteType = slot2_1.type
	slot3_1, slot4_1 = NewEducateHelper.GetSiteColors(slot0_1.siteId)

	underscore.each(slot0_1.imageColorTFs, function (slot0)
		setImageColor(slot0, slot3_1)
	end)
	underscore.each(slot0_1.textColorTFs, function (slot0)
		setTextColor(slot0, slot4_1)
	end)
	setText(slot0_1.titleTF, slot2_1.title)

	slot5_1 = getProxy(NewEducateProxy)
	slot5_1 = slot5_1:GetCurChar()

	switch(slot0_1.siteType, {
		[NewEducateConst.SITE_TYPE.WORK] = function ()
			local slot1
			existCall(slot0_1.onNormal)
			setActive(slot0_1._tf, false)

			slot1 = pg.child2_site_normal[slot5_1:GetNormalIdByType(NewEducateConst.SITE_NORMAL_TYPE.WORK)]

			slot0_1:AddConditions(slot5_1, slot1)
			slot0_1:AddEnterOption(slot1.title)
		end,
		[NewEducateConst.SITE_TYPE.TRAVEL] = function ()
			local slot1
			existCall(slot0_1.onNormal)
			setActive(slot0_1._tf, false)

			slot1 = pg.child2_site_normal[slot5_1:GetNormalIdByType(NewEducateConst.SITE_NORMAL_TYPE.TRAVEL)]

			slot0_1:AddConditions(slot5_1, slot1)
			slot0_1:AddEnterOption(slot1.title)
		end,
		[NewEducateConst.SITE_TYPE.SHIP] = function ()
		end,
		[NewEducateConst.SITE_TYPE.EVENT] = function ()
			setText(slot0_1.titleTF, pg.child2_site_event_group[slot2_1.param].event_title)
		end
	})
end

slot0_0.AddConditions = function(slot0, slot1_1, slot2)
	local slot3, slot4, slot5, slot6, slot8, slot9, slot7_1
	slot3 = slot1_1:GetConditionIdsFromComplex(slot2.special_args)

	if not slot3 or #slot3 == 0 then
		return
	end

	slot4 = cloneTplTo(slot0.tpls[slot0_0.TPL_TYPE.CONDITION], slot0.contentTF, slot0.siteId .. "Conditions")
	slot5 = underscore.detect(slot3, function (slot0)
		return pg.child2_condition[slot0].type == NewEducateConst.CONDITION_TYPE.NORMAL_SITE_CNT
	end)

	if slot5 and not slot1_1:IsMatchCondition(slot5) then
		slot6 = pg.child2_condition[slot5].param
		slot7_1 = slot6[3] - slot1_1:GetNormalCnt(slot2.id)

		if slot6[1] == ">" then
			slot7_1 = slot7_1 + 1
		end

		setText(slot4:Find("count"), i18n("child2_unlock_site_cnt", slot7_1))
	end

	setActive(slot4:Find("count"), slot5)

	slot6 = underscore.detect(slot3, function (slot0)
		return pg.child2_condition[slot0].type == NewEducateConst.CONDITION_TYPE.ROUND
	end)

	if slot6 and not slot1_1:IsMatchCondition(slot6) then
		slot7_1 = pg.child2_condition[slot6].param
		slot8 = slot7_1[2] - slot1_1:GetRoundData().round

		if slot7_1[1] == ">" then
			slot8 = slot8 + 1
		end

		setText(slot4:Find("round"), i18n("child2_unlock_site_round", slot8))
	end

	setActive(slot4:Find("round"), slot6)

	slot7_1 = underscore.select(slot3, function (slot0)
		local slot1
		slot1 = pg.child2_condition[slot0]

		return slot1.type == NewEducateConst.CONDITION_TYPE.DROP and slot1.param[1] == NewEducateConst.DROP_TYPE.ATTR and not slot1_1:IsMatchCondition(slot0)
	end)
	slot7_1 = slot7_1 or {}

	if #slot7_1 > 0 then
		setText(slot4:Find("attrs/text"), i18n("child2_unlock_site_attr"))

		slot8 = slot4:Find("attrs/content")
		slot9 = UIItemList.New(slot8, slot8:Find("tpl"))

		slot9:make(function (slot0, slot1, slot2)
			local slot3, slot4, slot5, slot6, slot7
			if slot0 == UIItemList.EventUpdate then
				slot3 = pg.child2_condition[slot7_1[slot1 + 1]].param
				slot4 = slot3[2]
				slot5 = pg.child2_attr[slot4]
				slot6 = slot3[4]

				LoadImageSpriteAsync("neweducateicon/" .. slot5.icon, "", slot2:Find("icon_bg/icon"))
				setText(slot2:Find("name"), slot5.name)

				slot7 = slot1_1:GetAttr(slot4)

				setText(slot2:Find("value"), (slot7 < slot6 and setColorStr(slot7, "#a9a9b0") or slot7) .. "/" .. slot6)
			end
		end)
		slot9:align(#slot7_1)
	end

	setActive(slot4:Find("attrs"), #slot7_1 > 0)
end

slot0_0.AddEnterOption = function(slot0, slot1)
	local slot2
	slot2 = cloneTplTo(slot0.tpls[slot0_0.TPL_TYPE.OPTION], slot0.contentTF, slot0.siteId .. "_EnterOption")

	setText(slot2:Find("name_container/name"), slot0.charName)
	setText(slot2:Find("text"), ">>" .. slot1)
end

slot0_0.AddEnterText = function(slot0, slot1, slot2)
	local slot3
	slot3 = cloneTplTo(slot0.tpls[slot0_0.TPL_TYPE.TEXT], slot0.contentTF, slot0.siteId .. "_EnterText")

	setActive(slot3:Find("name_container"), true)
	setActive(slot3:Find("name_container/left"), true)
	setActive(slot3:Find("name_container/right"), false)
	setText(slot3:Find("name_container/left"), slot1)
	setText(slot3:Find("text"), slot2)
end

slot0_0.Play = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	if not slot0_1.callName then
		slot0_1.callName = getProxy(NewEducateProxy):GetCurChar():GetCallName()
	end

	slot4_1 = function(...)
		existCall(slot2_1(...))
		scrollTo(slot0_1.scrollrect, 0, 0)
	end

	table.insert(slot0_1.passNodeIds, slot1_1)

	slot5_1 = pg.child2_node[slot1_1]

	switch(slot5_1.type, {
		[NewEducateNodePanel.NODE_TYPE.EVENT_TEXT] = function ()
			slot0_1:AddText(slot5_1, slot4_1)
		end,
		[NewEducateNodePanel.NODE_TYPE.EVENT_OPTION] = function ()
			slot0_1:AddOption(slot5_1, slot4_1)
		end,
		[NewEducateNodePanel.NODE_TYPE.DROP] = function ()
			slot0_1:AddDrops(slot1_1, slot3_1, slot4_1)
		end
	})
end

slot0_0._GetText = function(slot0, slot1)
	return string.gsub(pg.child2_word[slot1].word, "$1", slot0.callName)
end

slot0_0.UpdateOption = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot9, slot10, slot3_1, slot8_1
	slot3_1 = slot0_1.optionIds[slot1 + 1]
	slot2.name = slot3_1
	slot4 = pg.child2_node[slot3_1]

	setScrollText(slot2:Find("mask/name"), slot0_1:_GetText(slot4.text))

	slot5 = getProxy(NewEducateProxy):GetCurChar()
	slot6 = slot4.performance_param

	setActive(slot2:Find("bg"), slot6 ~= "")

	if slot6 ~= "" then
		if slot6 == 3 then
			LoadImageSpriteAsync("ui/neweducatenodeui_atlas", "option_bg" .. slot6, slot2:Find("bg"))
		else
			LoadImageSpriteAsync("neweducateicon/" .. slot5:GetPersonalityTagOptionBg(slot6), "", slot2:Find("bg"))
		end
	end

	slot7 = false

	if #slot4.option_condition > 0 then
		slot7 = not slot5:IsMatchComplex(slot4.option_condition)
	end

	setActive(slot2:Find("cost"), #slot4.option_cost > 0)

	slot8_1 = NewEducateHelper.Config2Drops(slot4.option_cost)

	if #slot8_1 > 0 then
		slot9 = UIItemList.New(slot2:Find("cost"), slot2:Find("cost/tpl"))

		slot9:make(function (slot0, slot1, slot2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot8_1[slot1 + 1]

				LoadImageSpriteAsync("neweducateicon/" .. NewEducateHelper.GetDropConfig(slot3).icon, "", slot2:Find("Image"))
				setText(slot2:Find("Text"), "-" .. slot3.number)
			end
		end)
		slot9:align(#slot8_1)

		slot10 = underscore.map(slot8_1, function (slot0)
			slot0.operator = ">="

			return slot0
		end)
		slot7 = slot7 or not slot5:IsMatchs(slot10)
	end

	setImageColor(slot2, Color.NewHex(slot7 and "C8CAD5" or "FFFFFF"))
	setTextColor(slot2:Find("mask/name"), Color.NewHex(slot7 and "717171" or "393A3C"))

	if not slot7 then
		onButton(slot0_1, slot2, function ()
			existCall(slot0_1.callback(slot3_1, slot8_1))
		end, SFX_PANEL)
	else
		removeOnButton(slot2)
	end
end

slot0_0.AddText = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7_1
	slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED
	slot3 = cloneTplTo(slot0_1.tpls[slot0_0.TPL_TYPE.TEXT], slot0_1.contentTF, slot1_1.id)
	slot4 = slot1_1.name ~= 0

	setActive(slot3:Find("name_container"), slot4)

	slot5 = false

	if slot4 then
		slot6 = pg.child2_word[slot1_1.name]
		slot7_1 = slot0_1:_GetText(slot6.id)

		if slot6.char_type == NewEducateConst.WORD_TYPE.SITE_LEFT then
			setActive(slot3:Find("name_container/left"), true)
			setActive(slot3:Find("name_container/right"), false)
			setText(slot3:Find("name_container/left"), slot7_1)
		elseif slot6.char_type == NewEducateConst.WORD_TYPE.SITE_RIGHT then
			slot5 = true

			setActive(slot3:Find("name_container/left"), false)
			setActive(slot3:Find("name_container/right"), true)
			setText(slot3:Find("name_container/right"), slot7_1)
		end
	end

	slot6 = slot0_1:_GetText(slot1_1.text)

	if slot5 and GetPerceptualSize(slot6) < 22 then
		slot3:Find("text"):GetComponent(typeof(Text)).alignment = TextAnchor.UpperRight
	end

	setText(slot3:Find("text"), slot6)

	slot7_1 = GetComponent(slot3:Find("text"), typeof(Typewriter))

	slot7_1.endFunc = function()
		if slot1_1.next_type == NewEducateNodePanel.NEXT_TYPE.OPTION then
			slot0_1.optionIds = slot0_1:FilterOptions(slot1_1.next)
			slot0_1.callback = slot2_1

			slot0_1.optionUIList:align(#slot0_1.optionIds)
		else
			slot0_1.optionUIList:align(#slot0_1.optionIds)
			existCall(slot2_1)
		end

		slot0_1:StopAutoScroll()
		scrollTo(slot0_1.scrollrect, 0, 0)
	end

	slot7_1:setSpeed(slot0_1.speed)
	slot7_1:Play()

	if slot0_1.speed ~= NewEducateConst.TYPEWRITE_SPEED_UP then
		onButton(slot0_1, slot0_1.windowTF, function ()
			removeOnButton(slot0_1.windowTF)

			slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED_UP

			slot7_1:setSpeed(slot0_1.speed)
		end)
	end

	slot0_1:StartAutoScroll()
end

slot0_0.FilterOptions = function(slot0, slot1)
	local slot2_1
	slot2_1 = getProxy(NewEducateProxy)
	slot2_1 = slot2_1:GetCurChar()

	return underscore.select(slot1, function (slot0)
		local slot1, slot2
		slot1 = pg.child2_node[slot0]

		if slot1.option_condition_show == 0 then
			return true
		end

		slot2 = false

		if #slot1.option_condition > 0 then
			slot2 = not slot2_1:IsMatchComplex(slot1.option_condition)
		end

		return not slot2
	end)
end

slot0_0.AddOption = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = cloneTplTo(slot0.tpls[slot0_0.TPL_TYPE.OPTION], slot0.contentTF, slot1.id)
	slot4 = pg.child2_word[slot1.text].char_type

	if slot4 == NewEducateConst.WORD_TYPE.CHILD then
		setActive(slot3:Find("name_container"), true)
		setText(slot3:Find("name_container/name"), slot0.charName)
	elseif slot4 == NewEducateConst.WORD_TYPE.PLAYER then
		setActive(slot3:Find("name_container"), true)
		setText(slot3:Find("name_container/name"), slot0.playerName)
	else
		setActive(slot3:Find("name_container"), false)
	end

	setText(slot3:Find("text"), ">>" .. slot0:_GetText(slot1.text))

	if slot1.next_type == NewEducateNodePanel.NEXT_TYPE.OPTION then
		slot0.optionIds = slot1.next
		slot0.callback = slot2

		slot0.optionUIList:align(#slot0.optionIds)
	else
		slot0.optionIds = {}

		slot0.optionUIList:align(#slot0.optionIds)
		existCall(slot2)
	end
end

slot0_0.AddDrops = function(slot0_1, slot1, slot2, slot3_1)
	local slot5, slot4_1, slot6_1
	slot4_1 = cloneTplTo(slot0_1.tpls[slot0_0.TPL_TYPE.DROP], slot0_1.contentTF, slot1)

	setActive(slot4_1:Find("tpl"), false)

	slot5 = {}
	slot6_1 = NewEducateHelper.MergeDrops(slot2)

	for slot10, slot11_1 in ipairs(slot6_1) do
		table.insert(slot5, function (slot0)
			slot0_1:UpdateDropText(slot11_1, cloneTplTo(slot4_1:Find("tpl"), slot4_1, slot11_1.type .. "_" .. slot11_1.id), slot0)
		end)
	end

	seriesAsync(slot5, function ()
		local slot0
		slot0 = underscore.reduce(slot6_1, 0, function (slot0, slot1)
			return slot0 + (NewEducateHelper.IsPersonalDrop(slot1) and slot1.number or 0)
		end)

		if slot0 ~= 0 then
			slot0_1:CheckPersonalChange(slot0)
		end

		existCall(slot3_1)
	end)
end

slot0_0.UpdateDropText = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5, slot8, slot6_1
	slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED
	slot4 = NewEducateHelper.GetDropConfig(slot1)
	slot5 = getProxy(NewEducateProxy):GetCurChar()

	if NewEducateHelper.IsPersonalDrop(slot1) then
		setText(slot2:Find("content/value"), (slot1.number > 0 and slot5:GetPersonalityTagTip(2) or slot5:GetPersonalityTagTip(1)) .. "+" .. math.abs(slot1.number))
	elseif slot1.type == NewEducateConst.DROP_TYPE.ATTR or slot1.type == NewEducateConst.DROP_TYPE.RES then
		slot8 = slot5:GetOwnCnt(slot1)

		setText(slot2:Find("content/value"), i18n(slot1.number > 0 and "child2_site_drop_add" or "child2_site_drop_reduce", slot4.name, slot8 - slot1.number + (slot1.overflow or 0), slot8, math.abs(slot1.number - (slot1.overflow or 0))))
	else
		setText(slot2:Find("content/value"), i18n("child2_site_drop_item", slot4.name))
	end

	setActive(slot2:Find("content/benefit"), false)

	slot6_1 = GetComponent(slot2:Find("content/value"), typeof(Typewriter))

	slot6_1.endFunc = function()
		onDelayTick(function ()
			existCall(slot3_1)
		end, 0.5)
	end

	slot6_1:setSpeed(slot0_1.speed)

	if not isActive(slot0_1._tf) then
		existCall(slot3_1)
	else
		slot6_1:Play()

		if slot0_1.speed ~= NewEducateConst.TYPEWRITE_SPEED_UP then
			onButton(slot0_1, slot0_1.windowTF, function ()
				removeOnButton(slot0_1.windowTF)

				slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED_UP

				slot6_1:setSpeed(slot0_1.speed)
			end)
		end

		scrollTo(slot0_1.scrollrect, 0, 0)
	end
end

slot0_0.CheckPersonalChange = function(slot0_1, slot1)
	local slot2, slot6
	slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED
	slot2 = getProxy(NewEducateProxy):GetCurChar()

	if slot2:GetPersonalityTag(slot2:GetPersonality() - slot1) ~= slot2:GetPersonalityTag() then
		local slot8_1
		slot6 = cloneTplTo(slot0_1.tpls[slot0_0.TPL_TYPE.DROP], slot0_1.contentTF, "personal_change"):Find("tpl")

		setText(slot6:Find("content/value"), i18n("child2_personal_change") .. ">>" .. (slot1 > 0 and slot2:GetPersonalityTagTip(2) or slot2:GetPersonalityTagTip(1)))
		setActive(slot6:Find("content/benefit"), false)

		slot8_1 = GetComponent(slot6:Find("content/value"), typeof(Typewriter))

		slot8_1.endFunc = function()
		end

		slot8_1:setSpeed(slot0_1.speed)
		slot8_1:Play()

		if slot0_1.speed ~= NewEducateConst.TYPEWRITE_SPEED_UP then
			onButton(slot0_1, slot0_1.windowTF, function ()
				removeOnButton(slot0_1.windowTF)

				slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED_UP

				slot8_1:setSpeed(slot0_1.speed)
			end)
		end

		scrollTo(slot0_1.scrollrect, 0, 0)
	end
end

slot0_0.AddFavorUpgrade = function(slot0_1)
	local slot2, slot3, slot5_1
	slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED
	slot2 = cloneTplTo(slot0_1.tpls[slot0_0.TPL_TYPE.DROP], slot0_1.contentTF, "favor_drop"):Find("tpl")
	slot3 = pg.child2_site_display[slot0_1.siteId]

	setText(slot2:Find("content/value"), i18n("child2_ship_upgrade_favor", slot3.name, pg.child2_site_character[slot3.param].level + 1))
	setActive(slot2:Find("content/benefit"), false)

	slot5_1 = GetComponent(slot2:Find("content/value"), typeof(Typewriter))

	slot5_1.endFunc = function()
	end

	slot5_1:setSpeed(slot0_1.speed)
	slot5_1:Play()

	if slot0_1.speed ~= NewEducateConst.TYPEWRITE_SPEED_UP then
		onButton(slot0_1, slot0_1.windowTF, function ()
			removeOnButton(slot0_1.windowTF)

			slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED_UP

			slot5_1:setSpeed(slot0_1.speed)
		end)
	end

	scrollTo(slot0_1.scrollrect, 0, 0)
	pg.m02:sendNotification(NewEducateMapMediator.ON_SHIP_UPGRADE_LEVEL)
end

slot0_0.Reset = function(slot0)
	setActive(slot0._go, false)
	setActive(slot0.endOptionsTF, false)
	setActive(slot0.closeBtn, false)
	setActive(slot0.closeBtn2, false)
	removeAllChildren(slot0.contentTF)
	slot0:StopAutoScroll()

	slot0.dropRecords = {}
	slot0.passNodeIds = {}
	slot0.optionIds = {}
	slot0.callback = nil
	slot0.siteId = 0
	slot0.speed = NewEducateConst.TYPEWRITE_SPEED

	removeOnButton(slot0.windowTF)
end

slot0_0.BindEndBtn = function(slot0, slot1_1, slot2, slot3)
	onButton(slot0, slot0.endBtn, function ()
		existCall(slot1_1)
	end, SFX_PANEL)
	onButton(slot0, slot0.closeBtn, function ()
		existCall(slot1_1)
	end, SFX_PANEL)
	onButton(slot0, slot0.closeBtn2, function ()
		existCall(slot1_1)
	end, SFX_PANEL)

	slot0.onSiteEnd = slot2
	slot0.onNormal = slot3
end

slot0_0.AddDropRecords = function(slot0, slot1)
	slot0.dropRecords = table.mergeArray(slot0.dropRecords, slot1)
end

slot0_0.OnEventEnd = function(slot0)
	setActive(slot0._tf, true)
	existCall(slot0.onSiteEnd)
	slot0:UpdateAgainBtn()
	setActive(slot0.endOptionsTF, true)
	setActive(slot0.closeBtn, true)
	setActive(slot0.closeBtn2, true)

	if pg.child2_site_display[slot0.siteId].type == NewEducateConst.SITE_TYPE.SHIP then
		slot0:AddFavorUpgrade()
	end
end

slot0_0.UpdateAgainBtn = function(slot0_1)
	local slot1, slot2, slot6, slot8
	slot1 = pg.child2_site_display[slot0_1.siteId].type
	slot2 = slot1 == NewEducateConst.SITE_TYPE.WORK or slot1 == NewEducateConst.SITE_TYPE.TRAVEL

	setActive(slot0_1.againBtn, slot2)

	if slot2 then
		local slot3_1, slot5_1
		slot3_1 = getProxy(NewEducateProxy):GetCurChar()
		slot5_1 = slot3_1:GetNormalIdByType(slot1 == NewEducateConst.SITE_TYPE.WORK and NewEducateConst.SITE_NORMAL_TYPE.WORK or NewEducateConst.SITE_NORMAL_TYPE.TRAVEL)
		slot6 = NewEducateHelper.Config2Drop(pg.child2_site_normal[slot5_1].cost)

		LoadImageSpriteAsync("neweducateicon/" .. NewEducateHelper.GetDropConfig(slot6).icon, "", slot0_1.againBtn:Find("cost/Image"))
		setText(slot0_1.againBtn:Find("cost/Text"), "-" .. slot6.number)

		slot6.operator = ">="
		slot8 = not slot3_1:IsMatch(slot6)

		setImageColor(slot0_1.againBtn, Color.NewHex(slot8 and "C8CAD5" or "FFFFFF"))
		setTextColor(slot0_1.againBtn:Find("mask/Text"), Color.NewHex(slot8 and "717171" or "393A3C"))

		if not slot8 then
			onButton(slot0_1, slot0_1.againBtn, function ()
				pg.m02:sendNotification(GAME.NEW_EDUCATE_MAP_NORMAL, {
					id = slot3_1.id,
					normalId = slot5_1
				})
				existCall(slot0_1.onNormal)
			end, SFX_PANEL)
		else
			removeOnButton(slot0_1.againBtn)
		end
	end
end

slot0_0.StartAutoScroll = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		scrollTo(slot0_1.scrollrect, 0, 0)
	end, 0.4, -1)

	slot0_1.timer:Start()
end

slot0_0.StopAutoScroll = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.UpdateCallName = function(slot0)
	slot0.callName = getProxy(NewEducateProxy):GetCurChar():GetCallName()
end

slot0_0.Destroy = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0_0

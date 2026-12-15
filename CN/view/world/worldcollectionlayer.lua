local slot0_0
slot0_0 = class("WorldCollectionLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "WorldCollectionUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.top = slot1:Find("top")
	slot1 = slot0_1.top
	slot0_1.backBtn = slot1:Find("back_btn")
	slot1 = slot0_1.top
	slot0_1.topToggles = slot1:Find("toggles")
	slot1 = slot0_1._tf
	slot0_1.rtMain = slot1:Find("main")
	slot1 = slot0_1.rtMain
	slot0_1.entranceContainer = slot1:Find("list_bg/map_list/content")
	slot1 = slot0_1.rtMain
	slot0_1.btnGetAll = slot1:Find("list_bg/btn_get_all")
	slot0_1.scrollEntrance = GetComponent(slot0_1.entranceContainer, "LScrollRect")

	slot0_1.scrollEntrance.onUpdateItem = function(slot0_2, slot1)
		local slot2, slot4, slot3_2
		slot0_2 = slot0_2 + 1
		slot2 = tf(slot1)
		slot3_2 = slot0_1.achEntranceList[slot0_2]
		slot0_1.entranceOjbecDic[slot0_2] = slot2

		setText(slot2:Find("icon/deco_id"), slot3_2.config.serial_number)
		setText(slot2:Find("icon/name"), slot3_2:GetBaseMap():GetName())
		setActive(slot2:Find("icon/tip"), nowWorld():AnyUnachievedAchievement(slot3_2))
		onButton(slot0_1, slot2, function ()
			slot0_1:UpdateAchievement(slot0_2)
		end, SFX_PANEL)

		slot4 = slot2:Find("icon")

		setAnchoredPosition(slot4, {
			y = (1 - slot0_2 % 2 * 2) * math.abs(slot4.anchoredPosition.y)
		})
		setActive(slot4:Find("select"), slot0_1.selectedIndex == slot0_2)
		setText(slot4:Find("select/gomap/Text"), i18n("world_target_goto"))
		onButton(slot0_1, slot4:Find("select/gomap"), function ()
			slot0_1:emit(WorldCollectionMediator.ON_MAP, slot3_2)
			slot0_1:closeView()
		end, SFX_PANEL)
	end

	slot0_1.scrollEntrance.onReturnItem = function(slot0, slot1)
		if slot0_1.exited then
			return
		end

		slot0_1.entranceOjbecDic[slot0 + 1] = nil

		removeOnButton(slot1)
	end

	slot1 = slot0_1.scrollEntrance.onValueChanged

	slot1:AddListener(function (slot0)
		slot0_1:UpdateJumpBtn()
	end)

	slot1 = slot0_1.rtMain
	slot0_1.entrancePanel = slot1:Find("map")
	slot1 = slot0_1.entrancePanel
	slot0_1.entranceTitle = slot1:Find("target_rect/title")
	slot1 = slot0_1.entrancePanel
	slot0_1.targetContainer = slot1:Find("target_rect/target_list/content")
	slot3 = slot0_1.targetContainer
	slot0_1.targetItemList = UIItemList.New(slot0_1.targetContainer, slot3:Find("item"))
	slot1 = slot0_1.targetItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot14, slot15
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot10_2
			slot4 = slot1 > #slot0_1.achEntranceList[slot0_1.selectedIndex].config.normal_target
			slot5 = slot2:Find("bg")

			setActive(slot5:Find("normal"), not slot4)
			setActive(slot5:Find("hidden"), slot4)

			slot6 = slot0_1.targetList[slot1]
			slot7 = slot6:IsAchieved()
			slot8 = not slot4 or slot7 or slot0_1.showHiddenDesc

			setText(slot5:Find("desc"), slot8 and slot6.config.target_desc or "???")
			setText(slot5:Find("progress"), slot8 and slot6:GetProgress() .. "/" .. slot6:GetMaxProgress() or "")
			setActive(slot5:Find("finish_mark/Image"), slot7)

			slot9 = slot2:Find("pop")
			slot11 = slot6
			slot10_2 = slot6.GetTriggers(slot11)
			slot11 = slot8 and #slot10_2 > 1

			if slot11 then
				slot12 = slot9
				slot13 = slot9:Find("Text")
				slot14 = slot12.childCount

				slot15 = function(slot0, slot1)
					local slot2
					slot2 = slot10_2[slot0]

					setText(slot1, slot2:GetDesc())
					setTextColor(slot1, slot2:IsAchieved() and Color.New(0.3686274509803922, 0.6078431372549019, 1) or Color.New(0.4745098039215686, 0.4745098039215686, 0.4745098039215686))
					setActive(slot1, true)
				end

				for slot19 = #slot10_2, slot14 - 1 do
					setActive(slot12:GetChild(slot19), false)
				end

				for slot19 = slot14, #slot10_2 - 1 do
					cloneTplTo(slot13, slot12)
				end

				for slot19 = 0, #slot10_2 - 1 do
					slot15(slot19 + 1, slot12:GetChild(slot19))
				end
			end

			triggerToggle(slot2, false)
			setToggleEnabled(slot2, slot11)
			setActive(slot5:Find("arrow"), slot11)
		end
	end)

	slot1 = slot0_1.entrancePanel
	slot0_1.achAwardRect = slot1:Find("award_rect")
	slot1 = slot0_1.achAwardRect
	slot0_1.achAchieveBtn = slot1:Find("btn_achieve")
	slot1 = slot0_1.entrancePanel
	slot0_1.overviewBtn = slot1:Find("btn_overview")
	slot0_1.subviewAchAward = WorldAchAwardSubview.New(slot0_1._tf, slot0_1.event)

	slot0_1:bind(WorldAchAwardSubview.ShowDrop, function (slot0, slot1)
		slot0_1:emit(slot0_0.ON_DROP, slot1)
	end)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.subviewAchAward:isShowing() then
		slot0.subviewAchAward:ActionInvoke("Hide")
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.didEnter = function(slot0_1)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.topToggles:Find("all"), function (slot0)
		if slot0 then
			slot0_1:UpdateEntranceFilter(false)
		end
	end, SFX_PANEL)
	setText(slot0_1.topToggles:Find("all/Text"), i18n("world_target_filter_tip1"))
	setText(slot0_1.topToggles:Find("all/Image/Text"), i18n("world_target_filter_tip1"))
	onToggle(slot0_1, slot0_1.topToggles:Find("unfinish"), function (slot0)
		if slot0 then
			slot0_1:UpdateEntranceFilter(true)
		end
	end, SFX_PANEL)
	setText(slot0_1.topToggles:Find("unfinish/Text"), i18n("world_target_filter_tip2"))
	setText(slot0_1.topToggles:Find("unfinish/Image/Text"), i18n("world_target_filter_tip2"))
	onButton(slot0_1, slot0_1.rtMain:Find("list_bg/jump_icon_left"), function ()
		slot0_1:ScrollAndSelectEntrance(slot0_1:GetAwardIndex(false))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rtMain:Find("list_bg/jump_icon_right"), function ()
		slot0_1:ScrollAndSelectEntrance(slot0_1:GetAwardIndex(true))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnGetAll, function ()
		local slot1, slot2, slot0_2
		slot0_2, slot1 = nowWorld():GetFinishAchievements(slot0_1.achEntranceList)

		if #slot0_2 > 0 then
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("world_target_get_all"),
				onYes = function ()
					slot0_1:emit(WorldCollectionMediator.ON_ACHIEVE_STAR, slot0_2)
				end
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("without any award")
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.achAchieveBtn, function ()
		local slot0, slot1
		slot0, slot1 = nowWorld():AnyUnachievedAchievement(slot0_1.entrance)

		if slot0 then
			slot0_1:emit(WorldCollectionMediator.ON_ACHIEVE_STAR, {
				{
					id = slot0_1.entrance.id,
					star_list = {
						slot1.star
					}
				}
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entrancePanel:Find("page_left"), function ()
		slot0_1:ScrollAndSelectEntrance(slot0_1.selectedIndex - 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entrancePanel:Find("page_right"), function ()
		slot0_1:ScrollAndSelectEntrance(slot0_1.selectedIndex + 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.overviewBtn, function ()
		slot0_1:emit(WorldCollectionMediator.ON_ACHIEVE_OVERVIEW)
	end, SFX_PANEL)
	triggerToggle(slot0_1.topToggles:Find("all"), true)
end

slot0_0.willExit = function(slot0)
	slot0.subviewAchAward:Destroy()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.SetAchievementList = function(slot0, slot1)
	slot0.baseEntranceList = slot1
end

slot0_0.BuildEntranceScrollPos = function(slot0)
	slot0.entrancePos = {}
	slot0.entranceIndexDic = {}

	for slot4, slot5 in ipairs(slot0.achEntranceList) do
		table.insert(slot0.entrancePos, slot0.scrollEntrance:HeadIndexToValue(slot4 - 1))

		slot0.entranceIndexDic[slot5.id] = slot4

		if nowWorld():AnyUnachievedAchievement(slot5) then
			table.insert(slot0.achAwardIndexList, slot4)
		end
	end
end

slot0_0.UpdateEntranceFilter = function(slot0, slot1)
	local slot2
	if slot1 then
		slot0.achEntranceList = underscore.filter(slot0.baseEntranceList, function (slot0)
			slot1, slot2, slot3 = nowWorld():CountAchievements(slot0)

			return slot3 > slot1 + slot2
		end)
	else
		slot0.achEntranceList = underscore.to_array(slot0.baseEntranceList)
	end

	slot0:UpdateGetAllAwardBtn()

	slot0.achAwardIndexList = {}
	slot0.entranceOjbecDic = {}

	slot0.scrollEntrance:SetTotalCount(#slot0.achEntranceList)
	slot0:BuildEntranceScrollPos()

	slot0.contextData.entranceId = defaultValue(slot0.contextData.entranceId, 0)
	slot2 = defaultValue(slot0.entranceIndexDic[slot0.contextData.entranceId], 1)

	if slot0.achEntranceList[slot2] then
		slot0:ScrollAndSelectEntrance(slot2)
	else
		setActive(slot0.entrancePanel:Find("page_left"), false)
		setActive(slot0.entrancePanel:Find("page_right"), false)
	end
end

slot0_0.UpdateGetAllAwardBtn = function(slot0)
	slot1, slot2 = nowWorld():GetFinishAchievements(slot0.achEntranceList)

	setActive(slot0.btnGetAll, pg.gameset.world_target_obtain.key_value <= #slot1)
end

slot0_0.FlushEntranceItem = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(slot1) do
		slot7 = slot0.entranceIndexDic[slot6.id]

		if not nowWorld():AnyUnachievedAchievement(slot0.achEntranceList[slot7]) then
			if slot0.entranceOjbecDic[slot7] then
				setActive(slot0.entranceOjbecDic[slot7]:Find("icon/tip"), false)
			end

			table.removebyvalue(slot0.achAwardIndexList, slot7)
		end
	end

	slot0:UpdateGetAllAwardBtn()
end

slot0_0.UpdateAchievement = function(slot0, slot1, slot2)
	local slot3, slot8
	if slot2 or slot0.selectedIndex ~= slot1 then
		slot3 = slot0.selectedIndex
		slot0.selectedIndex = slot1

		for slot6, slot7 in ipairs({
			slot3,
			slot0.selectedIndex
		}) do
			slot8 = slot0.entranceOjbecDic[slot7]

			if slot8 then
				setActive(slot8:Find("icon/select"), slot0.selectedIndex == slot7)
			end
		end

		slot0.entrance = slot0.achEntranceList[slot0.selectedIndex]

		slot0:FlushAchievement()
	end
end

slot0_0.GetAwardIndex = function(slot0, slot1)
	if #slot0.achEntranceList == 0 then
		return nil
	end

	slot2 = slot0.entrancePos[#slot0.achEntranceList] - 1

	if slot1 then
		slot3 = slot0.scrollEntrance.value + slot2

		for slot7 = 1, #slot0.achAwardIndexList do
			if slot3 < slot0.entrancePos[slot0.achAwardIndexList[slot7]] then
				return slot0.achAwardIndexList[slot7]
			end
		end

		return nil
	else
		slot3 = slot0.scrollEntrance.value

		for slot7 = #slot0.achAwardIndexList, 1, -1 do
			if slot0.entrancePos[slot0.achAwardIndexList[slot7]] < slot3 then
				return slot0.achAwardIndexList[slot7]
			end
		end

		return nil
	end
end

slot0_0.ScrollAndSelectEntrance = function(slot0, slot1)
	slot0:UpdateAchievement(slot1, true)
	slot0.scrollEntrance:ScrollTo(math.clamp(slot0.entrancePos[slot1] - (slot0.entrancePos[#slot0.achEntranceList] - 1) / 2, 0, 1))
end

slot0_0.UpdateJumpBtn = function(slot0)
	setActive(slot0.rtMain:Find("list_bg/jump_icon_left"), slot0:GetAwardIndex(false))
	setActive(slot0.rtMain:Find("list_bg/jump_icon_right"), slot0:GetAwardIndex(true))
end

slot0_0.FlushAchievement = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9
	slot0_1:UpdateJumpBtn()

	slot1 = nowWorld()
	slot0_1.showHiddenDesc = slot1:IsNormalAchievementAchieved(slot0_1.entrance)
	slot0_1.targetList = slot1:GetAchievements(slot0_1.entrance)

	slot0_1.targetItemList:align(#slot0_1.targetList)

	slot2 = slot0_1.entrance:GetBaseMap()

	GetImageSpriteFromAtlasAsync("world/targeticon/" .. slot2.config.entrance_mapicon, "", slot0_1.entranceTitle)
	setText(slot0_1.entranceTitle:Find("name"), slot2:GetName(slot0_1.entrance))
	setText(slot0_1.entranceTitle:Find("deco_id"), slot0_1.entrance.config.serial_number)

	slot3, slot4, slot5 = slot1:CountAchievements(slot0_1.entrance)

	setText(slot0_1.entranceTitle:Find("progress_text"), slot3 + slot4 .. "/" .. slot5)

	slot6, slot7 = slot1:AnyUnachievedAchievement(slot0_1.entrance)
	slot8 = slot0_1.achAwardRect:Find("award")

	if slot7 then
		setActive(slot0_1.achAwardRect:Find("get_mask"), slot6)
		setActive(slot0_1.achAwardRect:Find("got_mask"), false)
	else
		slot9 = slot0_1.entrance:GetAchievementAwards()
		slot7 = slot9[#slot9]

		setActive(slot0_1.achAwardRect:Find("get_mask"), false)
		setActive(slot0_1.achAwardRect:Find("got_mask"), true)
	end

	updateDrop(slot8, slot7.drop)
	onButton(slot0_1, slot8, function ()
		slot0_1:showAchAwardPanel(slot0_1.entrance)
	end, SFX_PANEL)
	setText(slot0_1.achAwardRect:Find("star_count/Text"), slot3 + slot4 .. "/" .. slot7.star)
	setActive(slot0_1.achAchieveBtn, slot6)
	setActive(slot0_1.entrancePanel:Find("page_left"), slot0_1.selectedIndex > 1)
	setActive(slot0_1.entrancePanel:Find("page_right"), slot0_1.selectedIndex < #slot0_1.achEntranceList)
end

slot0_0.flushAchieveUpdate = function(slot0, slot1)
	slot0:FlushEntranceItem(slot1)
	slot0:FlushAchievement()
end

slot0_0.showAchAwardPanel = function(slot0, slot1)
	slot0.subviewAchAward:Load()
	slot0.subviewAchAward:ActionInvoke("Setup", slot1)
	slot0.subviewAchAward:ActionInvoke("Show")
end

return slot0_0

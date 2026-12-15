local slot0_0
slot0_0 = class("IdolMedalCollectionView", import("view.base.BaseUI"))
slot0_0.FADE_OUT_TIME = 1
slot0_0.PAGE_NUM = 5
slot0_0.MEDAL_NUM_PER_PAGE = 3

slot0_0.getUIName = function(slot0)
	return "IdolMedalCollectionUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:checkAward()
	setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), COLOR_RED) .. "/" .. #slot0.allIDList)
	triggerToggle(slot0.switchBtnList[1], true)
end

slot0_0.willExit = function(slot0)
end

slot0_0.initData = function(slot0)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(ActivityConst.IDOL_MEDAL_COLLECTION)
	slot0.allIDList = slot0.activityData:GetPicturePuzzleIds()
	slot0.pageIDList = {}

	for slot4 = 1, slot0_0.PAGE_NUM do
		slot0.pageIDList[slot4] = {}

		for slot8 = 1, slot0_0.MEDAL_NUM_PER_PAGE do
			slot0.pageIDList[slot4][slot8] = slot0.allIDList[(slot4 - 1) * slot0_0.MEDAL_NUM_PER_PAGE + slot8]
		end
	end

	slot0.activatableIDList = slot0.activityData.data1_list
	slot0.activeIDList = slot0.activityData.data2_list
	slot0.curPage = nil
	slot0.newMedalID = nil
end

slot0_0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot1 = slot0._tf:Find("NotchAdapt")
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.progressText = slot1:Find("ProgressImg/ProgressText")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot2 = slot0._tf:Find("MedalContainer")
	slot0.medalItemList = {
		slot2:Find("Medal1"),
		slot2:Find("Medal2"),
		slot2:Find("Medal3")
	}
	slot3 = slot1:Find("SwitchBtnList")
	slot0.switchBtnList = {}

	for slot7 = 1, 5 do
		slot0.switchBtnList[slot7] = slot3:Find("Button" .. slot7)
	end
end

slot0_0.addListener = function(slot0_1)
	local slot5, slot4_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot4_1 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.music_collection.tip
		})
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.helpBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.switchBtnList) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 == true then
				slot0_1.curPage = slot4_1

				slot0_1:updateSwitchBtnTF()
				slot0_1:updateMedalContainerView(slot4_1)
			end
		end, SFX_PANEL)
	end

	addSlip(SLIP_TYPE_HRZ, slot0_1.bg, function ()
		if slot0_1.curPage > 1 then
			triggerToggle(slot0_1.switchBtnList[slot0_1.curPage - 1], true)
		else
			return
		end
	end, function ()
		if slot0_1.curPage < slot0_0.PAGE_NUM then
			triggerToggle(slot0_1.switchBtnList[slot0_1.curPage + 1], true)
		else
			return
		end
	end)
end

slot0_0.updateMedalContainerView = function(slot0, slot1)
	local slot2
	slot2 = slot0.pageIDList[slot1]

	for slot6, slot7 in ipairs(slot2) do
		slot0:updateMedalView(slot2, slot7)
	end
end

slot0_0.updateMedalView = function(slot0, slot1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot4 = table.contains(slot0.activeIDList, slot2_1)
	slot5 = table.contains(slot0.activatableIDList, slot2_1)
	slot5 = slot5 and not slot4
	slot6 = not slot4 and not slot5
	slot7 = slot0.medalItemList[table.indexof(slot1, slot2_1, 1)]
	slot8 = slot7:Find("Active")
	slot9 = slot7:Find("Activable")
	slot10 = slot7:Find("DisActive")

	setActive(slot8, slot4)
	setActive(slot9, slot5)
	setActive(slot10, slot6)

	if slot8 then
		setImageSprite(slot8, GetSpriteFromAtlas("ui/musicfestivalmedalcollectionui_atlas", tostring(slot2_1)))
	end

	if slot5 then
		onButton(slot0, slot9, function ()
			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot2_1,
				actId = ActivityConst.IDOL_MEDAL_COLLECTION
			})
		end, SFX_PANEL)
	end

	if slot6 then
		setText(slot10, slot0.activityData:getConfig("config_client").unlock_desc[table.indexof(slot0.allIDList, slot2_1, 1)])
	end
end

slot0_0.updateSwitchBtnTF = function(slot0)
	local slot6, slot8
	for slot4, slot5 in ipairs(slot0.switchBtnList) do
		slot6 = slot5:Find("Tip")
		slot7 = slot6:Find("Text")
		slot8 = slot0:caculateActivatable(slot4)

		if slot8 == 0 or slot4 == slot0.curPage then
			setActive(slot6, false)
		end

		if slot8 > 0 and slot4 ~= slot0.curPage then
			setActive(slot6, true)
			setText(slot7, slot8)
		end
	end
end

slot0_0.updateAfterSubmit = function(slot0, slot1)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(ActivityConst.IDOL_MEDAL_COLLECTION)
	slot0.activatableIDList = slot0.activityData.data1_list
	slot0.activeIDList = slot0.activityData.data2_list
	slot0.newMedalID = slot1

	triggerToggle(slot0.switchBtnList[slot0.curPage], true)
	setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), COLOR_RED) .. "/" .. #slot0.allIDList)
	slot0:checkAward()
end

slot0_0.UpdateActivity = function(slot0)
end

slot0_0.caculateActivatable = function(slot0, slot1)
	local slot3
	slot3 = 0

	for slot7, slot8 in ipairs(slot0.pageIDList[slot1]) do
		slot10 = table.contains(slot0.activatableIDList, slot8)

		if not table.contains(slot0.activeIDList, slot8) and slot10 then
			slot3 = slot3 + 1
		end
	end

	return slot3
end

slot0_0.checkAward = function(slot0)
	if #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 ~= 1 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = ActivityConst.IDOL_MEDAL_COLLECTION
		})
	end
end

return slot0_0

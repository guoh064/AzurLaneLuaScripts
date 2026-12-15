local slot0_0
slot0_0 = class("IdolMasterMedalCollectionView", import("view.base.BaseUI"))
slot0_0.FADE_OUT_TIME = 1
slot0_0.PAGE_NUM = 7
slot0_0.MEDAL_NUM_PER_PAGE = 2
slot0_0.MEDAL_STATUS_UNACTIVATED = 1
slot0_0.MEDAL_STATUS_ACTIVATED = 2
slot0_0.MEDAL_STATUS_ACTIVATABLE = 3
slot0_0.INDEX_CONVERT = {
	1,
	2,
	5,
	6,
	7,
	4,
	3
}

slot0_0.getUIName = function(slot0)
	return "IdolMasterMedalCollectionUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:checkAward()
	setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), "#8CD5FFFF") .. "/" .. #slot0.allIDList)
	triggerToggle(slot0.switchBtnList[1], true)
end

slot0_0.willExit = function(slot0)
	if LeanTween.isTweening(go(slot0.photo)) then
		LeanTween.cancel(go(slot0.photo), false)
	end
end

slot0_0.initData = function(slot0)
	local slot5
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(ActivityConst.IDOL_MASTER_MEDAL_ID)
	slot0.allIDList = slot0.activityData:GetPicturePuzzleIds()
	slot0.pageIDList = {}

	for slot4 = 1, slot0_0.PAGE_NUM do
		slot5 = slot0_0.INDEX_CONVERT[slot4]
		slot0.pageIDList[slot4] = {}

		for slot9 = 1, slot0_0.MEDAL_NUM_PER_PAGE do
			slot0.pageIDList[slot4][slot9] = slot0.allIDList[(slot5 - 1) * slot0_0.MEDAL_NUM_PER_PAGE + slot9]
		end
	end

	slot0.activatableIDList = slot0.activityData.data1_list
	slot0.activeIDList = slot0.activityData.data2_list
	slot0.curPage = nil
	slot0.newMedalID = nil
end

slot0_0.findUI = function(slot0)
	local slot1, slot2
	slot0.bg = slot0._tf:Find("BG")
	slot1 = slot0._tf:Find("NotchAdapt")
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.progressText = slot1:Find("ProgressImg/ProgressText")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot2 = slot0._tf:Find("SwitchBtnList")
	slot0.tplButtom = findTF(slot2, "tplButtom")
	slot0.imgGot = slot1:Find("ProgressImg/got")
	slot0.switchBtnList = {}

	for slot6 = 1, slot0_0.PAGE_NUM do
		local slot7_1
		slot7_1 = tf(instantiate(go(slot0.tplButtom)))

		LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "icon" .. slot6, function (slot0)
			if slot7_1 then
				setImageSprite(findTF(slot7_1, "icon"), slot0, true)
			end
		end)
		LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "iconSelect" .. slot6, function (slot0)
			if slot7_1 then
				setImageSprite(findTF(slot7_1, "iconSelect"), slot0, true)
			end
		end)
		setParent(slot7_1, slot2)
		setActive(slot7_1, true)
		table.insert(slot0.switchBtnList, slot7_1)
	end

	slot0.infoNode = slot0._tf:Find("book/info")
	slot0.photoNode = slot0._tf:Find("book/photo")
	slot0.photo = slot0.photoNode:Find("got")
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
			helps = pg.gametip.idolmaster_collection.tip
		})
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.helpBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.switchBtnList) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 == true then
				slot0_1.curPage = slot4_1

				slot0_1:updateSwitchBtnTF()
				slot0_1:updateMedalContainerView(slot4_1, slot0_1.curPage ~= slot4_1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0:checkAward()
end

slot0_0.updateMedalContainerView = function(slot0, slot1, slot2)
	slot3 = slot0.pageIDList[slot1]

	slot0:updatePhotoNode(slot3[1], slot2)
	slot0:updateInfoNode(slot3[2])
end

slot0_0.getMedalStatus = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = table.contains(slot0.activeIDList, slot1)
	slot3 = table.contains(slot0.activatableIDList, slot1) and not slot2
	slot4 = not slot2 and not slot3

	if slot2 then
		return slot0_0.MEDAL_STATUS_ACTIVATED
	elseif slot3 then
		return slot0_0.MEDAL_STATUS_ACTIVATABLE
	elseif slot4 then
		return slot0_0.MEDAL_STATUS_UNACTIVATED
	end
end

slot0_0.updatePhotoNode = function(slot0_1, slot1_1, slot2)
	local slot4, slot5, slot6, slot7, slot3_1
	slot3_1 = slot0_1.photoNode:Find("task")
	slot4 = slot0_1.photoNode:Find("get")
	slot5 = slot0_1.photoNode:Find("got")
	slot6 = slot0_1:getMedalStatus(slot1_1)
	slot7 = (slot0_1.curPage - 1) * slot0_0.MEDAL_NUM_PER_PAGE + 1

	if slot6 == slot0_0.MEDAL_STATUS_UNACTIVATED then
		LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "task" .. slot7, function (slot0)
			setImageSprite(slot3_1, slot0, true)
			setActive(slot3_1, true)
		end)
	else
		setActive(slot3_1, false)
	end

	if slot6 == slot0_0.MEDAL_STATUS_ACTIVATED then
		if slot2 then
			setActive(slot0_1.photo, false)
			LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "photo" .. slot0_1.curPage, function (slot0)
				local slot1
				setImageSprite(slot0_1.photo, slot0, true)

				if LeanTween.isTweening(go(slot0_1.photo)) then
					LeanTween.cancel(go(slot0_1.photo), false)
				end

				GetComponent(slot0_1.photo, typeof(CanvasGroup)).alpha = 0
				slot1 = LeanTween.value(go(slot0_1.photo), 0, 1, 0.3)

				slot1:setOnUpdate(System.Action_float(function (slot0)
					GetComponent(slot0_1.photo, typeof(CanvasGroup)).alpha = slot0
				end))
				setActive(slot0_1.photo, true)
			end)
		else
			LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "photo" .. slot0_1.curPage, function (slot0)
				setImageSprite(slot0_1.photo, slot0, true)
				setActive(slot0_1.photo, true)
			end)
		end
	else
		setActive(slot0_1.photo, false)
	end

	setActive(slot4, slot6 == slot0_0.MEDAL_STATUS_ACTIVATABLE)

	if slot6 == slot0_0.MEDAL_STATUS_ACTIVATABLE then
		onButton(slot0_1, slot0_1.photoNode, function ()
			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot1_1,
				actId = slot0_1.activityData.id
			})
		end, SFX_PANEL)
	end
end

slot0_0.updateInfoNode = function(slot0_1, slot1_1)
	local slot3, slot5, slot6, slot2_1, slot4_1
	slot2_1 = slot0_1.infoNode:Find("task")
	slot3 = slot0_1.infoNode:Find("get")
	slot4_1 = slot0_1.infoNode:Find("got")
	slot5 = slot0_1:getMedalStatus(slot1_1)
	slot6 = (slot0_1.curPage - 1) * slot0_0.MEDAL_NUM_PER_PAGE + 2

	if slot5 == slot0_0.MEDAL_STATUS_UNACTIVATED then
		LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "task" .. slot6, function (slot0)
			setImageSprite(slot2_1, slot0, true)
			setActive(slot2_1, true)
		end)
	else
		setActive(slot2_1, false)
	end

	if slot5 == slot0_0.MEDAL_STATUS_ACTIVATED then
		LoadSpriteAtlasAsync("ui/idolmastermedalcollectionui_atlas", "info" .. slot0_1.curPage, function (slot0)
			setImageSprite(slot4_1, slot0, true)
			setActive(slot4_1, true)
		end)
	else
		setActive(slot4_1, false)
	end

	setActive(slot3, slot5 == slot0_0.MEDAL_STATUS_ACTIVATABLE)

	if slot5 == slot0_0.MEDAL_STATUS_ACTIVATABLE then
		onButton(slot0_1, slot0_1.infoNode, function ()
			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot1_1,
				actId = slot0_1.activityData.id
			})
		end, SFX_PANEL)
	end
end

slot0_0.updateSwitchBtnTF = function(slot0)
	local slot6, slot7, slot8
	for slot4, slot5 in ipairs(slot0.switchBtnList) do
		slot6 = slot5:Find("tip")
		slot7 = slot0:caculateActivatable(slot4)

		if slot7 == 0 or slot4 == slot0.curPage then
			setActive(slot6, false)
		end

		if slot7 > 0 and slot4 ~= slot0.curPage then
			setActive(slot6, true)
		end

		slot8 = slot4 == slot0.curPage

		setActive(slot5:Find("icon"), not slot8)
		setActive(slot5:Find("iconSelect"), slot8)
	end
end

slot0_0.updateAfterSubmit = function(slot0, slot1)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(ActivityConst.IDOL_MASTER_MEDAL_ID)
	slot0.activatableIDList = slot0.activityData.data1_list
	slot0.activeIDList = slot0.activityData.data2_list
	slot0.newMedalID = slot1

	triggerToggle(slot0.switchBtnList[slot0.curPage], true)
	setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), COLOR_WHITE) .. "/" .. #slot0.allIDList)
	slot0:checkAward()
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
	setActive(slot0.imgGot, #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 == 1)

	if #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 ~= 1 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = ActivityConst.IDOL_MASTER_MEDAL_ID
		})
		setActive(slot0.imgGot, true)
	end
end

return slot0_0

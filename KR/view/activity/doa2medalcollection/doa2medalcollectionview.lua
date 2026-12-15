local slot0_0, slot1_0
slot0_0 = class("Doa2MedalCollectionView", import("view.base.BaseUI"))
slot0_0.FADE_OUT_TIME = 1
slot0_0.PAGE_NUM = 9
slot0_0.MEDAL_NUM_PER_PAGE = 2
slot1_0 = "ui/doa2medalcollectionui_atlas"

slot0_0.getUIName = function(slot0)
	return "Doa2MedalCollectionUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:checkAward()

	if slot0.activeIDList then
		setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), COLOR_WHITE) .. "/" .. #slot0.allIDList)
	end

	triggerToggle(slot0.switchBtnList[1], true)
end

slot0_0.willExit = function(slot0)
	if LeanTween.isTweening(go(slot0.picture)) then
		LeanTween.cancel(go(slot0.picture), false)
	end
end

slot0_0.getBGM = function(slot0)
	return "doa-az-story-1"
end

slot0_0.initData = function(slot0)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(ActivityConst.DOA_MEDAL_ACT_ID)

	if not slot0.activityData then
		return
	end

	slot0.allIDList = slot0.activityData:GetPicturePuzzleIds()
	slot0.pageIDList = {}

	for slot4 = 1, slot0_0.PAGE_NUM do
		slot0.pageIDList[slot4] = {}

		for slot8 = 1, slot0_0.MEDAL_NUM_PER_PAGE do
			slot0.pageIDList[slot4][slot8] = slot0.allIDList[(slot4 - 1) * slot0_0.MEDAL_NUM_PER_PAGE + slot8]
		end
	end

	slot0.activatableIDList = slot0.activityData and slot0.activityData.data1_list or {}
	slot0.activeIDList = slot0.activityData and slot0.activityData.data2_list
	slot0.curPage = nil
	slot0.newMedalID = nil
end

slot0_0.findUI = function(slot0)
	local slot1, slot2, slot11, slot13
	slot0.bg = slot0._tf:Find("BG")
	slot1 = slot0._tf:Find("NotchAdapt")
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.progressText = slot1:Find("ProgressImg/ProgressText")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot2 = slot0._tf:Find("SwitchBtnList")
	slot0.tplButtom = findTF(slot2, "tplButtom")

	setActive(slot0.tplButtom, false)

	slot0.imgGot = slot1:Find("ProgressImg/got")
	slot0.switchBtnList = {}
	slot0.medalTfList = {}

	for slot6 = 1, slot0_0.PAGE_NUM do
		local slot7_1
		slot7_1 = tf(instantiate(go(slot0.tplButtom)))

		LoadSpriteAtlasAsync(slot1_0, "ship" .. slot6 .. "Icon", function (slot0)
			if slot7_1 then
				setImageSprite(findTF(slot7_1, "icon"), slot0, true)
			end
		end)
		LoadSpriteAtlasAsync(slot1_0, "ship" .. slot6 .. "Name", function (slot0)
			if slot7_1 then
				setImageSprite(findTF(slot7_1, "name"), slot0, true)
			end
		end)

		slot11 = function(slot0)
			if slot7_1 then
				setImageSprite(findTF(slot7_1, "nameSelect"), slot0, true)
			end
		end

		LoadSpriteAtlasAsync(slot1_0, "ship" .. slot6 .. "NameSelect", slot11)
		setParent(slot7_1, slot2)
		setActive(slot7_1, true)
		table.insert(slot0.switchBtnList, slot7_1)

		for slot11 = 1, slot0_0.MEDAL_NUM_PER_PAGE do
			slot13 = findTF(slot0._tf, "MedalContainer/medal" .. (slot6 - 1) * slot0_0.MEDAL_NUM_PER_PAGE + slot11)

			setActive(slot13, false)
			GetComponent(findTF(slot13, "disAcive/lock"), typeof(Image)):SetNativeSize()
			GetComponent(findTF(slot13, "disAcive/unlock"), typeof(Image)):SetNativeSize()
			table.insert(slot0.medalTfList, slot13)
		end
	end

	slot0.picture = findTF(slot0._tf, "picture")
	slot0.pictureName = findTF(slot0._tf, "picture/name")
	slot0.leftPage = findTF(slot0._tf, "book/leftPage")
	slot0.rightPage = findTF(slot0._tf, "book/rightPage")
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
			helps = pg.gametip.doa_collection.tip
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

slot0_0.updateMedalContainerView = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot8
	if slot2 then
		setActive(slot0_1.picture, false)
		LoadSpriteAtlasAsync(slot1_0, "pictureImage" .. slot1, function (slot0)
			local slot1
			setImageSprite(slot0_1.picture, slot0, true)

			if LeanTween.isTweening(go(slot0_1.picture)) then
				LeanTween.cancel(go(slot0_1.picture), false)
			end

			slot1 = LeanTween.value(go(slot0_1.picture), 0, 1, 0.3)

			slot1:setOnUpdate(System.Action_float(function (slot0)
				GetComponent(slot0_1.picture, typeof(CanvasGroup)).alpha = slot0
			end))
			setActive(slot0_1.picture, true)
		end)
	else
		setActive(slot0_1.picture, true)
		LoadSpriteAtlasAsync(slot1_0, "pictureImage" .. slot1, function (slot0)
			setImageSprite(slot0_1.picture, slot0, true)
		end)
	end

	slot6 = function(slot0)
		setImageSprite(slot0_1.pictureName, slot0, true)
	end

	LoadSpriteAtlasAsync(slot1_0, "pictureName" .. slot1, slot6)

	for slot6 = 1, #slot0_1.medalTfList do
		slot8 = (slot1 - 1) * slot0_0.MEDAL_NUM_PER_PAGE + slot0_0.MEDAL_NUM_PER_PAGE

		if (slot1 - 1) * slot0_0.MEDAL_NUM_PER_PAGE < slot6 and slot6 <= slot8 then
			setActive(slot0_1.medalTfList[slot6], true)
		else
			setActive(slot0_1.medalTfList[slot6], false)
		end
	end

	if slot0_1.pageIDList then
		slot3 = slot0_1.pageIDList[slot1]

		for slot7, slot8 in ipairs(slot3) do
			slot0_1:updateMedalView(slot3, slot8)
		end
	end
end

slot0_0.updateMedalView = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot8
	slot3 = table.contains(slot0_1.activeIDList, slot2_1)
	slot4 = table.contains(slot0_1.activatableIDList, slot2_1) and not slot3
	slot5 = not slot3 and not slot4
	slot8 = slot0_1.medalTfList[(slot0_1.curPage - 1) * slot0_0.MEDAL_NUM_PER_PAGE + table.indexof(slot1, slot2_1, 1)]

	if slot3 then
		setActive(findTF(slot8, "isActive"), true)
		setActive(findTF(slot8, "disAcive"), false)
	else
		setActive(findTF(slot8, "isActive"), false)
		setActive(findTF(slot8, "disAcive"), true)

		if slot4 then
			onButton(slot0_1, findTF(slot8, "disAcive"), function ()
				pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
					id = slot2_1,
					actId = slot0_1.activityData.id
				})
			end, SFX_PANEL)
			setActive(findTF(slot8, "disAcive/lock"), false)
			setActive(findTF(slot8, "disAcive/unlock"), true)
		else
			setActive(findTF(slot8, "disAcive/lock"), true)
			setActive(findTF(slot8, "disAcive/unlock"), false)
		end
	end
end

slot0_0.updateSwitchBtnTF = function(slot0)
	local slot4, slot6, slot7
	setText(slot0.leftPage, (slot0.curPage - 1) * slot0_0.MEDAL_NUM_PER_PAGE + 1)

	slot4 = slot0_0.MEDAL_NUM_PER_PAGE

	setText(slot0.rightPage, (slot0.curPage - 1) * slot4 + 2)

	for slot4, slot5 in ipairs(slot0.switchBtnList) do
		slot6 = slot5:Find("Tip")
		slot7 = slot0:caculateActivatable(slot4)

		if slot7 == 0 then
			setActive(slot6, false)
		end

		if slot7 > 0 then
			setActive(slot6, true)
		end
	end
end

slot0_0.updateAfterSubmit = function(slot0, slot1)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(ActivityConst.DOA2_MEDAL_ACT_ID)
	slot0.activatableIDList = slot0.activityData.data1_list
	slot0.activeIDList = slot0.activityData.data2_list
	slot0.newMedalID = slot1

	triggerToggle(slot0.switchBtnList[slot0.curPage], true)
	setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), COLOR_WHITE) .. "/" .. #slot0.allIDList)
	slot0:checkAward()
end

slot0_0.caculateActivatable = function(slot0, slot1)
	local slot2
	slot2 = 0

	if not slot0.pageIDList then
		return slot2
	end

	for slot7, slot8 in ipairs(slot0.pageIDList[slot1]) do
		slot10 = table.contains(slot0.activatableIDList, slot8)

		if not table.contains(slot0.activeIDList, slot8) and slot10 then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot0_0.checkAward = function(slot0)
	if not slot0.activeIDList then
		return
	end

	setActive(slot0.imgGot, #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 == 1)

	if #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 ~= 1 and not slot0.awardFlag then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = ActivityConst.DOA_MEDAL_ACT_ID
		})
		setActive(slot0.imgGot, true)

		slot0.awardFlag = true
	end
end

return slot0_0

local slot3, slot4, slot5, slot0_0, slot1_0, slot2_0
slot0_0 = class("CollectionBookLayer", import("view.base.BaseUI"))
slot1_0 = 3
slot2_0 = 3
slot3 = 1
slot4 = 2
slot5 = 3

slot0_0.getUIName = function(slot0)
	return "CollectionBookUI"
end

slot0_0.init = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityById(CollectionBookMediator.ACT_ID)
	slot0.collectInfo = slot2:getData1List()

	if not slot0.collectInfo then
		slot0.collectInfo = {}
	end

	slot0.taskIds = slot2:getConfig("config_client").collect_task
	slot0.pageCollectSiteIds = {}

	for slot6 = 1, slot2_0 do
		table.insert(slot0.pageCollectSiteIds, pg.task_data_template[slot0.taskIds[slot6]].target_id)
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot4, slot5, slot6, slot7
	slot0_1._ad = findTF(slot0_1._tf, "ad")

	onButton(slot0_1, findTF(slot0_1._tf, "ad/close"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot4 = function()
		slot0_1:closeView()
	end

	onButton(slot0_1, findTF(slot0_1._tf, "ad/buttom"), slot4, SFX_CANCEL)

	slot0_1.tags = {}

	for slot4 = 1, slot1_0 do
		local slot5_1
		slot5_1 = slot4
		slot6 = findTF(slot0_1._tf, "ad/tag/bg_part_" .. slot5_1)
		slot7 = findTF(slot0_1._tf, "ad/tag/btn_part_" .. slot5_1)

		table.insert(slot0_1.tags, {
			btn = slot7,
			bg = slot6,
			index = slot5_1
		})
		onButton(slot0_1, slot7, function ()
			slot0_1:selectTag(slot5_1)
		end, SFX_CONFIRM)
		setText(findTF(slot6, "ad/text"), i18n("collection_book_tag_" .. slot5_1))
		setText(findTF(slot7, "ad/text"), i18n("collection_book_tag_" .. slot5_1))
	end

	slot0_1.pages = {}

	for slot4 = 1, slot2_0 do
		slot5 = slot4

		table.insert(slot0_1.pages, {
			tf = findTF(slot0_1._tf, "ad/page_" .. slot5),
			index = slot5
		})
	end

	slot0_1.awardPanelTf = findTF(slot0_1._tf, "ad/award_panel")

	onButton(slot0_1, findTF(slot0_1.awardPanelTf, "btnGet"), function ()
		pg.m02:sendNotification(GAME.SUBMIT_TASK, slot0_1.taskIds[slot0_1.selectTagIndex])
	end, SFX_CONFIRM)
	slot0_1:selectTag(1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._ad)
end

slot0_0.selectTag = function(slot0, slot1)
	slot0.selectTagIndex = slot1

	slot0:updateTag()
	slot0:updatePage()
	slot0:updateAwardPanel()
end

slot0_0.updateTag = function(slot0)
	local slot5, slot7
	for slot4 = 1, #slot0.tags do
		slot5 = slot0.tags[slot4]

		setActive(slot5.bg, slot5.index == slot0.selectTagIndex)
		setActive(slot5.btn, slot5.index ~= slot0.selectTagIndex)

		slot7 = getProxy(TaskProxy):getTaskById(slot0.taskIds[slot4])

		if slot7 and slot7:getTaskStatus() == 1 then
			setActive(findTF(slot5.btn, "ad/tip"), true)
		else
			setActive(findTF(slot5.btn, "ad/tip"), false)
		end
	end
end

slot0_0.updatePage = function(slot0)
	local slot5
	for slot4 = 1, #slot0.pages do
		slot5 = slot0.pages[slot4]

		setActive(slot5.tf, slot5.index == slot0.selectTagIndex)

		if slot5.index == 1 then
			slot0:updatePage1(slot5.tf, slot0.pageCollectSiteIds[slot5.index])
		elseif slot5.index == 2 then
			slot0:updatePage2(slot5.tf, slot0.pageCollectSiteIds[slot5.index])
		elseif slot5.index == 3 then
			slot0:updatePage3(slot5.tf, slot0.pageCollectSiteIds[slot5.index])
		end
	end
end

slot0_0.updatePage1 = function(slot0, slot1, slot2)
	local slot3
	if not slot0.page1Items then
		slot0.page1Items = {}
		slot3 = findTF(slot1, "list/content/itemTpl")
		slot4 = findTF(slot1, "list/content")

		setActive(slot3, false)

		for slot8 = 1, #slot2 do
			slot9 = slot0:getCollectDataBySiteId(slot2[slot8])
			slot10 = tf(instantiate(slot3))

			setParent(slot10, slot4)
			setActive(slot10, true)
			LoadImageSpriteAsync(pg.activity_holiday_site[slot9.site_id].jumpto[3][1], "", findTF(slot10, "place/mask/icon"), true)
			setText(findTF(slot10, "bg_title/text"), pg.activity_holiday_site[slot9.site_id].jumpto[1][1])
			setText(findTF(slot10, "desc/text"), pg.activity_holiday_site[slot9.site_id].jumpto[2][1])
			setText(findTF(slot10, "desc/lock"), i18n("collection_book_lock_place"))
			slot0:setNumText(findTF(slot10, "place/num_1"), findTF(slot10, "place/num_2"), slot8)
			table.insert(slot0.page1Items, {
				tf = slot10,
				index = slot8,
				site_id = slot9.site_id
			})
		end
	end

	for slot6 = 1, #slot0.page1Items do
		slot7 = slot0.page1Items[slot6].tf
		slot8 = slot0:getSiteOpen(slot0.page1Items[slot6].site_id)

		setActive(findTF(slot7, "place/mask"), slot8)
		setActive(findTF(slot7, "place/bg/icon_lock"), not slot8)
		setActive(findTF(slot7, "bg_title/text"), slot8)
		setActive(findTF(slot7, "bg_title/lock"), not slot8)
		setActive(findTF(slot7, "desc/text"), slot8)
		setActive(findTF(slot7, "desc/lock"), not slot8)
	end
end

slot0_0.updatePage2 = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot7, slot8, slot10, slot11, slot12, slot13
	if not slot0_1.page2Items then
		slot0_1.page2Items = {}
		slot3 = findTF(slot1, "list/content/itemTpl")
		slot4 = findTF(slot1, "list/content")

		setActive(slot3, false)

		for slot8 = 1, #slot2 do
			local slot9_1
			slot9_1 = slot0_1:getCollectDataBySiteId(slot2[slot8])
			slot10 = tf(instantiate(slot3))

			setParent(slot10, slot4)
			setActive(slot10, true)
			onButton(slot0_1, slot10, function ()
				if slot0_1:getSiteOpen(slot9_1.site_id) then
					pg.NewStoryMgr.GetInstance():Play(slot9_1.luaID, function ()
					end, true)
				end
			end, SFX_CONFIRM)
			LoadImageSpriteAsync("bg/" .. slot9_1.icon, "", findTF(slot10, "mask/icon"), true)

			slot12 = slot0_1:getMemoryData(slot9_1.luaID)
			slot13 = findTF(slot10, "desc")

			if slot12 then
				setText(slot13, slot12.title)
			else
				setText(slot13, "")
			end

			slot0_1:setNumText(findTF(slot10, "num_1"), findTF(slot10, "num_2"), slot8)
			table.insert(slot0_1.page2Items, {
				tf = slot10,
				index = slot8,
				site_id = slot9_1.site_id
			})
		end
	end

	for slot6 = 1, #slot0_1.page2Items do
		slot7 = slot0_1.page2Items[slot6].tf
		slot8 = slot0_1:getSiteOpen(slot0_1.page2Items[slot6].site_id)
		slot10 = findTF(slot7, "desc_lock")
		slot11 = findTF(slot7, "lock")
		slot12 = findTF(slot7, "mask/icon")

		setActive(findTF(slot7, "desc"), slot8)
		setActive(slot10, not slot8)
		setActive(slot11, not slot8)
		setActive(slot12, slot8)
	end
end

slot0_0.StoryData = {}

slot0_0.getMemoryData = function(slot0, slot1)
	local slot7
	if slot0_0.StoryData[slot1] then
		return slot0_0.StoryData[slot1]
	end

	for slot5, slot6 in ipairs(pg.memory_template.all) do
		slot7 = pg.memory_template[slot6]

		if slot7.story == slot1 then
			slot0_0.StoryData[slot1] = Clone(slot7)

			return slot0_0.StoryData[slot1]
		end
	end

	return nil
end

slot0_0.updatePage3 = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot8, slot10, slot11, slot12, slot13, slot14, slot16, slot17
	if not slot0_1.page3Items then
		slot0_1.page3Items = {}
		slot3 = findTF(slot1, "list/content/itemTpl")
		slot4 = findTF(slot1, "list/content")
		slot8 = ScrollRect
		slot0_1.page3ScrollRect = GetComponent(findTF(slot1, "list"), typeof(slot8))
		slot0_1.leftA = findTF(slot1, "left_aix")
		slot0_1.rightA = findTF(slot1, "right_aix")

		setActive(slot0_1.leftA, false)

		slot5 = slot0_1.page3ScrollRect.onValueChanged

		slot5:AddListener(function ()
			if slot0_1.page3ScrollRect.normalizedPosition.x <= 0.01 then
				setActive(slot0_1.leftA, false)
			elseif slot0_1.page3ScrollRect.normalizedPosition.x >= 1 then
				setActive(slot0_1.rightA, false)
			else
				setActive(slot0_1.leftA, true)
				setActive(slot0_1.rightA, true)
			end
		end)
		setActive(slot3, false)

		for slot8 = 1, #slot2 do
			local slot9_1
			slot9_1 = slot0_1:getCollectDataBySiteId(slot2[slot8])
			slot10 = tf(instantiate(slot3))

			setParent(slot10, slot4)
			setActive(slot10, true)

			slot11 = findTF(slot10, "ad/mask/icon")
			slot12 = tonumber(slot9_1.icon)
			slot13 = pg.ship_skin_template[slot12]
			slot14 = ""

			if slot13 then
				slot14 = HXSet.hxLan(slot9_1.name)
				slot16 = slot0_0.StaticGetPaintingName(slot13.painting)

				slot0_1._loader:GetPaintingPrefab({
					slot11,
					slot16,
					"biandui"
				}, true, nil)
			else
				print("skin_id no exist" .. slot12)
			end

			onButton(slot0_1, slot10, function ()
				if slot0_1:getSiteOpen(slot9_1.site_id) then
					pg.NewStoryMgr.GetInstance():Play(slot9_1.luaID, function ()
					end, true)
				end
			end, SFX_CONFIRM)

			findTF(slot10, "ad").anchoredPosition = Vector2(0, slot8 % 2 == 0 and 0 or 25)

			setText(findTF(slot10, "ad/name"), slot14)

			slot17 = findTF(slot10, "ad/name_lock")

			slot0_1:setNumText(findTF(slot10, "ad/num_1"), findTF(slot10, "ad/num_2"), slot8)
			table.insert(slot0_1.page3Items, {
				tf = slot10,
				index = slot8,
				site_id = slot9_1.site_id
			})
		end
	end

	for slot6 = 1, #slot0_1.page3Items do
		slot7 = slot0_1.page3Items[slot6].tf
		slot8 = slot0_1:getSiteOpen(slot0_1.page3Items[slot6].site_id)
		slot10 = findTF(slot7, "ad/name")
		slot11 = findTF(slot7, "ad/name_lock")
		slot12 = findTF(slot7, "ad/lock")

		setActive(findTF(slot7, "ad/mask/icon"), slot8)
		setActive(slot10, slot8)
		setActive(slot11, not slot8)
		setActive(slot12, not slot8)
	end
end

slot0_0.getSiteOpen = function(slot0, slot1)
	return table.contains(slot0.collectInfo, slot1)
end

slot0_0.getCollectDataBySiteId = function(slot0, slot1)
	for slot5, slot6 in ipairs(pg.activity_holiday_collection.all) do
		if pg.activity_holiday_collection[slot6].site_id == slot1 then
			return pg.activity_holiday_collection[slot6]
		end
	end

	return nil
end

slot0_0.StaticGetPaintingName = function(slot0)
	local slot1, slot3
	slot1 = slot0

	if checkABExist("painting/" .. slot1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1, 0) ~= 0 then
		slot1 = slot1 .. "_n"
	end

	if HXSet.isHx() then
		return slot1
	end

	slot3 = getProxy(SettingsProxy):GetMainPaintingVariantFlag(slot0) == slot0_0.PAINTING_VARIANT_EX

	if slot3 and not checkABExist("painting/" .. slot1 .. "_ex") then
		return slot1
	end

	return slot3 and slot1 .. "_ex" or slot1
end

slot0_0.setNumText = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = tostring(math.floor(slot3 / 10))
	slot5 = tostring(slot3 % 10)

	slot0:setChildVisible(slot1, false)
	slot0:setChildVisible(slot2, false)
	setActive(findTF(slot1, "num_" .. slot5), true)
	setActive(findTF(slot2, "num_" .. slot4), true)
end

slot0_0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0_0.updateAwardPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot8, slot9, slot10, slot11, slot5_1
	slot1 = slot0_1.taskIds[slot0_1.selectTagIndex]
	slot2 = getProxy(TaskProxy):getTaskById(slot1)
	slot2 = slot2 or getProxy(TaskProxy):getFinishTaskById(slot1)
	slot3 = findTF(slot0_1.awardPanelTf, "awardIcon")
	slot4 = slot2:getConfig("award_display")[1]
	slot5_1 = {
		type = slot4[1],
		id = slot4[2],
		count = slot4[3]
	}

	updateDrop(slot3, slot5_1)
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(slot0_0.ON_DROP, slot5_1)
	end, SFX_PANEL)
	setText(findTF(slot0_1.awardPanelTf, "progress"), slot2:getProgress() .. "/" .. slot2:getConfig("target_num"))
	setText(findTF(slot0_1.awardPanelTf, "desc"), slot2:getConfig("desc"))

	slot8 = findTF(slot0_1.awardPanelTf, "btnGet")
	slot9 = findTF(slot0_1.awardPanelTf, "btnGot")
	slot10 = findTF(slot0_1.awardPanelTf, "btnGo")
	slot11 = findTF(slot0_1.awardPanelTf, "imgGot")

	setText(findTF(slot8, "text"), i18n("task_get"))
	setText(findTF(slot9, "text"), i18n("avatarframe_got"))
	setText(findTF(slot10, "text"), i18n("task_get"))
	setActive(slot8, false)
	setActive(slot9, false)
	setActive(slot11, false)
	setActive(slot10, false)

	if slot2:getTaskStatus() == 0 then
		slot10:GetComponent("UIGrayScale").enabled = false
		slot10:GetComponent("UIGrayScale").enabled = true

		setActive(slot10, true)
	elseif slot2:getTaskStatus() == 1 then
		setActive(slot8, true)
	elseif slot2:getTaskStatus() == 2 then
		setActive(slot9, true)
		setActive(slot11, true)
	end
end

slot0_0.willExit = function(slot0)
	slot0.page3ScrollRect.onValueChanged:RemoveAllListeners()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._ad, slot0._tf)
end

return slot0_0

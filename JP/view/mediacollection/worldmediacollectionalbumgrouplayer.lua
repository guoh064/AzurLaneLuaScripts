local slot0_0
slot0_0 = class("WorldMediaCollectionAlbumGroupLayer", import(".WorldMediaCollectionSubLayer"))
slot0_0.ALBUM_TYPE_BASE = 1
slot0_0.ALBUM_TYPE_LOVE_LETTER = 2

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionAlbumGroupUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot0_0.super.OnInit(slot0_1)
	assert(slot0_1.viewParent, "Need assign ViewParent for " .. slot0_1.__cname)

	slot0_1.albumGroups = _.map(pg.activity_medal_group.all, function (slot0)
		return pg.activity_medal_group[slot0]
	end)
	slot1 = slot0_1._tf
	slot1 = slot1:Find("GroupRect")
	slot0_1.albumGroupList = slot1:GetComponent("LScrollRect")

	slot0_1.albumGroupList.onInitItem = function(slot0)
		slot0_1:onInitAlbumGroup(slot0)
	end

	slot0_1.albumGroupList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateAlbumGroup(slot0 + 1, slot1)
	end

	slot0_1.albumGroupInfos = {}
	slot1 = tf(slot0_1.albumGroupList)

	setActive(slot1:Find("GroupItem"), false)

	slot2 = tf(slot0_1.albumGroupList)
	slot0_1.albumGroupViewport = slot2:Find("Viewport")
	slot2 = tf(slot0_1.albumGroupList)
	slot2 = slot2:Find("Viewport/Content")
	slot0_1.albumGroupsGrid = slot2:GetComponent(typeof(GridLayoutGroup))
	slot0_1.loader = AutoLoader.New()
	slot3 = slot0_1._tf

	setText(slot3:Find("top/expireCheckBox/text"), i18n("word_show_expire_content"))

	slot2 = slot0_1._tf
	slot0_1.showExpireBtn = slot2:Find("top/expireCheckBox/click")
	slot2 = slot0_1._tf
	slot0_1.showExpireCheckBox = slot2:Find("top/expireCheckBox/checkBox/check")
	slot0_1.showExpire = false

	setActive(slot0_1.showExpireCheckBox, slot0_1.showExpire)
	onButton(slot0_1, slot0_1.showExpireBtn, function ()
		slot0_1.showExpire = not slot0_1.showExpire

		setActive(slot0_1.showExpireCheckBox, slot0_1.showExpire)
		slot0_1:ExpireFilter()
		slot0_1:UpdateView()
	end)

	slot2 = slot0_1._tf
	slot0_1.rectAnchorX = slot2:Find("GroupRect").anchoredPosition.x

	onToggle(slot0_1, slot0_1.toggleBase, function (slot0)
		if slot0 then
			slot0_1:SetPage(false)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.toggleLoveLetter, function (slot0)
		if slot0 then
			slot0_1:SetPage(true)
		end
	end, SFX_PANEL)

	slot0_1.initDic = {}
	slot0_1.cardItems = {}
	slot2 = slot0_1.rtScrollRect
	slot0_1.cardList = slot2:GetComponent("LScrollRect")

	slot0_1.cardList.onInitItem = function(slot0)
		slot0_1:onInitCard(slot0)
	end

	slot0_1.cardList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateCard(slot0, slot1)
	end

	slot0_1.cardList.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnCard(slot0, slot1)
	end

	slot2 = pg.EasyRedDotMgr.GetInstance()
	slot4 = slot0_1.toggleLoveLetter

	slot2:RegisterRedDot(slot4:Find("tip"), {
		"love_letter_unlock_letter"
	}, function (slot0)
		setActive(slot0, getProxy(LoveLetterProxy):IsTipUnlockLetter())
	end)

	if slot0_1.contextData.albumType == slot0_0.ALBUM_TYPE_LOVE_LETTER then
		triggerToggle(slot0_1.toggleLoveLetter, true)
	else
		triggerToggle(slot0_1.toggleBase, true)
	end
end

slot0_0.SetPage = function(slot0_1, slot1)
	setActive(slot0_1.rtGroupRect, not slot1)
	setActive(slot0_1.rtExpireCheckBox, not slot1)
	setActive(slot0_1.rtLoveLetterPanel, slot1)

	if not slot0_1.initDic[slot1] then
		switch(slot1, {
			[false] = function ()
				slot0_1:ExpireFilter()
				slot0_1:UpdateView()
			end,
			[true] = function ()
				slot0_1:updateLoveLetterPage()
			end
		}, nil)

		slot0_1.initDic[slot1] = true
	end
end

slot0_0.onInitAlbumGroup = function(slot0_1, slot1_1)
	if slot0_1.exited then
		return
	end

	onButton(slot0_1, slot1_1, function ()
		local slot0
		slot0 = slot0_1.albumGroupInfos[slot1_1]

		if slot0 then
			slot0_1.viewParent:ShowAlbum(slot0)
		end
	end, SOUND_BACK)
end

slot0_0.onUpdateAlbumGroup = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.albumGroups[slot1]
	slot0.albumGroupInfos[slot2] = slot3

	slot0.loader:GetSpriteQuiet(slot3.entrance_picture, "", tf(slot2):Find("BG"))
	setActive(tf(slot2):Find("expireMask"), ActivityMedalGroup.IsMedalGroupCollectionGrey(slot3.id) and ActivityMedalGroup.GetMedalGroupStateByID(slot3.id) < ActivityMedalGroup.STATE_ACTIVE)
end

slot0_0.Return2MemoryGroup = function(slot0)
	slot0.albumGroupList:SetTotalCount(#slot0.albumGroups, slot0:GetIndexRatio(0))
end

slot0_0.SwitchReddotMemory = function(slot0)
	local slot1
	slot1 = 0
	slot2 = getProxy(PlayerProxy):getRawData().id

	for slot6, slot7 in ipairs(slot0.albumGroups) do
		if PlayerPrefs.GetInt("ALBUM_GROUP_NOTIFICATION" .. slot2 .. " " .. slot7.id, 0) == 1 then
			slot1 = slot6

			break
		end
	end

	if slot1 == 0 then
		return
	end

	slot0.albumGroupList:SetTotalCount(#slot0.albumGroups, slot0:GetIndexRatio(slot1))
end

slot0_0.GetIndexRatio = function(slot0, slot1)
	slot2 = 0

	if slot1 > 0 then
		slot4 = slot0.albumGroupsGrid.cellSize.y + slot0.albumGroupsGrid.spacing.y
		slot5 = slot0.albumGroupsGrid.constraintCount
		slot2 = Mathf.Clamp01((slot4 * math.floor((slot1 - 1) / slot5) + slot0.albumGroupList.paddingFront) / (slot4 * math.ceil(#slot0.albumGroups / slot5) - slot0.albumGroupViewport.rect.height))
	end

	return slot2
end

slot0_0.ExpireFilter = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(pg.activity_medal_group.all) do
		slot7 = pg.activity_medal_group[slot6]
		slot8 = ActivityMedalGroup.GetMedalGroupStateByID(slot7.id)

		if slot0.showExpire or ActivityMedalGroup.STATE_ACTIVE <= slot8 then
			table.insert(slot1, slot7)
		end
	end

	slot0.albumGroups = slot1
end

slot0_0.UpdateView = function(slot0)
	local slot3
	slot3 = slot0._tf:Find("GroupRect")

	setAnchoredPosition(slot3, {
		x = WorldMediaCollectionScene.WorldRecordLock() and 0 or slot0.rectAnchorX
	})
	slot0.albumGroupList:SetTotalCount(#slot0.albumGroups, 0)
end

slot0_0.updateLoveLetterPage = function(slot0_1)
	local slot1
	slot1 = getProxy(LoveLetterProxy)
	slot0_1.cardInfos = slot1:GetDisplayLetterList()

	onDelayTick(function ()
		slot0_1.cardList.enabled = true

		slot0_1.cardList:SetTotalCount(#slot0_1.cardInfos, 0)
	end, 0.001)
end

slot0_0.onInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = LoveLetterShipCard.New(slot1)
	slot0_1.cardItems[slot1] = slot2_1

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.shipGroup then
			slot0_1:emit(WorldMediaCollectionMediator.OPEN_LOVE_LETTER_DISPLAY, slot2_1.shipGroup.id)
		end
	end)
end

slot0_0.onUpdateCard = function(slot0, slot1, slot2)
	local slot3, slot6, slot8, slot5_1
	slot3 = slot0.cardItems[slot2]

	if not slot3 then
		slot0:onInitCard(slot2)

		slot3 = slot0.cardItems[slot2]
	end

	slot5_1 = slot0.cardInfos[slot1 + 1]

	slot3:update(slot5_1)

	slot6 = pg.EasyRedDotMgr.GetInstance()
	slot8 = slot2.transform

	slot6:RegisterRedDot(slot8:Find("content/pick_up"), {
		"love_letter_unlock_letter"
	}, function (slot0)
		local slot1_2
		slot1_2 = getProxy(LoveLetterProxy)
		slot1_2 = slot1_2:GetGroupData(slot5_1.id)

		setActive(slot0, underscore.any(slot1_2:GetDisplayLetterList(), function (slot0)
			return not slot1_2:GetLetterUnlock(slot0)
		end))
	end)
end

slot0_0.onReturnCard = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.cardItems[slot2]

	if slot3 then
		slot3:clear()
	end

	slot0.cardItems[slot2] = nil
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cardItems) do
		pg.EasyRedDotMgr.GetInstance():UnRegisterRedDot(slot4.transform:Find("content/pick_up"))
	end

	pg.EasyRedDotMgr.GetInstance():UnRegisterRedDot(slot0.toggleLoveLetter:Find("tip"))
end

return slot0_0

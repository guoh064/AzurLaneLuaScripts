local slot0_0
slot0_0 = class("BackYardGarnitureLayer", import("..base.BaseUI"))

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2
	slot2 = PoolMgr.GetInstance()

	slot2:GetUI("BackYardIndexUI", true, function (slot0)
		slot0_1.filterTF = tf(slot0)

		slot1_1()
	end)
end

slot0_0.SORT_FUNC = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot3 = slot3 or 1
	slot4 = slot2:getSameConfigIdCount(slot0.configId) == slot0.count and 1 or 0
	slot5 = slot2:getSameConfigIdCount(slot1.configId) == slot1.count and 1 or 0

	if slot4 == slot5 then
		if slot3 == BackYardShopFilterPanel.ORDER_MODE_ASC then
			return slot0.id < slot1.id
		else
			return slot1.id < slot0.id
		end
	else
		return slot4 < slot5
	end
end

slot0_0.getUIName = function(slot0)
	return "BackYardGarnitureUI"
end

slot0_0.setFurnitrues = function(slot0, slot1)
	slot0.furnitureVOs = slot1
end

slot0_0.setHouseVO = function(slot0, slot1, slot2)
	slot0.furnitruesPackage = slot1
	slot0.curHouse = slot2
end

slot0_0.setUserThemes = function(slot0, slot1)
	slot0.userThemes = slot1 or {}

	slot0:initThemes()
end

slot0_0.setdormProxy = function(slot0, slot1)
	slot0.dormProxy = slot1
end

slot0_0.init = function(slot0)
	slot0.decoratePanel = slot0:findTF("decoratePanel")
	slot0.saveBtn = slot0:findTF("save", slot0.decoratePanel)
	slot0.clearBtn = slot0:findTF("clear", slot0.decoratePanel)
	slot0.themesPanel = slot0:findTF("bg/frame/themes", slot0.decoratePanel)
	slot0.shopBtn = slot0:findTF("shop", slot0.decoratePanel)
	slot0.limitText = slot0:findTF("decoratePanel/bg/frame/limit/value/Text")
	slot0.rightBtn = slot0:findTF("bg/rightBtn", slot0.decoratePanel)
	slot0.leftBtn = slot0:findTF("bg/leftBtn", slot0.decoratePanel)
	slot0.rightCG = GetOrAddComponent(slot0.rightBtn, typeof(CanvasGroup))
	slot0.leftCG = GetOrAddComponent(slot0.leftBtn, typeof(CanvasGroup))
	slot0.themebox = slot0:findTF("theme_box")
	slot0.themeFrame = slot0.themebox:Find("frame")
	slot0.msgbox = slot0.themebox:Find("msg")
	slot0.msgboxContent = slot0.msgbox:Find("bound/Text"):GetComponent(typeof(Text))
	slot0.msgboxComfirmBtn = slot0.msgbox:Find("control/save_btn")

	setParent(slot0.filterTF, slot0._tf)

	slot0.orderMode = nil
	slot0.filterPanel = slot0:findTF("decoratePanel/bg/filter")
	slot0.filterBtn = slot0:findTF("filter_btn", slot0.filterPanel)
	slot0.sortBtn = slot0:findTF("sort_btn", slot0.filterPanel)
	slot0.sortBtnAsc = slot0:findTF("asc", slot0.sortBtn)
	slot0.sortBtnDasc = slot0:findTF("dasc", slot0.sortBtn)
	slot0.searchBar = slot0:findTF("InputField", slot0.filterPanel)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot6
	slot0_1.descrationItems = {}

	slot0_1:initThemeBox()
	slot0_1:initDecorations()

	slot1 = slot0_1:findTF("types", slot0_1.decoratePanel)

	for slot5 = 0, 6 do
		local slot7_1
		slot6 = slot1:GetChild(slot5)
		slot7_1 = slot5

		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1:filter(slot7_1)

				slot0_1.contextData.index = slot7_1
			end
		end, SFX_PANEL)

		if slot5 == 0 then
			triggerToggle(slot6, true)
		end
	end

	onButton(slot0_1, slot0_1.saveBtn, function ()
		slot0_1:emit(BackYardGarnitureMediator.SAVE_FURNITURE)
	end, SFX_FURNITRUE_SAVE)
	onButton(slot0_1, slot0_1.clearBtn, function ()
		slot0_1:emit(BackYardGarnitureMediator.ClEAR_FURNITURE, true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		slot0_1:emit(BackYardGarnitureMediator.OPEN_SHOP)
		setActive(slot0_1._tf, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterBtn, function ()
		slot0_1:showFilterPanel()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.sortBtn, function (slot0)
		slot0_1.orderMode = slot0 and BackYardShopFilterPanel.ORDER_MODE_ASC or BackYardShopFilterPanel.ORDER_MODE_DASC

		setActive(slot0_1.sortBtnAsc, slot0)
		setActive(slot0_1.sortBtnDasc, not slot0)

		if slot0_1.indexPanel then
			slot0_1.indexPanel:filterFurnitures(slot0_1.decorationVOs, slot0_1.orderMode)
			slot0_1.scrollRect:SetTotalCount(#slot0_1.decorationVOs, slot0_1.contextData.rectValue or 0)
		else
			slot0_1:filter(slot0_1.contextData.index or 0)
		end
	end, SFX_PANEL, SFX_PANEL)
	triggerToggle(slot0_1.sortBtn, true)
	onInputChanged(slot0_1, slot0_1.searchBar, function (slot0)
		local slot1
		slot0_1.searchKey = slot0
		slot1 = slot0_1.contextData.index
		slot1 = slot1 or 0

		if slot1 == 0 then
			slot0_1:filterTheme()
		else
			slot0_1:filter(slot1)
		end
	end)
end

slot0_0.addTheme = function(slot0, slot1)
	slot0.userThemes[slot1.id] = slot1

	table.insert(slot0.allThemeVOs, slot1)
	slot0:filterTheme()
end

slot0_0.deleteTheme = function(slot0, slot1)
	slot0.userThemes[slot1] = nil

	for slot5, slot6 in pairs(slot0.allThemeVOs) do
		if slot6.id == slot1 and slot6.type == BackYardTheme.TYPE_USER then
			table.remove(slot0.allThemeVOs, slot5)

			break
		end
	end

	slot0:filterTheme()
end

slot0_0.initThemes = function(slot0_1)
	local slot1, slot2
	if not slot0_1.themeInited then
		slot0_1.allThemeVOs = {}
		slot1 = pg.backyard_theme_template

		for slot5, slot6 in pairs(slot1.all) do
			if slot1[slot6].is_view == 1 then
				table.insert(slot0_1.allThemeVOs, BackYardTheme.New({
					id = slot6
				}))
			end
		end

		slot2 = slot0_1.themesPanel
		slot0_1.themeRect = slot2:GetComponent("LScrollRect")

		slot0_1.themeRect.onInitItem = function(slot0)
			slot0_1:onInitTheme(slot0)
		end

		slot0_1.themeRect.onUpdateItem = function(slot0, slot1)
			slot0_1:onUpdateTheme(slot0, slot1)
		end

		slot0_1.themeTFs = {}
		slot0_1.themeInited = true
	end

	if slot0_1.userThemes then
		for slot4, slot5 in pairs(slot0_1.userThemes) do
			table.insert(slot0_1.allThemeVOs, slot5)
		end
	end

	slot0_1:filterTheme()
end

slot0_0.onInitTheme = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1:createDecoration(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		slot0_1.selectThemeVO = slot2_1.themeVO

		slot0_1:openThemeBox()
	end)
	onButton(slot0_1, slot2_1.add, function ()
		slot0_1.selectThemeVO = {
			id = 0
		}

		slot0_1:openThemeBox()
	end)

	slot0_1.themeTFs[slot1] = slot2_1
end

slot0_0.onUpdateTheme = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.themeTFs[slot2]

	if not slot3 then
		slot0:onInitTheme(slot2)

		slot3 = slot0.themeTFs[slot2]
	end

	slot3:updateTheme(slot0.themeVOs[slot1 + 1], slot0.curHouse)
end

slot0_0.filterTheme = function(slot0_1)
	local slot1, slot2
	slot0_1.themeVOs = {}
	slot1 = ipairs
	slot2 = slot0_1.allThemeVOs or {}

	for slot4, slot5 in slot1(slot2) do
		if slot5:isBought(slot0_1.furnitureVOs) and slot5:isMatchSearchKey(slot0_1.searchKey) then
			table.insert(slot0_1.themeVOs, slot5)
		end
	end

	table.sort(slot0_1.themeVOs, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:isUsing(slot0_1.curHouse) and 0 or 1
		slot3 = slot1:isUsing(slot0_1.curHouse) and 0 or 1

		if slot2 == slot3 then
			if slot0.type == slot1.type then
				return slot0.id < slot1.id
			else
				return slot0.type < slot1.type
			end
		else
			return slot3 < slot2
		end
	end)

	slot1 = 0

	for slot5, slot6 in ipairs(slot0_1.themeVOs) do
		if slot6.type == BackYardTheme.TYPE_USER then
			slot1 = slot1 + 1
		end
	end

	if slot1 < BackYardTheme.MAX_USER_THEME then
		table.insert(slot0_1.themeVOs, {
			id = 0
		})
	end

	slot0_1.themeRect:SetTotalCount(#slot0_1.themeVOs, -1)
end

slot0_0.applyTheme = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2 = {}
	slot3 = pg.furniture_data_template
	slot4_1 = pg.furniture_data_template

	table.sort(slot1, function (slot0, slot1)
		local slot4, slot5
		if (slot0.parent ~= 0 and 1 or 0) == (slot1.parent ~= 0 and 1 or 0) then
			slot4 = slot4_1[slot0.id] and slot4_1[slot0.id].type == Furniture.TYPE_STAGE and 1 or 0
			slot5 = slot4_1[slot1.id] and slot4_1[slot1.id].type == Furniture.TYPE_STAGE and 1 or 0

			if slot4 == slot5 then
				return table.getCount(slot1.child or {}) < table.getCount(slot0.child or {})
			else
				return slot5 < slot4
			end
		else
			return slot0.parent < slot1.parent
		end
	end)

	for slot8, slot9_1 in ipairs(slot1) do
		table.insert(slot2, function (slot0)
			local slot1
			slot1 = Furniture.New(slot9_1)

			if slot1.position then
				slot0_1:emit(BackYardGarnitureMediator.ADD_FURNITURE, slot1, slot0)
			else
				slot0()
			end
		end)
	end

	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn()
	seriesAsync(slot2, function ()
		pg.UIMgr.GetInstance():LoadingOff()
		slot0_1:filterTheme()
	end)
end

slot0_0.getCloneFurniture = function(slot0, slot1)
	local slot2, slot3, slot8
	slot2 = slot0.furnitruesPackage
	slot3 = Clone(slot1)

	if slot2.furnitures[slot1.id] and not slot1:isPaper() then
		for slot7 = 1, slot1.count - 1 do
			slot8 = slot1:getCloneId(slot7)

			if not slot2.furnitures[slot8] then
				slot3.id = slot8

				break
			end
		end
	end

	return slot3
end

slot0_0.createDecoration = function(slot0, slot1)
	slot3 = slot0:findTF("itemtpl/icon", slot1)

	return {
		go = slot1,
		maskTF = slot0:findTF("itemtpl/mask", slot1),
		iconImg = slot3:GetComponent(typeof(Image)),
		comfortableTF = slot0:findTF("itemtpl/comfortable/Text", slot1),
		newTF = slot0:findTF("itemtpl/new_bg", slot1),
		add = slot0:findTF("itemtpl/Add", slot1),
		count = slot0:findTF("itemtpl/count", slot1),
		update = function (slot0, slot1, slot2)
			slot0.furniture = slot1
			slot0.iconImg.sprite = LoadSprite("furnitureicon/" .. slot1:getConfig("icon"))

			setText(slot0.comfortableTF, shortenString(slot1:getConfig("name"), 4))
			SetActive(slot0.maskTF, slot2.furnitures[slot1.id])

			if slot1.count > 1 then
				slot3 = slot2:getSameConfigIdCount(slot1.configId)

				setText(slot0.count, slot3 .. "/" .. slot1.count)
				SetActive(slot0.maskTF, slot3 == slot1.count)
			else
				setText(slot0.count, "")
			end

			SetActive(slot0.newTF, slot1.isNew)
		end,
		updateTheme = function (slot0, slot1, slot2)
			SetActive(slot0.add, slot1.id <= 0)

			if slot1.id > 0 then
				slot0.themeVO = slot1
				slot0.iconImg.sprite = LoadSprite("furnitureicon/" .. slot1:getIcon("icon"))

				setText(slot0.comfortableTF, shortenString(slot1:getName(), 4))
				SetActive(slot0.maskTF, slot1:isUsing(slot2))
				SetActive(slot0.newTF, false)
			end
		end
	}
end

slot0_0.initDecorations = function(slot0_1)
	slot0_1.itemsView = slot0_1:findTF("bg/frame/items", slot0_1.decoratePanel)
	slot0_1.scrollRect = slot0_1.itemsView:GetComponent("LScrollRect")

	slot0_1:filter(slot0_1.contextData.index or 0)

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:initDecoration(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateDecoration(slot0, slot1)
	end

	slot0_1.rightEventTrigger = pressPersistTrigger(slot0_1.rightBtn, 0.1, function ()
		if #slot0_1.decorationVOs == 0 then
			return
		end

		slot0_1.scrollRect:ScrollTo(math.min(slot0_1.scrollRect.value + 0.1, 1))
	end, nil, nil, nil, nil, SFX_PANEL)
	slot0_1.leftEventTrigger = pressPersistTrigger(slot0_1.leftBtn, 0.1, function ()
		slot0_1.scrollRect:ScrollTo(math.max(slot0_1.scrollRect.value - 0.1, 0))
	end, nil, nil, nil, nil, SFX_PANEL)
end

slot0_0.initDecoration = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1:createDecoration(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if not slot0_1.curHouse:canPutFurniture(slot2_1.furniture) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_cant_put_tip"))

			return
		end

		assert(slot0_1.furnitureVOs[slot2_1.furniture.id], "furniture is nil" .. slot2_1.furniture.id)

		slot0_1.furnitureVOs[slot2_1.furniture.id].isNew = nil

		slot2_1.furniture:clearPosition()
		slot0_1:emit(BackYardGarnitureMediator.ADD_FURNITURE, slot0_1:getCloneFurniture(slot2_1.furniture))
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.maskTF, function ()
		if slot2_1.furniture:isPaper() then
			slot0_1:emit(BackYardGarnitureMediator.REMOVE_PAPER, slot2_1.furniture:getConfig("type"))
		end
	end, SFX_PANEL)

	slot0_1.descrationItems[slot1] = slot2_1
end

slot0_0.updateDecoration = function(slot0, slot1, slot2)
	local slot3
	if not slot0.descrationItems then
		return
	end

	slot3 = slot0.descrationItems[slot2]

	if not slot3 then
		slot0:initDecoration(slot2)

		slot3 = slot0.descrationItems[slot2]
	end

	slot3:update(slot0.decorationVOs[slot1 + 1], slot0.furnitruesPackage)
end

slot0_0.filter = function(slot0_1, slot1)
	slot0_1:filterAll(slot1)

	if slot1 == BackYardConst.TAG_INDEX_THEME then
		return
	end

	if slot0_1.indexPanel then
		slot0_1.indexPanel:filterFurnitures(slot0_1.decorationVOs)
	else
		table.sort(slot0_1.decorationVOs, function (slot0, slot1)
			return slot0_0.SORT_FUNC(slot0, slot1, slot0_1.furnitruesPackage, slot0_1.orderMode)
		end)
	end

	slot0_1:SetTotalCount(slot1)
end

slot0_0.SetTotalCount = function(slot0, slot1)
	if slot0.scrollRect and slot0.scrollRect.value then
		slot0.contextData.rectValue = slot0.scrollRect.value
	end

	slot0.scrollRect:SetTotalCount(#slot0.decorationVOs, slot0.contextData.rectValue or 0)
	slot0:enableBothBtn(#slot0.decorationVOs == 0)
	slot0:updateTips(slot1)
end

slot0_0.filterAll = function(slot0, slot1)
	slot0.decorationVOs = {}

	setActive(slot0.themesPanel, slot1 == 0)
	setActive(slot0.itemsView, slot1 ~= 0)

	if slot1 == BackYardConst.TAG_INDEX_THEME then
		setText(slot0.limitText, "")
		slot0:enableBothBtn(table.getCount(slot0.themeVOs or {}) == 0)

		return
	end

	for slot5, slot6 in pairs(slot0.furnitureVOs) do
		if slot1 == slot6:getConfig("tag") and slot6:isMatchSearchKey(slot0.searchKey) then
			table.insert(slot0.decorationVOs, slot6)
		end
	end
end

slot0_0.enableBothBtn = function(slot0, slot1)
	local slot2
	slot2 = slot1 and 0.2 or 1
	slot0.rightCG.alpha = slot2
	slot0.leftCG.alpha = slot2
end

slot0_0.updateTips = function(slot0, slot1)
	if slot1 == BackYardConst.TAG_INDEX_THEME then
		setText(slot0.limitText, "")

		return
	end

	setText(slot0.limitText, slot0.curHouse:getCountByIndex(slot1) .. "/" .. pg.dorm_data_template[slot0.curHouse.level].limit[slot1])
end

slot0_0.updateDecorationTF = function(slot0, slot1)
	if slot1:isCloneFurnitrue() then
		slot0:filter(slot0.contextData.index or 0)

		return
	end

	if not slot1:isFurniture() then
		return
	end

	slot0.furnitureVOs[slot1.id] = slot1

	slot0:filter(slot0.contextData.index or 0)
end

slot0_0.initThemeBox = function(slot0_1)
	local slot1
	slot0_1.themeCancelBtn = slot0_1:findTF("frame/control/cancel_btn", slot0_1.themebox)
	slot0_1.themeDeleteBtn = slot0_1:findTF("frame/control/delete_btn", slot0_1.themebox)
	slot0_1.themeSaveBtn = slot0_1:findTF("frame/control/save_btn", slot0_1.themebox)
	slot0_1.themeSetBtn = slot0_1:findTF("frame/control/set_btn", slot0_1.themebox)
	slot0_1.themeInput = slot0_1:findTF("frame/bound/input", slot0_1.themebox)
	slot0_1.themeName = slot0_1:findTF("frame/bound/Name", slot0_1.themebox)
	slot0_1.themeNameText = slot0_1:findTF("Text", slot0_1.themeName)
	slot0_1.themeDesc = slot0_1:findTF("frame/bound/desc", slot0_1.themebox)
	slot1 = slot0_1:findTF("frame/bound/Icon", slot0_1.themebox)
	slot0_1.themeIcon = slot1:GetComponent(typeof(Image))
	slot0_1.selectThemeVO = nil

	onButton(slot0_1, slot0_1.themebox, function ()
		slot0_1:closeThemeBox()
	end)
	onButton(slot0_1, slot0_1.themeCancelBtn, function ()
		slot0_1:closeThemeBox()
	end)
	onButton(slot0_1, slot0_1.themeDeleteBtn, function ()
		slot0_1:emit(BackYardGarnitureMediator.DELETE_THEME, slot0_1.selectThemeVO.id)
	end)
	onButton(slot0_1, slot0_1.themeSaveBtn, function ()
		local slot0
		if table.getCount(slot0_1.curHouse.furnitures) == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_save_empty_theme"))

			return
		end

		slot0 = getInputText(slot0_1.themeInput)

		if wordVer(slot0) > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_name_forbid"))

			return
		end

		slot0_1:emit(BackYardGarnitureMediator.SAVE_THEME, slot0_1.dormProxy:getNewID(), slot0)
		slot0_1:closeThemeBox()
	end)
	onButton(slot0_1, slot0_1.themeSetBtn, function ()
		local slot2, slot3, slot6, slot0_2
		slot0_2 = function(slot0)
			if table.getCount(slot0) == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardScene_error_noFurniture"))

				return
			end

			slot0_1:emit(BackYardGarnitureMediator.ClEAR_FURNITURE)
			slot0_1:applyTheme(slot0)
			slot0_1:closeThemeBox()
		end

		if slot0_1.selectThemeVO:isOccupyed(slot0_1.furnitruesPackage, slot0_1.contextData.floor) then
			slot2 = slot0_1
			slot6 = slot0_1.selectThemeVO

			slot2:openMsgBox(i18n("backyarad_theme_replace", slot6:getName()), function ()
				slot0_2(Clone(slot0_1.selectThemeVO:getUsableFurnituresForFloor(slot0_1.furnitruesPackage, slot0_1.contextData.floor)))
				slot0_1:closeMsgBox()
			end)
		else
			slot3 = {}

			for slot7, slot8 in pairs(Clone(slot0_1.selectThemeVO.furnitruesByIds)) do
				table.insert(slot3, slot8)
			end

			slot0_2(slot3)
		end
	end)
	onInputChanged(slot0_1, slot0_1.themeInput, function ()
		if slot0_1.selectThemeVO.id <= 0 then
			setText(slot0_1.themeDesc, i18n("backyard_theme_save_tip", getInputText(slot0_1.themeInput)))
		end
	end)
end

slot0_0.openThemeBox = function(slot0)
	local slot1
	if not slot0.selectThemeVO then
		return
	end

	slot0.isOpenThemeBox = true

	if slot0.selectThemeVO.id > 0 then
		slot1 = slot0.selectThemeVO:getName()

		setText(slot0.themeNameText, slot0.selectThemeVO:getName())
		setText(slot0.themeDesc, i18n("backyard_theme_set_tip", slot1))

		slot0.themeIcon.sprite = LoadSprite("furnitureicon/" .. slot0.selectThemeVO:getIcon("icon"))
	else
		slot1 = slot0.dormProxy:getNewID()

		setInputText(slot0.themeInput, i18n("backyard_theme_defaultname") .. slot1)
		setText(slot0.themeDesc, i18n("backyard_theme_save_tip", i18n("backyard_theme_defaultname") .. slot1))

		slot0.themeIcon.sprite = LoadSprite("furnitureicon/default_theme")
	end

	setActive(slot0.themebox, true)
	setActive(slot0.msgbox, false)
	setActive(slot0.themeInput, slot0.selectThemeVO.id <= 0)
	setActive(slot0.themeName, slot0.selectThemeVO.id > 0)
	setActive(slot0.themeCancelBtn, slot0.selectThemeVO.id <= 0)
	setActive(slot0.themeDeleteBtn, slot0.selectThemeVO.id > 0 and slot0.selectThemeVO.type == BackYardTheme.TYPE_USER)
	setActive(slot0.themeSetBtn, slot0.selectThemeVO.id > 0)
	setActive(slot0.themeSaveBtn, slot0.selectThemeVO.id <= 0)
end

slot0_0.closeThemeBox = function(slot0)
	slot0.isOpenThemeBox = nil

	setActive(slot0.themebox, false)
end

slot0_0.openMsgBox = function(slot0, slot1, slot2_1)
	slot0.isOpenMsgBox = true

	setActive(slot0.msgbox, true)

	slot0.msgboxContent.text = slot1

	onButton(slot0, slot0.msgboxComfirmBtn, function ()
		if slot2_1 then
			slot2_1()
		end
	end, SFX_PANEL)
end

slot0_0.closeMsgBox = function(slot0)
	slot0.isOpenMsgBox = nil

	setActive(slot0.msgbox, false)
end

slot0_0.showFilterPanel = function(slot0_1)
	local slot1
	if not slot0_1.indexPanel then
		slot0_1.indexPanel = BackYardShopFilterPanel.New(slot0_1.filterTF, BackYardShopFilterPanel.TYPE_DECORATION)
		slot1 = slot0_1.indexPanel

		slot1:attach(slot0_1)

		slot0_1.indexPanel.confirmFunc = function()
			setText(slot0_1.filterBtn:Find("Text"), slot0_1.indexPanel.sortTxt)
			slot0_1:SetTotalCount(slot0_1.contextData.index or 0)
		end
	end

	slot0_1.indexPanel:show()
	slot0_1:filterAll(slot0_1.contextData.index or 0)
	slot0_1.indexPanel:setFilterData(slot0_1.decorationVOs)
	slot0_1.indexPanel:updateOrderMode(slot0_1.orderMode)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isOpenMsgBox then
		slot0:closeMsgBox()
	elseif slot0.isOpenThemeBox then
		slot0:closeThemeBox()
	elseif slot0.indexPanel and go(slot0.indexPanel._go).activeSelf then
		slot0.indexPanel:hide()
	else
		triggerButton(slot0.saveBtn)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.leftEventTrigger then
		ClearEventTrigger(slot0.leftEventTrigger)
	end

	if slot0.rightEventTrigger then
		ClearEventTrigger(slot0.rightEventTrigger)
	end

	if slot0.indexPanel then
		slot0.indexPanel:detach(slot0)
	end

	slot0:closeThemeBox()
	slot0:closeMsgBox()
	PoolMgr.GetInstance():ReturnUI("BackYardIndexUI", slot0.filterTF)
end

return slot0_0

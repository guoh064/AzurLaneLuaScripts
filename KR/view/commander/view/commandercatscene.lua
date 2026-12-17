local slot0_0
slot0_0 = class("CommanderCatScene", import("view.base.BaseUI"))
slot0_0.MODE_VIEW = 1
slot0_0.MODE_SELECT = 2
slot0_0.SELECT_MODE_SINGLE = 1
slot0_0.SELECT_MODE_MULTI = 2
slot0_0.PAGE_PLAY = 1
slot0_0.PAGE_TALENT = 2
slot0_0.PAGE_DOCK = 3
slot0_0.FLEET_TYPE_COMMON = 1
slot0_0.FLEET_TYPE_ACTBOSS = 2
slot0_0.FLEET_TYPE_HARD_CHAPTER = 3
slot0_0.FLEET_TYPE_CHALLENGE = 4
slot0_0.FLEET_TYPE_GUILDBOSS = 5
slot0_0.FLEET_TYPE_WORLD = 6
slot0_0.FLEET_TYPE_BOSSRUSH = 7
slot0_0.FLEET_TYPE_LIMIT_CHALLENGE = 8
slot0_0.FLEET_TYPE_BOSSSINGLE = 9
slot0_0.FLEET_TYPE_BOSSSINGLE_VARIABLE = 10
slot0_0.EVENT_SELECTED = "CommanderCatScene:EVENT_SELECTED"
slot0_0.EVENT_BACK = "CommanderCatScene:EVENT_BACK"
slot0_0.EVENT_FOLD = "CommanderCatScene:EVENT_FOLD"
slot0_0.EVENT_PREV_ONE = "CommanderCatScene:EVENT_PREV_ONE"
slot0_0.EVENT_NEXT_ONE = "CommanderCatScene:EVENT_NEXT_ONE"
slot0_0.EVENT_CLOSE_DESC = "CommanderCatScene:EVENT_CLOSE_DESC"
slot0_0.EVENT_OPEN_DESC = "CommanderCatScene:EVENT_OPEN_DESC"
slot0_0.EVENT_UPGRADE = "CommanderCatScene:EVENT_UPGRADE"
slot0_0.EVENT_QUICKLY_TOOL = "CommanderCatScene:EVENT_QUICKLY_TOOL"
slot0_0.EVENT_SWITCH_PAGE = "CommanderCatScene:EVENT_SWITCH_PAGE"
slot0_0.EVENT_PREVIEW_PLAY = "CommanderCatScene:EVENT_PREVIEW_PLAY"
slot0_0.EVENT_PREVIEW = "CommanderCatScene:EVENT_PREVIEW"
slot0_0.EVENT_PREVIEW_REVERSE = "CommanderCatScene:EVENT_PREVIEW_REVERSE"
slot0_0.EVENT_PREVIEW_ADDITION = "CommanderCatScene:EVENT_PREVIEW_ADDITION"
slot0_0.MSG_RESERVE_BOX = "CommanderCatScene:MSG_RESERVE_BOX"
slot0_0.MSG_QUICKLY_FINISH_TOOL_ERROR = "CommanderCatScene:MSG_QUICKLY_FINISH_TOOL_ERROR"
slot0_0.MSG_UPGRADE = "CommanderCatScene:MSG_UPGRADE"
slot0_0.MSG_LOCK = "CommanderCatScene:MSG_LOCK"
slot0_0.MSG_RENAME = "CommanderCatScene:MSG_RENAME"
slot0_0.MSG_FETCH_TALENT_LIST = "CommanderCatScene:MSG_FETCH_TALENT_LIST"
slot0_0.MSG_LEARN_TALENT = "CommanderCatScene:MSG_LEARN_TALENT"
slot0_0.MSG_UPDATE = "CommanderCatScene:MSG_UPDATE"
slot0_0.MSG_HOME_TIP = "CommanderCatScene:MSG_HOME_TIP"
slot0_0.MSG_BUILD = "CommanderCatScene:MSG_BUILD"
slot0_0.MSG_OPEN_BOX = "CommanderCatScene:MSG_OPEN_BOX"
slot0_0.MSG_BATCH_BUILD = "CommanderCatScene:MSG_BATCH_BUILD"
slot0_0.MSG_RES_UPDATE = "CommanderCatScene:MSG_RES_UPDATE"

slot0_0.getUIName = function(slot0)
	return "CommanderCatUI"
end

slot0_0.init = function(slot0)
	local slot1
	slot0.bgTF = slot0._tf:Find("background")
	slot0.bgImg = slot0.bgTF:GetComponent(typeof(Image))
	slot0.paintingTF = slot0._tf:Find("painting/frame")
	slot1 = slot0._tf
	slot0.blurPanel = slot1:Find("blur_panel")
	slot0.backBtn = findTF(slot0.blurPanel, "top/back_btn")
	slot0.topPanel = findTF(slot0.blurPanel, "top")
	slot0.pageContainer = findTF(slot0.blurPanel, "pages")
	slot0.leftPanel = findTF(slot0.blurPanel, "left_panel")
	slot0.eyeBtn = findTF(slot0.leftPanel, "eye")
	slot0.helpBtn = findTF(slot0.leftPanel, "help_btn")
	slot0.titles = {
		[slot0_0.PAGE_PLAY] = findTF(slot0._tf, "blur_panel/top/title/play"),
		[slot0_0.PAGE_TALENT] = findTF(slot0._tf, "blur_panel/top/title/talent"),
		[slot0_0.PAGE_DOCK] = findTF(slot0._tf, "blur_panel/top/title/Text")
	}
	slot0.toggles = {
		[slot0_0.PAGE_PLAY] = findTF(slot0.leftPanel, "toggles/play"),
		[slot0_0.PAGE_TALENT] = findTF(slot0.leftPanel, "toggles/talent"),
		[slot0_0.PAGE_DOCK] = findTF(slot0.leftPanel, "toggles/detail")
	}
	slot0.pages = {
		[slot0_0.PAGE_PLAY] = CommanderCatPlayPage.New(slot0.pageContainer, slot0.event, slot0.contextData),
		[slot0_0.PAGE_TALENT] = CommanderCatTalentPage.New(slot0.pageContainer, slot0.event, slot0.contextData),
		[slot0_0.PAGE_DOCK] = CommanderCatDockPage.New(slot0.pageContainer, slot0.event, slot0.contextData)
	}
	slot0.detailPage = CommanderDetailPage.New(slot0.pageContainer, slot0.event, slot0.contextData)
	slot0.contextData.msgBox = CommanderMsgBoxPage.New(pg.UIMgr.GetInstance().OverlayMain, slot0.event)
	slot0.contextData.treePanel = CommanderTreePage.New(pg.UIMgr.GetInstance().OverlayMain, slot0.event)
	slot0.commanderPaintingUtil = CommanderPaintingUtil.New(slot0.paintingTF)
	slot0.resources = {
		findTF(slot0.blurPanel, "top/res/1/Text"):GetComponent(typeof(Text)),
		findTF(slot0.blurPanel, "top/res/2/Text"):GetComponent(typeof(Text)),
		findTF(slot0.blurPanel, "top/res/3/Text"):GetComponent(typeof(Text))
	}
	slot0.goldTxt = findTF(slot0.blurPanel, "top/res/gold/Text"):GetComponent(typeof(Text))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.pageType == slot0_0.PAGE_PLAY or slot0_1.pageType == slot0_0.PAGE_TALENT then
			triggerButton(slot0_1.toggles[slot0_0.PAGE_DOCK])
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_commander_info.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.eyeBtn, function ()
		slot0_1:Fold()
	end, SFX_PANEL)
	addSlip(SLIP_TYPE_HRZ, slot0_1.bgTF, function ()
		slot0_1:emit(CommanderCatScene.EVENT_PREV_ONE, slot0_1.selectedCommander.id)
	end, function ()
		slot0_1:emit(CommanderCatScene.EVENT_NEXT_ONE, slot0_1.selectedCommander.id)
	end)

	slot0_1.contextData.mode = slot0_1.contextData.mode or slot0_0.MODE_VIEW

	slot0_1:RegisterEvent()
	slot0_1:UpdateStyle()
	slot0_1:UpdateResources()
	slot0_1:UpdateGold()
	slot0_1:UpdateToggles()
	triggerButton(slot0_1.toggles[slot0_0.PAGE_DOCK])
	setActive(slot0_1.toggles[slot0_0.PAGE_DOCK], false)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(slot0_0.EVENT_SELECTED, function (slot0, slot1, slot2)
		slot0_1:UpdateMainView(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.EVENT_BACK, function (slot0)
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	slot0_1:bind(slot0_0.MSG_RESERVE_BOX, function (slot0, slot1)
		slot0_1:UpdateResources()
		slot0_1:UpdateGold()
	end)
	slot0_1:bind(slot0_0.MSG_RES_UPDATE, function (slot0)
		slot0_1:UpdateGold()
	end)
	slot0_1:bind(slot0_0.MSG_BUILD, function (slot0)
		slot0_1:UpdateResources()
	end)
end

slot0_0.UpdateStyle = function(slot0_1)
	setActive(slot0_1.helpBtn, slot0_0.MODE_VIEW == slot0_1.contextData.mode)

	if slot0_1.contextData.mode == slot0_0.MODE_SELECT then
		if slot0_1.contextData.maxCount > 1 then
			setActive(slot0_1.topPanel, false)
			onButton(slot0_1, go(slot0_1.bgTF), function ()
				slot0_1:emit(slot0_0.ON_BACK)
			end, SOUND_BACK)
		end

		setActive(slot0_1.leftPanel, false)
	end
end

slot0_0.UpdateResources = function(slot0)
	local slot7
	for slot5, slot6 in pairs(getProxy(CommanderProxy):getPools()) do
		slot7 = slot0.resources[slot6.id]

		if slot7 then
			slot7.text = slot6:getItemCount()
		end
	end
end

slot0_0.UpdateGold = function(slot0)
	slot0.goldTxt.text = getProxy(PlayerProxy):getRawData().gold
end

slot0_0.UpdateToggles = function(slot0_1)
	for slot4_1, slot5_1 in pairs(slot0_1.toggles) do
		onButton(slot0_1, slot5_1, function ()
			if slot0_1.pageType then
				setActive(slot0_1.toggles[slot0_1.pageType]:Find("Image"), false)
			end

			slot0_1:SwitchPage(slot4_1)
			setActive(slot5_1:Find("Image"), true)
		end, SFX_PANEL)
	end
end

slot0_0.SwitchPage = function(slot0, slot1)
	local slot2
	if (slot1 == slot0_0.PAGE_PLAY or slot1 == slot0_0.PAGE_TALENT) and not slot0.selectedCommander then
		return
	end

	if slot1 == slot0_0.PAGE_PLAY and slot0.selectedCommander.inBattle then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_battle"))

		return
	end

	if slot0.pageType then
		slot2 = slot0.pages[slot0.pageType]

		if slot2:GetLoaded() then
			slot2:Hide()
		end

		setActive(slot0.titles[slot0.pageType], false)
	end

	slot2 = slot0.pages[slot1]

	if slot1 == slot0_0.PAGE_DOCK then
		slot2:ExecuteAction("Show")
	else
		slot2:ExecuteAction("Show", slot0.selectedCommander)
	end

	setActive(slot0.titles[slot1], true)
	slot0:CheckFirstHelp(slot1)

	slot0.pageType = slot1

	slot0:emit(slot0_0.EVENT_SWITCH_PAGE, slot1)
end

slot0_0.CheckFirstHelp = function(slot0, slot1)
	if slot1 == slot0_0.PAGE_PLAY then
		checkFirstHelpShow("help_commander_play")
	elseif slot1 == slot0_0.PAGE_TALENT then
		checkFirstHelpShow("help_commander_ability")
	end
end

slot0_0.UpdateMainView = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	if not slot2 and slot0_1.selectedCommander and slot1.id == slot0_1.selectedCommander.id then
		return
	end

	slot3 = slot1:getPainting()

	if not slot0_1.paintingName or slot3 ~= slot0_1.paintingName then
		slot0_1.paintingName = slot3

		slot0_1:ReturnCommanderPainting()

		slot4 = slot0_1._loader

		slot4:GetPaintingPrefab({
			slot0_1.paintingTF,
			slot0_1.paintingName,
			"info",
			nil,
			"commanderpainting/"
		}, false, function ()
			local slot0
			slot0 = slot0_1.paintingTF:Find("fitter"):GetChild(0)

			if slot0 then
				slot0:GetComponent(typeof(Image)).raycastTarget = false
			end
		end)
	end

	slot4 = slot1:getConfig("bg")

	if slot0_1.bgName ~= slot4 then
		LoadSpriteAsync("bg/commander_bg_" .. slot4, "", function (slot0)
			if slot0_1.exited then
				return
			end

			slot0_1.bgImg.sprite = slot0
		end)

		slot0_1.bgName = slot4
	end

	slot0_1.detailPage:ExecuteAction("Update", slot1, slot0_1.contextData.mode == slot0_0.MODE_SELECT)

	slot5 = slot1:getTalentPoint()

	if slot5 > 0 then
		setText(slot0_1.toggles[slot0_0.PAGE_TALENT]:Find("tip/Text"), slot5)
	end

	setActive(slot0_1.toggles[slot0_0.PAGE_TALENT]:Find("tip"), slot5 > 0)

	slot0_1.selectedCommander = slot1
end

slot0_0.ReturnCommanderPainting = function(slot0)
	if slot0.selectedCommander then
		slot0._loader:RemoveInst(slot0.paintingTF)

		slot0.selectedCommander = nil
	end
end

slot0_0.Fold = function(slot0_1)
	if slot0_1.doAnimation then
		return
	end

	slot0_1.doAnimation = true

	slot0_1.commanderPaintingUtil:Fold()
	LeanTween.moveX(rtf(slot0_1.leftPanel), -300, 0.5)
	LeanTween.moveY(rtf(slot0_1.topPanel), 300, 0.5):setOnComplete(System.Action(function ()
		slot0_1.doAnimation = false
	end))
	onButton(slot0_1, slot0_1.bgTF, function ()
		slot0_1:UnFold()
	end, SFX_PANEL)
	slot0_1:emit(slot0_0.EVENT_FOLD, true)
end

slot0_0.UnFold = function(slot0_1)
	if slot0_1.doAnimation then
		return
	end

	slot0_1.doAnimation = true

	removeOnButton(slot0_1.bgTF)
	slot0_1.commanderPaintingUtil:UnFold()
	LeanTween.moveX(rtf(slot0_1.leftPanel), 0, 0.5)
	LeanTween.moveY(rtf(slot0_1.topPanel), 0, 0.5):setOnComplete(System.Action(function ()
		slot0_1.doAnimation = false
	end))
	slot0_1:emit(slot0_0.EVENT_FOLD, false)
end

slot0_0.onBackPressed = function(slot0)
	local slot1
	if slot0.pageType and (slot0.pageType == slot0_0.PAGE_PLAY or slot0.pageType == slot0_0.PAGE_TALENT) then
		triggerButton(slot0.toggles[slot0_0.PAGE_DOCK])

		return
	end

	if slot0.contextData.msgBox and slot0.contextData.msgBox:GetLoaded() and slot0.contextData.msgBox:isShowing() then
		slot0.contextData.msgBox:Hide()

		return
	end

	if slot0.contextData.treePanel and slot0.contextData.treePanel:GetLoaded() and slot0.contextData.treePanel:isShowing() then
		slot0.contextData.treePanel:Hide()

		return
	end

	if slot0.pageType and slot0.pages[slot0.pageType] then
		slot1 = slot0.pages[slot0.pageType]

		if slot1.CanBack and not slot1:CanBack() then
			return
		end
	end

	if slot0.detailPage and slot0.detailPage:GetLoaded() and slot0.detailPage.CanBack and not slot0.detailPage:CanBack() then
		return false
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.getResource = function(slot0)
	local slot1, slot7
	slot1 = slot0_0.super.getResource(slot0)

	for slot5 = 1, 4 do
		table.insert(slot1, "char/NekoBox" .. slot5)
		table.insert(slot1, "char/SRNekoBox" .. slot5)
		table.insert(slot1, "char/SSRNekoBox" .. slot5)
	end

	for slot5, slot6 in pairs(pg.commander_home_style.all) do
		slot7 = pg.commander_home_style[slot6]

		if slot7.name and slot7.name ~= "" and not table.contains(slot1, "catterystyle/" .. slot7.name) then
			table.insert(slot1, "catterystyle/" .. slot7.name)
			table.insert(slot1, "catterystyle/" .. slot7.name .. "_d")
		end
	end

	for slot5, slot6 in pairs(pg.commander_skill_template.all) do
		slot7 = pg.commander_skill_template[slot6]

		if slot7.icon and slot7.icon ~= "" and not table.contains(slot1, "commanderskillicon/" .. slot7.icon) then
			table.insert(slot1, "commanderskillicon/" .. slot7.icon)
		end
	end

	for slot5, slot6 in pairs(pg.commander_ability_template.all) do
		slot7 = pg.commander_ability_template[slot6]

		if slot7.icon and slot7.icon ~= "" and not table.contains(slot1, "commandertalenticon/" .. slot7.icon) then
			table.insert(slot1, "commandertalenticon/" .. slot7.icon)
		end
	end

	for slot5, slot6 in pairs(pg.commander_data_template.all) do
		slot7 = pg.commander_data_template[slot6]

		if slot7.painting and slot7.painting ~= "" and not table.contains(slot1, "commandericon/" .. slot7.painting) then
			table.insert(slot1, "commandericon/" .. slot7.painting)
		end

		if slot7.painting and slot7.painting ~= "" and not table.contains(slot1, "commanderpainting/" .. slot7.painting) then
			table.insert(slot1, "commanderpainting/" .. slot7.painting)
		end
	end

	table.insert(slot1, "props/20010")
	table.insert(slot1, "props/20011")
	table.insert(slot1, "props/20012")
	table.insert(slot1, "props/20013")
	table.insert(slot1, "bg/commander_bg_1")
	table.insert(slot1, "bg/commander_bg_2")
	table.insert(slot1, "commanderrarity/n")
	table.insert(slot1, "commanderrarity/r")
	table.insert(slot1, "commanderrarity/sr")
	table.insert(slot1, "commanderrarity/ssr")
	table.insert(slot1, "char/ai_manjuuu")
	table.insert(slot1, "painting/mingshi")
	table.insert(slot1, "ui/CommanderCatPlayui")
	table.insert(slot1, "ui/CommanderCatTalentui")
	table.insert(slot1, "ui/CommanderCatDockui")
	table.insert(slot1, "ui/CommanderDetailUI")
	table.insert(slot1, "ui/CommanderMsgBoxUI")
	table.insert(slot1, "ui/CommanderTreeUI")
	table.insert(slot1, "ui/CommanderReserveUI")
	table.insert(slot1, "ui/CommanderBoxesUI")
	table.insert(slot1, "ui/CommanderIndexUI")
	table.insert(slot1, "ui/CommandeRenameUI")
	table.insert(slot1, "ui/CommanderQuicklyFinishBoxUI")
	table.insert(slot1, "ui/CommanderBuildPoolUI")
	table.insert(slot1, "ui/GetCommanderResultUI")
	table.insert(slot1, "attricon")
	table.insert(slot1, "ui/CommanderBuildResultUI_atlas")

	return slot1
end

slot0_0.willExit = function(slot0)
	slot0:ReturnCommanderPainting()

	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()
	end

	slot0.pages = {}

	if slot0.detailPage then
		slot0.detailPage:Destroy()

		slot0.detailPage = nil
	end

	if slot0.contextData.msgBox then
		slot0.contextData.msgBox:Destroy()

		slot0.contextData.msgBox = nil
	end

	if slot0.contextData.treePanel then
		slot0.contextData.treePanel:Destroy()

		slot0.contextData.treePanel = nil
	end
end

return slot0_0

local slot0_0
slot0_0 = class("NewCommanderScene", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "GetCommanderUI"
end

slot0_0.init = function(slot0)
	slot0.bgTF = slot0._tf:Find("main/bg")
	slot0.clickTF = slot0._tf:Find("click")
	slot0.paintTF = slot0._tf:Find("main/paint")
	slot0.paintTFCG = slot0.paintTF:GetComponent(typeof(CanvasGroup))
	slot0.infoTF = slot0._tf:Find("main/info")
	slot0.leftPanel = slot0._tf:Find("left_panel")
	slot0.lockBtn = slot0._tf:Find("left_panel/btns/lock")
	slot0.unlockBtn = slot0._tf:Find("left_panel/btns/unlock")
	slot0.shareBtn = slot0._tf:Find("left_panel/btns/share")
	slot0.nameTF = slot0.infoTF:Find("content/name/value"):GetComponent(typeof(Text))
	slot0.nationTF = slot0.infoTF:Find("content/nation/value"):GetComponent(typeof(Text))
	slot0.rarityTF = slot0.infoTF:Find("content/rarity/value"):GetComponent(typeof(Image))
	slot0.skillTF = slot0.infoTF:Find("content/skill/value"):GetComponent(typeof(Text))
	slot0.abilitysTF = slot0.infoTF:Find("content/abilitys/attrs")
	slot0.talentsTF = slot0.infoTF:Find("content/talents")
	slot0.talentsList = UIItemList.New(slot0.talentsTF, slot0.talentsTF:Find("talent"))
	slot0.dateTF = slot0.infoTF:Find("content/copyright/Text")
	slot0.treePanel = CommanderTreePage.New(slot0._tf, slot0.event)
	slot0.msgbox = CommanderMsgBoxPage.New(slot0._tf, slot0.event)
	slot0.antor = slot0._tf:GetComponent(typeof(Animator))
	slot0.skipBtn = slot0._tf:Find("skip")
	slot0.getEffect = slot0._tf:Find("main/effect")
	slot0.skipAnim = true

	if pg.NewGuideMgr.GetInstance():IsBusy() then
		slot0.skipAnim = false
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setText(slot0._tf:Find("main/info/content/abilitys/attrs/command/name/Text"), i18n("commander_command_ability"))
	setText(slot0._tf:Find("main/info/content/abilitys/attrs/tactic/name/Text"), i18n("commander_tactical_ability"))
	setText(slot0._tf:Find("main/info/content/abilitys/attrs/support/name/Text"), i18n("commander_logistics_ability"))
	setText(slot0._tf:Find("main/info/content/copyright/title"), i18n("commander_get_commander_coptyright"))
end

slot0_0.openTreePanel = function(slot0_1, slot1_1)
	local slot2
	slot2 = function()
		slot0_1.treePanel:ActionInvoke("Show", slot1_1)
	end

	if slot0_1.treePanel:GetLoaded() then
		slot2()
	else
		slot0_1.treePanel:Load()
		slot0_1.treePanel:CallbackInvoke(slot2)
	end
end

slot0_0.closeTreePanel = function(slot0)
	slot0.treePanel:ActionInvoke("closeTreePanel")
end

slot0_0.onUIAnimEnd = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.antor

	slot2_1:SetBool("play", true)

	slot0_1.isAnim = true

	setActive(slot0_1.clickTF, slot0_1.skipAnim)

	slot2_1 = slot0_1._tf
	slot2_1 = slot2_1:GetComponent(typeof(DftAniEvent))

	slot2_1:SetTriggerEvent(function (slot0)
		if slot0_1.contextData.commander:isSSR() then
			slot0_1:playerEffect()
		end

		slot2_1:SetTriggerEvent(nil)
	end)
	slot2_1:SetEndEvent(function ()
		slot0_1.isAnim = false

		setActive(slot0_1.clickTF, true)
		slot2_1:SetEndEvent(nil)
		slot1_1()
	end)
end

slot0_0.playerEffect = function(slot0_1)
	local slot1
	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("AL_zhihuimiao_zhipian", true, function (slot0)
		slot0_1.effect = slot0

		SetParent(slot0, slot0_1._tf)
		setActive(slot0, true)
	end)
end

slot0_0.openMsgBox = function(slot0_1, slot1_1)
	local slot2
	slot0_1.isShowMsgBox = true

	slot2 = function()
		slot0_1.msgbox:ActionInvoke("Show", slot1_1)
	end

	if slot0_1.msgbox:GetLoaded() then
		slot2()
	else
		slot0_1.msgbox:Load()
		slot0_1.msgbox:CallbackInvoke(slot2)
	end
end

slot0_0.closeMsgBox = function(slot0)
	slot0.isShowMsgBox = nil

	slot0.msgbox:ActionInvoke("Hide")
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:updateInfo()
	onButton(slot0_1, slot0_1.shareBtn, function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeCommander, pg.ShareMgr.PANEL_TYPE_PINK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skipBtn, function (slot0)
		if slot0_1.isAnim then
			return
		end

		getProxy(CommanderProxy).hasSkipFlag = true

		slot0_1:DoExit()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.lockBtn, function ()
		slot0_1:emit(NewCommanderMediator.ON_LOCK, slot0_1.contextData.commander.id, 1 - getProxy(CommanderProxy):getCommanderById(slot0_1.contextData.commander.id):getLock())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.unlockBtn, function ()
		slot0_1:emit(NewCommanderMediator.ON_LOCK, slot0_1.contextData.commander.id, 1 - getProxy(CommanderProxy):getCommanderById(slot0_1.contextData.commander.id):getLock())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clickTF, function ()
		if slot0_1.isAnim then
			slot0_1.antor:SetBool("play", false)

			if slot0_1.contextData.commander:isSSR() and not slot0_1.effect then
				slot0_1:playerEffect()
			end

			slot0_1.isAnim = nil
		else
			slot0_1:DoExit()
		end
	end, SFX_CANCEL)
end

slot0_0.DoExit = function(slot0_1)
	if slot0_1.contextData.commander:ShouldTipLock() then
		slot0_1:openMsgBox({
			content = i18n("commander_lock_tip"),
			onYes = function ()
				slot0_1:emit(NewCommanderMediator.ON_LOCK, slot0_1.contextData.commander.id, 1)
				slot0_1:emit(slot0_0.ON_CLOSE)
			end,
			onNo = function ()
				slot0_1:emit(slot0_0.ON_CLOSE)
			end
		})
	else
		slot0_1:emit(slot0_0.ON_CLOSE)
	end
end

slot0_0.updateLockState = function(slot0)
	local slot2
	slot2 = getProxy(CommanderProxy):getCommanderById(slot0.contextData.commander.id):getLock()

	setActive(slot0.lockBtn, slot2 ~= 0)
	setActive(slot0.unlockBtn, slot2 == 0)
end

slot0_0.updateInfo = function(slot0, slot1)
	slot2 = slot0.contextData.commander

	slot0:updateLockState(slot2:getLock())

	slot0.nameTF.text = slot2:getName()
	slot0.nationTF.text = Nation.Nation2Name(slot2:getConfig("nationality"))
	slot0.skillTF.text = slot2:getSkills()[1]:getConfig("name")

	LoadImageSpriteAsync("CommanderRarity/" .. Commander.rarity2Print(slot2:getRarity()), slot0.rarityTF, true)
	setCommanderPaintingPrefab(slot0.paintTF, slot2:getPainting(), "get")

	slot0.painting = slot2

	slot0:updateAbilitys()
	slot0:updateTalents()
	setText(slot0.dateTF, pg.TimeMgr.GetInstance():CurrentSTimeDesc("%y%m%d"))

	if slot1 then
		slot1()
	end
end

slot0_0.updateAbilitys = function(slot0)
	local slot1, slot2_1
	slot1 = slot0.contextData.commander
	slot2_1 = slot1:getAbilitys()

	eachChild(slot0.abilitysTF, function (slot0)
		local slot2
		slot2 = slot2_1[go(slot0).name]

		setText(slot0:Find("slider/point"), slot2.value)

		slot0:Find("slider"):GetComponent(typeof(Slider)).value = slot2.value / CommanderConst.MAX_ABILITY
	end)
end

slot0_0.updateTalents = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.contextData.commander:getTalents()

	slot0_1.talentsList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			setActive(slot2:Find("empty"), not slot3_2)
			setActive(slot2:Find("icon"), slot3_2)

			if slot3_2 then
				GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot3_2:getConfig("icon"), "", slot2:Find("icon"))
			end

			onButton(slot0_1, slot2, function ()
				slot0_1:openTreePanel(slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.talentsList:align(3)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isShowMsgBox then
		slot0:closeMsgBox()

		return
	end
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)
	slot0.treePanel:Destroy()
	slot0.msgbox:Destroy()
	retCommanderPaintingPrefab(slot0.paintTF, slot0.painting:getPainting())

	if slot0.effect then
		PoolMgr.GetInstance():ReturnUI("AL_zhihuimiao_zhipian", slot0.effect)
	end

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0

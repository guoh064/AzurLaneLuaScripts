local slot0_0
slot0_0 = class("NewGuildScene", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewGuildUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"commonbg/camp_bg",
		"clutter/blhx_icon",
		"clutter/cszz_icon"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.init = function(slot0)
	slot0.createPanel = slot0._tf:Find("create_panel")
	slot0.factionPanel = slot0._tf:Find("faction_panel")
	slot0.createBtn = slot0._tf:Find("create_panel/frame/create_btn")
	slot0.joinBtn = slot0._tf:Find("create_panel/frame/join_btn")
	slot0.topPanel = slot0._tf:Find("blur_panel/adapt/top")
	slot0.publicGuildBtn = slot0._tf:Find("create_panel/frame/public_btn")
	slot0.backBtn = slot0.topPanel:Find("back")

	setActive(slot0.factionPanel, false)

	slot0.mask = slot0._tf:Find("mask")

	SetActive(slot0.mask, false)

	slot0.mainRedPage = NewGuildMainRedPage.New(slot0._tf, slot0.event)
	slot0.mainBluePage = NewGuildMainBluePage.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:startCreate()
	onButton(slot0_1, slot0_1.createBtn, function ()
		slot0_1:createGuild()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.joinBtn, function ()
		slot0_1:emit(NewGuildMediator.OPEN_GUILD_LIST)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.createPanel, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.publicGuildBtn, function ()
		slot0_1:emit(NewGuildMediator.OPEN_PUBLIC_GUILD)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if go(slot0_1.createPanel).activeSelf then
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SFX_CANCEL)
end

slot0_0.startCreate = function(slot0)
	setActive(slot0.createPanel, true)
end

slot0_0.createGuild = function(slot0_1)
	setActive(slot0_1.createPanel, false)
	setActive(slot0_1.factionPanel, false)

	slot0_1.createProcess = coroutine.wrap(function ()
		local slot0
		setActive(slot0_1.createPanel, false)

		slot0 = Guild.New({})

		slot0_1:selectFaction(slot0, slot0_1.createProcess)
		coroutine.yield()
		slot0_1:setDescInfo(slot0)
	end)

	slot0_1.createProcess()
end

slot0_0.selectFaction = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot8, slot3_1, slot6_1, slot7_1
	slot3_1 = function(slot0, slot1_2)
		local slot2_2, slot3_2
		slot0_1.isPlaying = true
		slot2_2 = slot0:Find("bg")

		setActive(slot2_2, true)

		slot3_2 = slot2_2:GetComponent("CanvasGroup")

		LeanTween.value(go(slot2_2), 1, 3, 0.5):setOnUpdate(System.Action_float(function (slot0)
			slot2_2.localScale = Vector3(slot0, slot0, 1)
			slot3_2.alpha = 1 - slot0 / 3
		end)):setOnComplete(System.Action(function ()
			setActive(slot2_2, false)

			slot2_2.localScale = Vector3(1, 1, 1)
			slot0_1.isPlaying = false

			slot1_2()
		end))
	end

	setActive(slot0_1.factionPanel, true)

	slot5 = slot0_1.factionPanel:Find("panel")
	slot6_1 = slot5:Find("blhx")
	slot7_1 = slot5:Find("cszz")
	slot8 = slot5:Find("bg")

	if not slot0_1.isInitFaction then
		setImageSprite(slot8, GetSpriteFromAtlas("commonbg/camp_bg", ""))
		setImageSprite(slot6_1:Find("bg"), GetSpriteFromAtlas("clutter/blhx_icon", ""))
		setImageSprite(slot7_1:Find("bg"), GetSpriteFromAtlas("clutter/cszz_icon", ""))
		setActive(slot6_1:Find("bg"), false)
		setActive(slot7_1:Find("bg"), false)

		slot0_1.isInitFaction = true
	end

	onButton(slot0_1, slot6_1, function ()
		if slot0_1.isPlaying then
			return
		end

		slot1_1:setFaction(GuildConst.FACTION_TYPE_BLHX)

		if slot2_1 then
			slot2_1()
		else
			return
		end

		slot3_1(slot6_1, function ()
			slot2_1 = nil
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot7_1, function ()
		if slot0_1.isPlaying then
			return
		end

		slot1_1:setFaction(GuildConst.FACTION_TYPE_CSZZ)

		if slot2_1 then
			slot2_1()
		else
			return
		end

		slot3_1(slot7_1, function ()
			slot2_1 = nil
		end)
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.isPlaying then
			return
		end

		slot0_1.createProcess = nil

		setActive(slot0_1.createPanel, true)
		setActive(slot0_1.factionPanel, false)
		onButton(slot0_1, slot0_1.backBtn, function ()
			slot0_1:emit(slot0_0.ON_BACK)
		end, SFX_CANCEL)
	end, SFX_CANCEL)
	setActive(slot0_1.topPanel, true)
end

slot0_0.setDescInfo = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getFaction()

	if slot2 == GuildConst.FACTION_TYPE_BLHX then
		slot0_1.mainPage = slot0_1.mainBluePage
	elseif slot2 == GuildConst.FACTION_TYPE_CSZZ then
		slot0_1.mainPage = slot0_1.mainRedPage
	end

	slot3 = function()
		if not slot0_1.mainPage:GetLoaded() or slot0_1.mainPage:IsPlaying() then
			return
		end

		slot0_1.createProcess = nil

		slot0_1:createGuild()
		slot0_1.mainPage:Hide()
	end

	slot4 = slot0_1.mainPage

	slot4:ExecuteAction("Show", slot1, slot0_1.playerVO, function ()
		setActive(slot0_1.factionPanel, false)
	end, slot3)
	onButton(slot0_1, slot0_1.backBtn, slot3, SFX_CANCEL)
end

slot0_0.ClosePage = function(slot0)
	if slot0.page and slot0.page:GetLoaded() and slot0.page:isShowing() then
		slot0.page:Hide()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.createProcess ~= nil then
		triggerButton(slot0.backBtn)
	else
		triggerButton(slot0.createPanel)
	end
end

slot0_0.willExit = function(slot0)
	slot0.mainRedPage:Destroy()
	slot0.mainBluePage:Destroy()
end

return slot0_0

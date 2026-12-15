slot0 = class("MetaPTGetPreviewLayer", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "MetaPTGetPreviewUI"
end

slot0.init = function(slot0)
	slot0:initUITextTips()
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.initUITextTips = function(slot0)
	setText(slot0._tf:Find("Panel/BG/TitleText"), i18n("meta_pt_get_way"))
end

slot0.initData = function(slot0)
end

slot0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.panelTF = slot0._tf:Find("Panel")
	slot0.bossBtn = slot0.panelTF:Find("BossTip")
	slot0.taskBtn = slot0.panelTF:Find("TaskTip")
	slot0.resetBtn = slot0.panelTF:Find("ResetTip")
end

slot0.addListener = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.panelTF, function ()
		slot0_1:closeView()
	end, SFX_PANEL)

	slot1 = function()
		local slot0, slot2
		slot0 = getProxy(ContextProxy):getContextByMediator(MetaCharacterMediator)
		slot0.data.lastPageIndex = pg.m02:retrieveMediator("MetaCharacterMediator").viewComponent.curPageIndex

		slot0_1:closeView()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.WORLDBOSS)

		slot2 = getProxy(ContextProxy):getContextByMediator(MetaCharacterSynMediator)

		if slot2 then
			slot0:removeChild(slot2)
		end
	end

	onButton(slot0_1, slot0_1.bossBtn, slot1, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, slot1, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, slot1, SFX_PANEL)
end

return slot0

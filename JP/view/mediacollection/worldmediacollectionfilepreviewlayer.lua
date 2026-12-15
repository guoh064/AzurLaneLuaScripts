local slot0_0
slot0_0 = class("WorldMediaCollectionFilePreviewLayer", import("view.base.BaseUI"))

slot0_0.__index = function(slot0, slot1)
	local slot2
	slot2 = rawget(slot0_0, slot1) or slot0_0.super[slot1]

	return slot2 or WorldMediaCollectionFileDetailLayer[slot1]
end

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionFilePreviewUI"
end

slot0_0.init = function(slot0)
	slot0.canvasGroup = slot0._tf:GetComponent(typeof(CanvasGroup))

	slot0:InitDocument()

	slot0.tipTF = slot0._tf:Find("Tip")

	setText(slot0.tipTF, i18n("world_file_tip"))

	slot0.animBar = slot0._tf:Find("Bar")

	setActive(slot0.animBar, false)
	setActive(slot0.document, false)
	setActive(slot0.tipTF, false)

	slot0.loader = AutoLoader.New()

	setText(slot0.animBar:Find("Text"), i18n("world_collection_back"))
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot7, slot8, slot1_1, slot3_1, slot4_1, slot5_1, slot6_1
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot1_1 = WorldCollectionProxy.GetCollectionTemplate(slot0_1.contextData.collectionId)

	slot0_1:SetDocument(slot1_1)
	setActive(slot0_1.animBar, true)

	slot2 = slot0_1.animBar:Find("Anim/Frame/Mask"):GetComponent(typeof(LayoutElement))
	slot3_1 = slot0_1.animBar:Find("Anim/Frame/Mask/Name")
	slot4_1 = slot3_1:GetComponent(typeof(Text))

	RemoveComponent(slot3_1, typeof(ScrollText))

	slot5_1 = slot2.preferredWidth
	slot3_1.pivot = Vector2(0, 0.5)
	slot3_1.anchorMin = Vector2(0, 0.5)
	slot3_1.anchorMax = Vector2(0, 0.5)
	slot3_1.anchoredPosition = Vector2.zero
	slot4_1.text = tostring(slot1_1.name or "")
	slot2.preferredWidth = math.min(slot4_1.preferredWidth, slot5_1)

	slot6_1 = function()
		onButton(slot0_1, slot0_1._tf, function ()
			slot0_1:closeView()
		end)
	end

	slot7 = function()
		if slot5_1 < slot4_1.preferredWidth then
			slot3_1.pivot = Vector2(0.5, 0.5)
			slot3_1.anchorMin = Vector2(0.5, 0.5)
			slot3_1.anchorMax = Vector2(0.5, 0.5)

			setScrollText(slot3_1, slot1_1.name or "")
		end
	end

	slot8 = slot0_1.animBar:GetComponent(typeof(DftAniEvent))

	removeOnButton(slot0_1._tf)

	if slot8 then
		slot8:SetTriggerEvent(slot7)
		slot8:SetEndEvent(slot6_1)
	else
		slot7()
		slot6_1()
	end

	onButton(slot0_1, slot0_1.animBar:Find("Button"), function ()
		setActive(slot0_1.animBar, false)
		setActive(slot0_1.document, true)
		setActive(slot0_1.tipTF, true)
		slot6_1()
	end, SFX_PANEL)
	setImageSprite(slot0_1.animBar:Find("Anim/Icon"), LoadSprite("ui/WorldMediaCollectionFilePreviewUI_atlas", WorldCollectionProxy.GetCollectionFileGroupTemplate(WorldCollectionProxy.GetCollectionGroup(slot1_1.id)).type))
end

slot0_0.willExit = function(slot0)
	local slot1
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0.loader:Clear()

	slot1 = slot0.contextData.callback

	if slot1 then
		slot1()
	end

	slot0_0.super.willExit(slot0)
end

return slot0_0

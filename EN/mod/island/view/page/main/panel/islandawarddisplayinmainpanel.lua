local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("IslandAwardDisplayInMainPanel", import("view.base.BaseSubView"))
slot1_0 = 3
slot2_0 = 5

slot0_0.getUIName = function(slot0)
	return "IslandAwardDisplayInMainPanel"
end

slot3_0 = "UICamera/Canvas/UIMain/UIIsland/layer1/ui/IslandUI(Clone)/track_container/Island3dTaskTrackPanel(Clone)"

slot0_0.OnLoaded = function(slot0)
	slot0.tileTF = slot0._tf:Find("title")
	slot0.nameTf = slot0._tf:Find("title/name")

	setText(slot0.nameTf, i18n("word_get"))

	slot0.container = slot0._tf:Find("content")
	slot0.item = slot0._tf:Find("tpl")
	slot0.poolContainer = slot0._tf:Find("pool")
end

slot0_0.OnInit = function(slot0)
	slot0.showItemQueue = {}
	slot0.poolList = {}
	slot0.timers = {}
	slot0.showCount = 0

	setActive(slot0.item, false)
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0_0.super.Show(slot0)

	slot0.trackPanelTF = tf(GameObject.Find(slot3_0))
	slot2 = 0

	if slot0.contextData and slot0.contextData.needAdapt and not IsNil(slot0.trackPanelTF) then
		slot2 = slot0.trackPanelTF.rect.height

		setAnchoredPosition(slot0.tileTF, {
			y = -256 - slot2
		})
		setAnchoredPosition(slot0.container, {
			y = -306 - slot2
		})
	else
		setAnchoredPosition(slot0.tileTF, {
			y = -410
		})
		setAnchoredPosition(slot0.container, {
			y = -450
		})
	end

	slot0.isShow = true
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	slot0.isShow = false
end

slot0_0.OnHide = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		if slot5 then
			slot5:Stop()
		end
	end
end

slot0_0.ShowAwards = function(slot0, slot1)
	local slot9
	setActive(slot0.nameTf, not slot1.shipExp)

	if not slot1.shipExp then
		for slot6, slot7 in ipairs(slot1.awards) do
			slot8 = slot0:CreateItem()

			setActive(findTF(slot8, "name"), true)
			setActive(findTF(slot8, "exp"), false)

			slot9 = slot7:getIcon()

			setText(findTF(slot8, "name"), string.format(slot7:getName()))
			GetImageSpriteFromAtlasAsync(slot9, "", findTF(slot8, "icon"))
			setText(findTF(slot8, "name/count"), slot7:getCount())
		end
	else
		slot2 = slot0:CreateItem()

		setActive(findTF(slot2, "name"), false)
		setActive(findTF(slot2, "exp"), true)
		GetImageSpriteFromAtlasAsync(slot1.icon, "", findTF(slot2, "icon"))
		setText(findTF(slot2, "exp/count"), slot1.num)
	end
end

slot0_0.CreateItem = function(slot0_1)
	local slot1_1
	slot0_1.showCount = slot0_1.showCount + 1

	if slot0_1.showCount > 0 and not slot0_1.isShow then
		slot0_1:Show()
	end

	slot1_1 = nil

	if slot2_0 < slot0_1.showCount then
		slot1_1 = slot0_1.showItemQueue[1]

		table.remove(slot0_1.showItemQueue, 1)

		slot0_1.showCount = slot0_1.showCount - 1
	elseif #slot0_1.poolList > 0 then
		slot1_1 = slot0_1.poolList[1]

		table.remove(slot0_1.poolList, 1)
		slot1_1:SetParent(slot0_1.container, false)

		GetOrAddComponent(slot1_1, typeof(CanvasGroup)).alpha = 1
	else
		slot1_1 = cloneTplTo(slot0_1.item, slot0_1.container)
	end

	slot1_1.transform:SetSiblingIndex(slot0_1.showCount - 1)
	table.insert(slot0_1.showItemQueue, slot1_1)

	if slot0_1.timers[slot1_1] then
		slot0_1.timers[slot1_1]:Stop()
	end

	slot0_1.timers[slot1_1] = Timer.New(function ()
		slot0_1:DeleteItem(slot1_1)
	end, slot1_0, 1)

	slot0_1.timers[slot1_1]:Start()

	return slot1_1
end

slot0_0.DeleteItem = function(slot0, slot1)
	slot0.showCount = slot0.showCount - 1

	if slot0.showCount <= 0 and slot0.isShow then
		slot0:Hide()
	end

	GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 0

	table.insert(slot0.poolList, slot1)
	slot1:SetParent(slot0.poolContainer, false)
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		if slot5 then
			slot5:Stop()
		end
	end
end

return slot0_0

local slot0_0
slot0_0 = class("GetCommanderResultPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GetCommanderResultUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.treePanel = CommanderTreePage.New(slot0._tf, slot0.event)
	slot0.uiList = UIItemList.New(slot0._tf:Find("frame/list"), slot0._tf:Find("frame/list/tpl"))
	slot0.uiList1 = UIItemList.New(slot0._tf:Find("frame/list1"), slot0._tf:Find("frame/list/tpl"))

	setText(slot0._tf:Find("frame/Text"), i18n("word_click_to_close"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.paintings = {}

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:UpdateCommanders(slot1)
end

slot0_0.UpdateCommanders = function(slot0_1, slot1_1)
	local slot2
	slot0_1.uiList:align(0)
	slot0_1.uiList1:align(0)

	slot2 = #slot1_1 <= 5 and slot0_1.uiList1
	slot2 = slot2 or slot0_1.uiList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCommander(slot1_1[slot1 + 1], slot2)
		end
	end)
	slot2:align(#slot1_1 <= 5 and #slot1_1 or 10)
end

slot0_0.UpdateCommander = function(slot0, slot1, slot2)
	if slot1 then
		slot6 = slot1:getPainting()
		slot7 = slot2:Find("info/mask/paint")
		slot2:Find("info/frame"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/CommanderBuildResultUI_atlas", ({
			"",
			"",
			"R",
			"SR",
			"SSR"
		})[slot1:getRarity()])

		setCommanderPaintingPrefab(slot7, slot6, "result2")
		slot0:UpdateTalent(slot1, slot2)

		slot0.paintings[slot6] = slot7

		setText(slot2:Find("info/Text"), slot1:getName())
	end

	setActive(slot2:Find("empty"), slot1 == nil)
	setActive(slot2:Find("info"), slot1)
end

slot0_0.UpdateTalent = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot1:getTalents()
	slot4 = UIItemList.New(slot2:Find("info/talent"), slot2:Find("info/talent/tpl"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot3_2:getConfig("icon"), "", slot2)
			onButton(slot0_1, slot2, function ()
				slot0_1.treePanel:ExecuteAction("Show", slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot4:align(#slot3_1)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.treePanel then
		slot0.treePanel:Destroy()

		slot0.treePanel = nil
	end

	for slot4, slot5 in ipairs(slot0.paintings) do
		retCommanderPaintingPrefab(slot5, slot4)
	end

	slot0.paintings = {}
end

return slot0_0

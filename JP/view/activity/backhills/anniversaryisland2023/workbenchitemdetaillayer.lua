local slot0, slot1_0
slot0 = class("WorkBenchItemDetailLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "WorkBenchItemDetailLayer"
end

slot0.init = function(slot0)
	slot0.loader = AutoLoader.New()
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Window/Close"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	slot0_1:UpdateItemDetail()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.UpdateItemDetail = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.material

	slot0_1:UpdateItem(slot0_1._tf:Find("Window/IconBG"), slot1_1)
	setText(slot0_1._tf:Find("Window/Name"), slot1_1:GetName())
	setText(slot0_1._tf:Find("Window/Description/Text"), slot1_1:GetDesc())
	setText(slot0_1._tf:Find("Window/Source"), slot1_1:GetSource()[1] or "")
	onButton(slot0_1, slot0_1._tf:Find("Window/Go"), function ()
		slot0_1:emit(GAME.WORKBENCH_ITEM_GO, slot1_1:GetConfigID())
	end, SFX_PANEL)
	setActive(slot0_1._tf:Find("Window/Go"), table.getCount(slot1_1:GetSource()) > 1)
end

slot1_0 = "ui/AtelierCommonUI_atlas"

slot0.UpdateItem = function(slot0, slot1, slot2)
	slot0.loader:GetSpriteQuiet(slot1_0, "icon_frame_" .. slot2:GetRarity(), slot1)
	slot0.loader:GetSpriteQuiet(slot2:GetIconPath(), "", slot1:Find("Icon"))

	if not IsNil(slot1:Find("Text")) then
		setText(slot1:Find("Text"), slot2.count)
	end
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0.loader:Clear()
end

return slot0

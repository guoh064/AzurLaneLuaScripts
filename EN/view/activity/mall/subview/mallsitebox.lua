local slot0_0
slot0_0 = class("MallSiteBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MallSiteBox"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0_0.super.Show(slot0)

	slot2 = pg.activity_mall_story[slot1]

	setText(slot0.uiNameText, slot2.name)
	setText(slot0.uiDescText, slot2.desc)
	setImageSprite(slot0.uiIconImage, LoadSprite("ui/mallstorylineui_atlas", slot2.icon .. "_l"), true)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0

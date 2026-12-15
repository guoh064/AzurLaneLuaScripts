local slot0_0
slot0_0 = class("NewShopMainSkinToggleItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onToggle(slot0_1, slot0_1.uiToggle, function (slot0)
		if slot0 then
			slot0_1:emit(NewShopMainScene.ON_CLICK_SKIN_SHOP, slot0_1.skinShopID)
		end
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0, slot1)
	slot0.skinShopID = slot1
	slot2 = pg.shop_skin_subsheet[slot1]

	setText(slot0.uiNameText, slot2.site_tag_text)
	setText(slot0.uiNameText2, slot2.site_tag_text)
end

slot0_0.TriggerToggle = function(slot0)
	triggerToggle(slot0.uiToggle, true)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
	Object.Destroy(slot0._go)

	slot0._tf = nil
	slot0._go = nil
end

return slot0_0

local slot0_0
slot0_0 = class("Dorm3dCollectAwardLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dCollectAwardUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, "dorm3dcollection/" .. pg.dorm3d_collection_template[slot0.contextData.itemId].icon)

	return slot1
end

slot0_0.preload = function(slot0_1, slot1_1)
	GetSpriteFromAtlasAsync("dorm3dcollection/" .. pg.dorm3d_collection_template[slot0_1.contextData.itemId].icon, "", function (slot0)
		slot0_1.iconSprite = slot0

		slot1_1()
	end)
end

slot0_0.init = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		if slot0_1.isBlock then
			return
		end

		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.isBlock = true

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isBlock then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3
	slot1 = pg.dorm3d_collection_template[slot0_1.contextData.itemId]

	setText(slot0_1._tf:Find("panel/name/Text"), slot1.name)
	setText(slot0_1._tf:Find("panel/desc/content/desc"), slot1.desc)

	if slot1.award > 0 then
		setText(slot0_1._tf:Find("panel/favor/Text"), i18n("dorm3d_collect_favor_plus") .. pg.dorm3d_favor_trigger[slot1.award].num)
		setActive(slot0_1._tf:Find("panel/favor"), slot0_1.contextData.isNew)
	else
		setActive(slot0_1._tf:Find("panel/favor"), false)
	end

	slot3 = slot0_1._tf

	setImageSprite(slot3:Find("panel/icon"), GetSpriteFromAtlas("dorm3dcollection/" .. slot1.icon, ""), true)
	LeanTween.delayedCall(1.5, System.Action(function ()
		slot0_1.isBlock = false
	end))
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0

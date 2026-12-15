local slot0_0
slot0_0 = class("TownUnlockLayer", import("view.base.BaseUI"))
slot0_0.TYPE = {
	LEVEL = 2,
	NEW = 1
}

slot0_0.getUIName = function(slot0)
	return "TownUnlockUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.uiList = UIItemList.New(slot2:Find("frame/content"), slot3:Find("frame/content/tpl"))
	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.unlockInfos[slot1 + 1].type

			setImageSprite(slot2:Find("icon"), GetSpriteFromAtlas("ui/townui_atlas", pg.activity_town_work_level[slot0_1.unlockInfos[slot1 + 1].id].pic), true)
			setActive(slot2:Find("new"), slot3 == slot0_0.TYPE.NEW)
			setText(slot2:Find("tip/Text"), slot3 == slot0_0.TYPE.NEW and i18n("town_unlcok_new") or i18n("town_unlcok_level"))
		end
	end)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)

	slot0_1.unlockInfos = {}

	underscore.each(slot0_1.contextData.newIds, function (slot0)
		table.insert(slot0_1.unlockInfos, {
			type = slot0_0.TYPE.NEW,
			id = slot0
		})
	end)
	underscore.each(slot0_1.contextData.limitIds, function (slot0)
		table.insert(slot0_1.unlockInfos, {
			type = slot0_0.TYPE.LEVEL,
			id = slot0
		})
	end)
	slot0_1.uiList:align(#slot0_1.unlockInfos)
end

slot0_0.willExit = function(slot0)
	if slot0.contextData.removeFunc then
		slot0.contextData.removeFunc()

		slot0.contextData.removeFunc = nil
	end
end

return slot0_0

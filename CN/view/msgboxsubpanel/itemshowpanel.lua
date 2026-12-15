slot0 = class("ItemShowPanel", import(".MsgboxSubPanel"))

slot0.getUIName = function(slot0)
	return "ItemChangeNoticeBox"
end

slot0.UpdateView = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot0:PreRefresh(slot1)

	rtf(slot0.viewParent._window).sizeDelta = Vector2.New(1000, 638)
	slot3 = slot0._tf:Find("icon_origin")
	slot4 = slot0._tf:Find("icon_now")
	slot5 = slot0._tf:Find("name_origin")
	slot6 = slot0._tf:Find("name_now")
	slot7 = slot0._tf:Find("before/Text")
	slot8 = slot0._tf:Find("after/Text")
	slot9 = slot1.configData

	setText(slot0._tf:Find("title"), i18n(slot9.title))
	setText(slot5, i18n(slot9.name_old))
	setText(slot6, i18n(slot9.name_new))
	setText(slot7, i18n(slot9.tip_old))
	setText(slot8, i18n(slot9.tip_new))
	setImageSprite(slot3, LoadSprite(slot9.icon_old))
	setImageSprite(slot4, LoadSprite(slot9.icon_new))
	slot0:PostRefresh(slot1)
end

return slot0

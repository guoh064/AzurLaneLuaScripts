slot0 = class("IslandBaseMapDescPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandMapDescUI"
end

slot0.OnLoaded = function(slot0)
	slot0.nameTxt = slot0._tf:Find("frame/title/name/Text"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("frame/Text"):GetComponent(typeof(Text))
	slot0.goBtn = slot0._tf:Find("frame/go")
	slot0.uiProductionList = UIItemList.New(slot0._tf:Find("frame/scrollrect/list"), slot0._tf:Find("frame/scrollrect/list/tpl"))
	slot0.iconTr = slot0._tf:Find("frame/icon")
	slot0.fullMark = slot0._tf:Find("frame/icon/tag")

	setText(slot0._tf:Find("frame/go/Text"), i18n("island_word_go"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
		slot0_1:emit(IslandBaseMapPage.HIDE_DESC)
	end, SFX_PANEL)
end

slot0.OnShow = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.island_map[slot1_1]
	slot0_1.nameTxt.text = slot2.name
	slot0_1.descTxt.text = slot2.desc

	LoadImageSpriteAtlasAsync("island/IslandMapIcon/" .. slot1_1, "", slot0_1.iconTr)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:GoMap(slot1_1)
	end, SFX_PANEL)
	setActive(slot0_1.fullMark, false)
end

slot0.GoMap = function(slot0, slot1)
	slot0:emitCoreController(ISLAND_EVT.SWITCH_MAP)
	slot0:emit(IslandBaseMediator.SWITCH_MAP, slot1, pg.island_map[slot1].born_object)
	slot0:emit(IslandBaseMapPage.CLOSE)
end

return slot0

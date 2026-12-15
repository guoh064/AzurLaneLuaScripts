local slot0_0
slot0_0 = class("SailingShip3PtPage", import("view.activity.CorePage.CorePageNewPtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setText(slot0.get, i18n("word_got"))
end

slot0_0.OnShowFlush = function(slot0)
	setCanvasGroupAlpha(slot0._tf, 1)
end

return slot0_0

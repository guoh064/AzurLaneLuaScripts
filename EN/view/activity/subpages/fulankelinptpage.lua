local slot0_0
slot0_0 = class("FulankelinPtPage", import(".TemplatePage.NewPtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setActive(slot0.shopBtn, false)
end

return slot0_0

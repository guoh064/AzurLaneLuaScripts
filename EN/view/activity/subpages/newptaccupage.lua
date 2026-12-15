local slot0_0
slot0_0 = class("NewPtAccuPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.TIME = 300

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.value2 = slot0._tf:Find("AD/value2")
	slot0.sliderTxt = slot0._tf:Find("AD/slider/Text")
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.value2, slot0.ptData:GetValue2())

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.sliderTxt, math.floor(math.min(slot3, 1) * 100) .. "%")
	slot0:GetWorldPtData(slot0_0.TIME)
end

return slot0_0

local slot0_0
slot0_0 = class("LittleRenownPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_0.super.OnInit(slot0_1)

	slot1 = slot0_1.bg
	slot0_1.heartTpl = slot1:Find("HeartTpl")
	slot1 = slot0_1.bg
	slot0_1.heartContainer = slot1:Find("HeartContainer")
	slot0_1.heartUIItemList = UIItemList.New(slot0_1.heartContainer, slot0_1.heartTpl)
	slot1 = slot0_1.heartUIItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Full"), slot0_1.ptData:GetLevelProgress() >= slot1 + 1)
		end
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2 = slot0.ptData:GetLevelProgress()

	slot0.heartUIItemList:align(slot2)
end

return slot0_0

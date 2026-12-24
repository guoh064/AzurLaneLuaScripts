local slot0_0
slot0_0 = class("BlackSunCollectMsgBox", import("view.activity.CorePage.VeritasAcademy.VeritasAcademyCollectMsgBox"))

slot0_0.getUIName = function(slot0)
	return "BlackSunCollectMsgBox"
end

slot0_0.Init = function(slot0)
	slot0_0.super.Init(slot0)
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0_0.super.Show(slot0, slot1)

	slot2 = slot0.iconTF:Find("icon_bg/frame")

	if not IsNil(slot2) then
		for slot6 = 1, slot2.childCount do
			setActive(slot2:GetChild(slot6 - 1), false)
		end
	end
end

return slot0_0

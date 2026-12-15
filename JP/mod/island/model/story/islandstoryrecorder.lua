local slot0, slot1, slot3, slot2_0, slot4_0, slot5_0
slot0 = class("IslandStoryRecorder", import("Mgr.Story.model.Record.StoryRecorder"))
slot1 = "#5ce6ff"
slot2_0 = "#39BFFF"
slot3 = "#70747F"
slot4_0 = "#BCBCBC"
slot5_0 = "#FFFFFF"

slot0.Convert = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.recordList) do
		slot0:Collect3DDialogueContent(slot1, slot6)
	end

	slot0.recordList = {}

	return slot1
end

slot0.Collect3DDialogueContent = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot3 = slot2:GetSay()
	slot4 = slot2:IsPlayer()
	slot5 = slot2:GetActorName()
	slot6 = slot2:GetActorIcon()
	slot7 = slot4 and slot2_0
	slot8 = table.insert
	slot9 = slot1
	slot10 = {
		icon = slot6,
		name = slot5,
		nameColor = slot7 or slot4_0
	}
	slot11 = {}
	slot12 = setColorStr
	slot13 = slot0:FormatContent(slot3)
	slot14 = slot4 and slot2_0
	slot11[MULTRES] = slot12(slot13, slot14 or slot5_0)
	slot10.list = slot11
	slot10.isPlayer = slot4

	slot8(slot9, slot10)
end

return slot0

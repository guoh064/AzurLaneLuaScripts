local slot0, slot2, slot1_0, slot3_0, slot4_0, slot5_0
slot0 = class("StoryRecorder")
slot1_0 = "#5ce6ff"
slot2 = "#39BFFF"
slot3_0 = "#70747F"
slot4_0 = "#BCBCBC"
slot5_0 = "#FFFFFF"

slot0.Ctor = function(slot0, slot1)
	slot0.recordList = {}
	slot0.displays = {}
end

slot0.Add = function(slot0, slot1)
	table.insert(slot0.recordList, slot1)
end

slot0.GetContentList = function(slot0)
	for slot5, slot6 in ipairs(slot0:Convert()) do
		table.insert(slot0.displays, slot6)
	end

	return slot0.displays
end

slot0.Convert = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.recordList) do
		slot7 = slot6:GetMode()

		if slot7 == Story.MODE_ASIDE then
			slot0:CollectAsideContent(slot1, slot6)
		elseif slot7 == Story.MODE_DIALOGUE or slot7 == Story.MODE_BG then
			slot0:CollectDialogueContent(slot1, slot6)
		end
	end

	slot0.recordList = {}

	return slot1
end

slot0.FormatContent = function(slot0, slot1)
	local slot3
	slot3 = slot1

	for slot7, slot8 in ipairs({
		"<size=%d+>",
		"</size>",
		"<color=#%w+>",
		"</color>"
	}) do
		slot3 = string.gsub(slot3, slot8, "")
	end

	return slot3
end

slot0.CollectAsideContent = function(slot0, slot1, slot2)
	local slot4
	slot4 = {}

	for slot8, slot9 in ipairs(slot2:GetSequence()) do
		table.insert(slot4, slot0:FormatContent(slot9[1]))
	end

	table.insert(slot1, {
		isPlayer = false,
		list = slot4
	})
end

slot0.CollectDialogueContent = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot6_1
	slot3 = slot2_1:GetPaintingIcon()
	slot4 = slot2_1:GetName()
	slot5 = ""

	if getProxy(PlayerProxy) then
		slot5 = getProxy(PlayerProxy):getRawData().name
	end

	slot6_1 = slot4 == slot5
	slot8 = slot2_1:GetContent()
	slot9 = table.insert
	slot10 = slot1
	slot11 = {
		icon = slot3,
		name = slot4,
		nameColor = (function ()
			local slot0
			slot0 = slot2_1:GetNameColor()

			return slot6_1 and slot1_0 or slot0 or slot4_0
		end)()
	}
	slot12 = {}
	slot13 = setColorStr
	slot14 = slot0:FormatContent(slot8)
	slot15 = slot6_1 and slot1_0
	slot12[MULTRES] = slot13(slot14, slot15 or slot5_0)
	slot11.list = slot12
	slot11.isPlayer = slot6_1

	slot9(slot10, slot11)

	if slot2_1:ExistOption() then
		slot9 = slot2_1:GetSelectedBranchCode()
		slot10 = {}

		for slot14, slot15 in ipairs(slot2_1:GetOptions()) do
			slot16 = slot15[2] == slot9
			slot17 = setColorStr
			slot18 = "[ " .. slot0:FormatContent(slot15[1]) .. " ]"
			slot19 = slot16 and slot1_0

			table.insert(slot10, slot17(slot18, slot19 or slot3_0))
		end

		table.insert(slot1, {
			isPlayer = true,
			name = slot5,
			nameColor = slot1_0,
			list = slot10
		})
	end
end

slot0.Clear = function(slot0)
	slot0.recordList = {}
	slot0.displays = {}
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0

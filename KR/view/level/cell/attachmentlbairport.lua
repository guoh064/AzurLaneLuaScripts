local slot0_0
slot0_0 = class("AttachmentLBAirport", import("view.level.cell.StaticCellView"))
slot0_0.StateOutControl = 1
slot0_0.StateUnderControl = 2

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.extraFlagList

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("airport")
	end

	if table.contains(slot1, ChapterConst.StatusAirportOutControl) and slot0_1.state ~= slot0_0.StateOutControl then
		slot0_1.state = slot0_0.StateOutControl

		if slot0_1.requestDead then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestDead)

			slot0_1.requestDead = nil
		end

		if slot0_1.requestEnemy then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestEnemy)

			slot0_1.requestEnemy = nil
		end

		slot2 = slot0_1:GetLoader()
		slot0_1.requestEnemy = slot2:GetPrefab("chapter/dexiv3_2x2_2", "dexiv3_2x2_2", true, function (slot0)
			if slot0_1.requestDead then
				slot0_1:GetLoader():CancelRequest(slot0_1.requestDead)

				slot0_1.requestDead = nil
			end

			setParent(slot0, slot0_1.tf)
		end)
	elseif table.contains(slot1, ChapterConst.StatusAirportUnderControl) and slot0_1.state ~= slot0_0.StateUnderControl then
		slot0_1.state = slot0_0.StateUnderControl

		if slot0_1.requestDead then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestDead)

			slot0_1.requestDead = nil
		end

		if slot0_1.requestEnemy then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestEnemy)

			slot0_1.requestEnemy = nil
		end

		slot2 = slot0_1:GetLoader()
		slot0_1.requestDead = slot2:GetPrefab("chapter/dexiv3_2x2_1", "dexiv3_2x2_1", true, function (slot0)
			if slot0_1.requestEnemy then
				slot0_1:GetLoader():CancelRequest(slot0_1.requestEnemy)

				slot0_1.requestEnemy = nil
			end

			setParent(slot0, slot0_1.tf)
		end)
	end
end

return slot0_0

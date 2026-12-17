local slot0_0
slot0_0 = class("MapEventStoryCellView", import("view.level.cell.StaticCellView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.attachTw = nil
end

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1, slot4, slot8, slot11
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		local slot6_1
		slot4 = slot1.data
		slot6_1 = pg.map_event_template[slot1.attachmentId].icon

		slot0_1:PrepareBase("story_" .. slot1.row .. "_" .. slot1.column .. "_" .. slot1.attachmentId)
		setAnchoredPosition(slot0_1.tf, Vector2(0, 30))

		slot8 = LeanTween.moveY(rtf(slot0_1.go), 40, 1.5)
		slot8 = slot8:setEase(LeanTweenType.easeInOutSine)
		slot0_1.attachTw = slot8:setLoopPingPong()
		slot8 = slot0_1:GetLoader()
		slot11 = slot0_1:GetLoader()

		slot8:RegisterInst(slot0_1.tf, slot11:GetPrefab("leveluiview/tpl_box", "", true, function (slot0_2)
			local slot1, slot4
			slot0_2.name = slot6_1

			setParent(slot0_2, slot0_1.tf)
			setAnchoredPosition(slot0_2, Vector2.zero)

			slot1 = slot0_1
			slot1 = slot1:GetLoader()
			slot4 = slot0_1
			slot4 = slot4:GetLoader()

			slot1:RegisterInst(slot0_1.tf, slot4:GetPrefab("boxprefab/" .. slot6_1, slot6_1, true, function (slot0)
				setParent(slot0, tf(slot0_2):Find("icon"))
			end))
		end))
	end

	setActive(slot0_1.tf, slot1.flag == ChapterConst.CellFlagActive)
end

slot0_0.DestroyGO = function(slot0)
	if slot0.attachTw then
		LeanTween.cancel(slot0.attachTw.uniqueId)

		slot0.attachTw = nil
	end

	slot0_0.super.DestroyGO(slot0)
end

return slot0_0

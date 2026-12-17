local slot0_0
slot0_0 = class("AttachmentBoxCell", import("view.level.cell.StaticCellView"))

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Update = function(slot0_1)
	local slot1
	slot1 = slot0_1.info

	if IsNil(slot0_1.go) then
		local slot2_1, slot4_1, slot5_1
		slot2_1 = pg.box_data_template[slot1.attachmentId]

		assert(slot2_1, "box_data_template not exist: " .. slot1.attachmentId)
		slot0_1:PrepareBase("box_" .. slot1.attachmentId)

		slot4_1, slot5_1 = nil

		parallelAsync({
			function (slot0_2)
				local slot1, slot4
				slot1 = slot0_1
				slot1 = slot1:GetLoader()
				slot4 = slot0_1
				slot4 = slot4:GetLoader()

				slot1:RegisterInst(slot0_1.tf, slot4:GetPrefab("boxprefab/" .. slot2_1.icon, slot2_1.icon, true, function (slot0)
					slot5_1 = slot0

					slot0_2()
				end))
			end,
			function (slot0_2)
				local slot1, slot4
				slot1 = slot0_1
				slot1 = slot1:GetLoader()
				slot4 = slot0_1
				slot4 = slot4:GetLoader()

				slot1:RegisterInst(slot0_1.tf, slot4:GetPrefab("leveluiview/tpl_box", "", true, function (slot0)
					slot4_1 = slot0

					setParent(tf(slot4_1), slot0_1.tf)

					tf(slot4_1).anchoredPosition3D = Vector3(0, 30, 0)

					if slot2_1.type ~= ChapterConst.BoxTorpedo then
						slot0_1.attachTw = LeanTween.move(tf(slot4_1), Vector3(0, 40, 0), 1.5):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId
					end

					slot0_1.box = slot4_1

					slot0_2()
				end))
			end
		}, function ()
			if IsNil(slot0_1.tf) then
				return
			end

			setParent(slot5_1, tf(slot4_1):Find("icon"))
			slot0_1:ResetCanvasOrder()
			slot0_1:Update()
		end)
	end

	if slot0_1.box and slot1.flag == ChapterConst.CellFlagActive then
		setActive(findTF(slot0_1.box, "effect_found"), slot1.trait == ChapterConst.TraitVirgin)

		if slot1.trait == ChapterConst.TraitVirgin then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WEIGHANCHOR_ENEMY)
		end
	end

	setActive(slot0_1.tf, slot1.flag == ChapterConst.CellFlagActive)
end

slot0_0.RemoveTween = function(slot0)
	if slot0.attachTw then
		LeanTween.cancel(slot0.attachTw)
	end

	slot0.attachTw = nil
end

slot0_0.Clear = function(slot0)
	slot0:RemoveTween()
	slot0_0.super.Clear(slot0)
end

return slot0_0

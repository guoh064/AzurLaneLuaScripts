local slot2, slot0_0, slot1_0
slot0_0 = import(".StaticCellView")
slot1_0 = import(".EggCellView")
slot2 = class("StaticEggCellView", DecorateClass(slot0_0, slot1_0))

slot2.Ctor = function(slot0, slot1)
	slot0_0.Ctor(slot0, slot1)
	slot1_0.Ctor(slot0)

	slot0.config = nil
	slot0.chapter = nil
	slot0.tweenId = nil
	slot0.buffer = FuncBuffer.New()
end

slot2.GetOrder = function(slot0)
	return ChapterConst.CellPriorityEnemy
end

slot2.Update = function(slot0_1)
	local slot3, slot4, slot5, slot1_1, slot2_1
	slot1_1 = slot0_1.info
	slot2_1 = slot0_1.config
	slot3 = slot1_1.trait ~= ChapterConst.TraitLurk

	if ChapterConst.IsEnemyAttach(slot1_1.attachment) and slot1_1.flag == ChapterConst.CellFlagActive and slot0_1.chapter:existFleet(FleetType.Transport, slot1_1.row, slot1_1.column) then
		slot3 = false
	end

	if not IsNil(slot0_1.go) then
		setActive(slot0_1.go, slot3)
	end

	if not slot3 then
		return
	end

	if IsNil(slot0_1.go) then
		if slot0_1.requestMain then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestMain)

			slot0_1.requestMain = nil
		end

		slot4 = slot0_1:GetLoader()
		slot0_1.requestMain = slot4:GetPrefab("leveluiview/Tpl_Enemy", "Tpl_Enemy", true, function (slot0)
			slot0.name = "enemy_" .. slot1_1.attachmentId
			slot0_1.go = slot0
			slot0_1.tf = tf(slot0)

			setParent(slot0, slot0_1.parent)
			slot1_0.InitEggCellTransform(slot0_1)
			slot0_1:OverrideCanvas()
			slot0_1:ResetCanvasOrder()
			setAnchoredPosition(slot0_1.tf, Vector2.zero)
			slot1_0.StartEggCellView(slot0_1, slot2_1)
			slot0_1.buffer:SetNotifier(slot0_1)
			slot0_1.buffer:ExcuteAll()
			slot0_1:Update()
		end)

		return
	end

	if slot0_1.chapter:IsFogStage() then
		slot5 = slot0_1.chapter.cells[ChapterCell.Line2Name(slot1_1.row, slot1_1.column)]:IsVisible()

		if defaultValue(slot0_1.visible, true) ~= slot5 then
			slot0_1.visible = slot5

			slot1_0.StartEggCellView(slot0_1, slot2_1)
		end
	end

	slot1_0.UpdateEggCell(slot0_1, slot0_1.chapter, slot0_1.info, slot0_1.config)

	if slot0_1.viewParent:isHuntingRangeVisible() and _.any(slot0_1.chapter.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Submarine and slot0:isValid() and slot0:inHuntingRange(slot1_1.row, slot1_1.column)
	end) then
		slot0_1:TweenBlink()
	else
		slot0_1:StopTween()
	end
end

slot2.TweenBlink = function(slot0)
	local slot1, slot3, slot2_1
	slot0:StopTween()

	slot1 = findTF(slot0.go, "icon")
	slot2_1 = slot1:GetComponent("Image")
	slot3 = LeanTween.color(tf(slot1), Color.New(1, 0.6, 0.6), 1)
	slot3 = slot3:setFromColor(Color.white)
	slot3 = slot3:setEase(LeanTweenType.easeInOutSine)
	slot3 = slot3:setLoopPingPong()
	slot0.tweenId = slot3:setOnComplete(System.Action(function ()
		if IsNil(slot2_1) then
			return
		end

		slot2_1.color = Color.white
	end)).uniqueId
end

slot2.TweenShining = function(slot0_1, slot1)
	local slot2, slot4, slot6, slot3_1, slot5_1
	slot0_1:StopTween()

	slot2 = findTF(slot0_1.go, "icon")
	slot3_1 = slot2:GetComponent("Image")
	slot4 = pg.ShaderMgr.GetInstance()
	slot5_1 = Material.New(slot4:GetShader("Spine/SkeletonGraphic (Additive)"))
	slot3_1.material = slot5_1
	slot6 = LeanTween.value(go(slot2), 0, 1, 0.5)
	slot6 = slot6:setEase(LeanTweenType.easeInOutSine)
	slot6 = slot6:setLoopPingPong(slot1)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot5_1:SetColor("_Color", Color.Lerp(Color.black, Color.gray, slot0))
	end))
	slot0_1.tweenId = slot6:setOnComplete(System.Action(function ()
		if IsNil(slot3_1) then
			return
		end

		slot3_1.material = nil
		slot3_1.color = Color.white

		onNextTick(function ()
			slot0_1:Update()
		end)
	end)).uniqueId
end

slot2.StopTween = function(slot0)
	if not slot0.tweenId then
		return
	end

	LeanTween.cancel(slot0.tweenId, true)

	slot0.tweenId = nil
end

slot2.Clear = function(slot0)
	if slot0.requestMain then
		slot0:GetLoader():CancelRequest(slot0.requestMain)

		slot0.requestMain = nil
	end

	slot0:StopTween()
	slot0.buffer:Clear()

	slot0.chapter = nil

	slot1_0.Clear(slot0)
	slot0_0.Clear(slot0)
end

return slot2

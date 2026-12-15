local slot1_0, slot2_0
slot1_0 = import(".SpineCellView")
slot2_0 = class("FleetCellView", DecorateClass(import(".DynamicCellView"), slot1_0))

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)
	slot1_0.Ctor(slot0)
	slot1_0.InitCellTransform(slot0)

	slot0.tfArrow = slot0.tf:Find("arrow")
	slot0.tfAmmo = slot0.tf:Find("ammo")
	slot0.tfAmmoText = slot0.tfAmmo:Find("text")
	slot0.tfOp = slot0.tf:Find("op")
	slot0.tfIconRecorded = nil
	slot0.RecordedFlag = nil
end

slot2_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityFleet
end

slot2_0.showPoisonDamage = function(slot0_1, slot1_1)
	local slot2, slot4, slot3_1
	slot2 = "dexiv4_SLG_poison"
	slot3_1 = slot0_1.tfShip.localPosition
	slot4 = slot0_1:GetLoader()

	slot4:GetPrefab("ui/" .. slot2, slot2, function (slot0)
		local slot1
		setParent(slot0.transform, slot0_1.tf, false)
		LeanTween.moveY(slot0_1.tfShip, slot3_1.y - 10, 0.1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()

		slot1 = slot0:GetComponent(typeof(ParticleSystemEvent))

		if not IsNil(slot1) then
			slot1:AddEndEvent(function ()
				slot0_1.tfShip.localPosition = slot3_1

				slot0_1.loader:ClearRequest("PoisonDamage")
				LeanTween.cancel(slot0_1.tfShip.gameObject)

				if slot1_1 then
					slot1_1()
				end
			end)
		end
	end, "PoisonDamage")
end

slot2_0.SetActiveNoPassIcon = function(slot0_1, slot1)
	local slot2, slot4, slot5
	slot2 = "NoPassIcon"

	if not slot1 then
		if slot0_1.loader then
			slot0_1.loader:ClearRequest(slot2)
		end
	else
		if slot0_1:GetLoader():GetRequestPackage(slot2) then
			return
		end

		slot4 = "event_task_small"
		slot5 = slot0_1:GetLoader()

		slot5:GetPrefabBYStopLoading("boxprefab/" .. slot4, slot4, function (slot0)
			local slot1
			setParent(slot0.transform, slot0_1.tf, false)

			slot1 = 150

			setLocalPosition(slot0, Vector3(0, slot1, 0))
			LeanTween.moveY(rtf(slot0), slot1 - 10, 1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()
		end, slot2)
	end
end

slot2_0.UpdateIconRecordedFlag = function(slot0, slot1)
	slot0.RecordedFlag = slot1

	slot0:UpdateIconRecorded()
end

slot2_0.UpdateIconRecorded = function(slot0_1)
	local slot2
	if not (slot0_1.RecordedFlag and slot0_1.visible) then
		if not IsNil(slot0_1.tfIconRecorded) then
			setActive(slot0_1.tfIconRecorded, false)
		end
	else
		if IsNil(slot0_1.tfIconRecorded) then
			slot2 = pg.PoolMgr.GetInstance()

			slot2:GetPrefab("effect/fleet_status_recorded", "", false, function (slot0)
				slot0_1.tfIconRecorded = tf(slot0)

				setParent(slot0, slot0_1.tf, false)
			end)
		end

		setActive(slot0_1.tfIconRecorded, true)
	end
end

slot2_0.TweenShining = function(slot0)
	local slot1
	slot1 = slot0:GetSpineRole()

	if not slot1 then
		return
	end

	slot2 = Color.black
	slot3 = Color.gray
	slot2.a = 0
	slot3.a = 0

	slot1:TweenShining(0.2, 2, 0, 1, slot2, slot3, true, true)
end

slot2_0.SetSpineVisible = function(slot0, slot1)
	slot0.visible = slot1

	slot2_0.super.SetSpineVisible(slot0, slot1)
	setActive(slot0.tfShadow, slot1)
	slot0:UpdateIconRecorded()
end

slot2_0.StopTween = function(slot0)
	local slot1
	slot1 = slot0:GetSpineRole()

	if not slot1 then
		return
	end

	slot1:StopTweenShining()
end

slot2_0.unloadSpine = function(slot0)
	slot2_0.super.UnloadSpine(slot0)
end

slot2_0.OnCanvasUpDate = function(slot0)
	slot1_0.UpdateSortingOrder(slot0)
end

slot2_0.Clear = function(slot0)
	slot1_0.ClearSpine(slot0)
	slot2_0.super.Clear(slot0)
end

return slot2_0

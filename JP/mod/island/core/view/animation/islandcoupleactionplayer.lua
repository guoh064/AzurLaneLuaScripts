local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("IslandCoupleActionPlayer", import("..IslandBaseUnit"))
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 0
slot5_0 = 1

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.playing = false
	slot0.phase = slot1_0

	slot0:Init()
end

slot0_0.IsPlaying = function(slot0)
	return slot0.playing
end

slot0_0.Stop = function(slot0)
	local slot1
	if not slot0:IsPlaying() then
		return
	end

	if slot0.phase == slot1_0 then
		return
	end

	if slot0.phase == slot2_0 and slot0.playData then
		slot1 = slot0.playData[2]

		slot0:NotifiyCore(ISLAND_EVT.REMOVE_PATH_FINDER, {
			unitId = slot1.id,
			unitType = slot1.unitType
		})
		slot0:ResetAnimation()
	elseif slot0.phase == slot3_0 and slot0.playData then
		slot0:ResetAnimation()
	end

	slot0:WillExit(slot0.playData[2], slot0.playData[1])
	slot0:Exit(slot0.playData[2], slot0.playData[1])
end

slot0_0.ResetAnimation = function(slot0)
	local slot3, slot4
	slot1 = slot0.playData[1]
	slot2 = slot0.playData[2]
	slot3 = slot0:GetView():GetUnitModuleWithType(slot1.unitType, slot1.id)

	if slot3 then
		slot3:CheckMovement()
	end

	slot4 = slot0:GetView():GetUnitModuleWithType(slot2.unitType, slot2.id)

	if slot4 then
		slot4:CheckMovement()
	end
end

slot0_0.Play = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	if not slot2_1 or not slot1_1 then
		return
	end

	slot0_1.playData = {
		slot2_1,
		slot1_1
	}

	slot0_1:EnableOrDisablePlayerOp(slot2_1, slot1_1, false)
	slot0_1:EnableOrDisableUnitSyn(slot2_1, slot1_1, false)

	slot0_1.playing = true

	slot0_1:SendStartEvent(slot2_1, slot1_1)
	slot0_1:ShowOrHideCancelableBtn(slot2_1, slot1_1, true)

	slot4_1 = false
	slot5_1 = Vector3(0, 0, 0)

	seriesAsync({
		function (slot0)
			slot4_1, slot5_1 = slot0_1:NavigateToPoint(slot2_1, slot1_1, slot3_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			if not slot0_1.playing then
				return
			end

			slot0_1:EnableOrDisablePlayerSyn(slot1_1, false)

			if not slot4_1 then
				slot0()

				return
			end

			slot0_1:Face2Face(slot3_1, slot5_1, slot2_1, slot1_1, slot0)
		end,
		function (slot0)
			if not slot0_1.playing then
				return
			end

			if not slot4_1 then
				slot0()

				return
			end

			slot0_1:PlayCoupleActions(slot2_1, slot1_1, slot3_1, slot0)
		end,
		function (slot0)
			if not slot0_1.playing then
				return
			end

			IslandTaskHelper.OnActionEnd(slot3_1.id)
			slot0_1:WillExit(slot1_1, slot2_1)
			slot0()
		end
	}, function ()
		slot0_1:Exit(slot1_1, slot2_1, slot3_1)
	end)
end

slot0_0.WillExit = function(slot0, slot1, slot2)
	if slot1 then
		slot0:EnableOrDisablePlayerSyn(slot1, true)
	end

	if slot2 and slot1 then
		slot0:EnableOrDisableUnitSyn(slot2, slot1, true)
		slot0:EnableOrDisablePlayerOp(slot2, slot1, true)
	end
end

slot0_0.Exit = function(slot0, slot1, slot2)
	if slot2 and slot1 then
		slot0:ShowOrHideCancelableBtn(slot2, slot1, false)
		slot0:SendEndEvent(slot2, slot1)
	end

	slot0.playing = false
	slot0.phase = slot1_0
	slot0.playData = nil
end

slot0_0.ShowOrHideCancelableBtn = function(slot0, slot1, slot2, slot3)
	if not (slot0:GetView():IsPlayer(slot1.id) or slot0:GetView():IsPlayer(slot2.id)) then
		return
	end

	if slot3 then
		slot0:NotifiyCore(ISLAND_EVT.START_DO_COUPLE_ACTION)
	else
		slot0:NotifiyCore(ISLAND_EVT.END_DO_COUPLE_ACTION)
	end
end

slot0_0.SendStartEvent = function(slot0, slot1, slot2)
	if slot0:GetView():IsPlayer(slot1.id) or slot0:GetView():IsPlayer(slot2.id) then
		slot0:NotifiyCore(ISLAND_EVT.START_COUPLE_ACTION)
	end
end

slot0_0.SendEndEvent = function(slot0, slot1, slot2)
	if slot0:GetView():IsPlayer(slot1.id) or slot0:GetView():IsPlayer(slot2.id) then
		slot0:NotifiyCore(ISLAND_EVT.END_COUPLE_ACTION)
	end
end

slot0_0.NavigateToPoint = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot10, slot11
	slot0.phase = slot2_0
	slot5 = slot3.respond_point and slot3.respond_point ~= ""
	slot6 = slot5 and BuildVector3(slot3.respond_point)
	slot6 = slot6 or Vector3(0, 0, 2)
	slot10 = slot1._go.transform.position + slot1._go.transform.rotation * slot6
	slot11 = IslandCalcUtil.GetCanReachOptPoint(slot2._go.transform.position, slot6.magnitude, slot1.agent, slot1._tf.position, slot10, 36)

	if not slot11 then
		slot4()

		if slot0:GetView():IsPlayer(slot1.id) or slot0:GetView():IsPlayer(slot2.id) then
			slot0:OnNavigateToPointFailed()
		end

		return false
	end

	slot0:NotifiyCore(ISLAND_EVT.GEN_PATH_FINDER, {
		navData = {
			speed = 5,
			hide = false,
			waitUntilDone = true,
			unitId = slot2.id,
			unitType = slot2.unitType,
			position = {
				slot11.x,
				slot11.y,
				slot11.z
			}
		},
		callback = slot4
	})

	return true, IslandCalcUtil.RotationOffset(slot1._go.transform.position, slot10, slot11)
end

slot0_0.OnNavigateToPointFailed = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips(i18n("island_no_position_to_reponse_action"))
end

slot0_0.Face2Face = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7
	slot6 = slot4._go.transform
	slot7 = slot3._go.transform

	if slot1.respond_dir == slot4_0 then
		slot6.rotation = Quaternion.Euler(0, Quaternion.LookRotation(slot7.position - slot6.position).eulerAngles.y, 0)
	elseif slot1.respond_dir == slot5_0 then
		slot6.rotation = Quaternion.Euler(0, slot7.eulerAngles.y, 0)
	end

	slot7.rotation = slot2 * slot7.rotation

	if isa(slot4, IslandPlayerUnit) then
		slot4.targetRotation = slot6.rotation
	end

	if isa(slot3, IslandPlayerUnit) then
		slot3.targetRotation = slot7.rotation
	end

	slot5()
end

slot0_0.PlayCoupleActions = function(slot0, slot1_1, slot2_1, slot3_1, slot4)
	slot0.phase = slot3_0

	parallelAsync({
		function (slot0)
			slot2_1:PlayAnimation(slot3_1.responder_feedback, 0.25, slot0)
		end,
		function (slot0)
			slot1_1:PlayAnimation(slot3_1.resource .. "_end", 0.25, slot0)
		end
	}, slot4)
end

slot0_0.EnableOrDisablePlayerSyn = function(slot0, slot1, slot2)
	if isa(slot1, IslandPlayerUnit) then
		slot1:ActiveOrDisactive(slot2)
	end
end

slot0_0.EnableOrDisablePlayerOp = function(slot0, slot1, slot2, slot3)
	if slot0:GetView():IsPlayer(slot1.id) or slot0:GetView():IsPlayer(slot2.id) then
		if slot3 then
			slot0:GetView():EnablePlayerOp()
		else
			slot0:GetView():DisablePlayerOp()
			IslandCameraMgr.instance.gameObject:GetComponent(typeof(InputController)):EnablePlayerLook()
		end
	end
end

slot0_0.EnableOrDisableUnitSyn = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = function(slot0, slot1)
		if slot1 then
			slot0:WakeUp()
		else
			slot0:Sleep()
		end
	end

	if isa(slot1, IslandVisitorUnit) then
		slot4(slot1, slot3)
	end

	if isa(slot2, IslandVisitorUnit) then
		slot4(slot2, slot3)
	end
end

return slot0_0

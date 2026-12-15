local slot0_0, slot1_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot3_0 = slot0_0.Battle.BattleConst.EquipmentType
slot0_0.Battle.BattleChargeWeaponVO = class("BattleChargeWeaponVO", slot0_0.Battle.BattlePlayerWeaponVO)
slot0_0.Battle.BattleChargeWeaponVO.__name = "BattleChargeWeaponVO"
slot4_0 = slot0_0.Battle.BattleChargeWeaponVO
slot4_0.GCD = slot1_0.ChargeWeaponConfig.GCD

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0, slot4_0.GCD)
end

slot4_0.AppendWeapon = function(slot0, slot1)
	slot4_0.super.AppendWeapon(slot0, slot1)
	slot1:SetPlayerChargeWeaponVO(slot0)
end

slot4_0.GetCurrentWeaponIconIndex = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetHeadWeapon()

	if slot1 == nil then
		return 1
	else
		slot2 = slot1:GetType()

		if slot2 == slot3_0.POINT_HIT_AND_LOCK then
			return 1
		elseif slot2 == slot3_0.MANUAL_MISSILE then
			return 10
		elseif slot2 == slot3_0.MANUAL_METEOR then
			return 11
		elseif slot2 == slot3_0.POINT_AIR_STRIKE then
			return 12
		end
	end
end

slot4_0.Deduct = function(slot0, slot1)
	slot4_0.super.Deduct(slot0, slot1)
	slot0:ResetFocus()
end

slot4_0.ResetFocus = function(slot0_1)
	if slot0_1._focus then
		local slot1_1
		slot1_1 = slot0_0.Battle.BattleCameraUtil.GetInstance()

		slot1_1:FocusCharacter(nil, slot1_0.CAST_CAM_ZOOM_OUT_DURATION_CANNON, slot1_0.CAST_CAM_ZOOM_OUT_EXTRA_DELAY_CANNON)
		slot1_1:ZoomCamara(slot1_0.CAST_CAM_ZOOM_SIZE, slot1_0.CAST_CAM_OVERLOOK_SIZE, slot1_0.CAST_CAM_ZOOM_OUT_DURATION_CANNON)
		LeanTween.delayedCall(go(slot1_1:GetCamera()), slot1_0.CAST_CAM_ZOOM_OUT_DURATION_CANNON + slot1_0.CAST_CAM_ZOOM_OUT_EXTRA_DELAY_CANNON, System.Action(function ()
			slot0_1._focus = false

			slot1_1:BulletTime(slot1_0.SPEED_FACTOR_FOCUS_CHARACTER, nil)
			slot1_1:ZoomCamara(nil, nil, slot1_0.CAST_CAM_OVERLOOK_REVERT_DURATION)
		end))
	end
end

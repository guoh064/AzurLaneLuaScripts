local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleCloakBar = class("BattleCloakBar")
slot0_0.Battle.BattleCloakBar.__name = "BattleCloakBar"
slot1_0 = slot0_0.Battle.BattleCloakBar
slot1_0.FORM_RAD = "radian"
slot1_0.FORM_BAR = "bar"
slot1_0.MIN = 0.31
slot1_0.MAX = 0.69
slot1_0.METER_LENGTH = slot1_0.MAX - slot1_0.MIN
slot1_0.MIN_ANGLE = -31
slot1_0.MAX_ANGLE = 33
slot1_0.RESTORE_LEGHTH = slot1_0.MAX_ANGLE - slot1_0.MIN_ANGLE
slot1_0.BAR_MIN = -62
slot1_0.BAR_MAX = 62
slot1_0.BAR_STEP = slot1_0.BAR_MAX - slot1_0.BAR_MIN

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot0._cloakBar = slot1
	slot0._cloakBarGO = slot0._cloakBar.gameObject
	slot0._progress = slot0._cloakBar:Find("progress"):GetComponent(typeof(Image))
	slot0._restoreMark = slot0._cloakBar:Find("cloak_restore")
	slot0._lockProgress = slot0._cloakBar:Find("lock"):GetComponent(typeof(Image))
	slot0._exposeFX = slot0._cloakBar:Find("top_effect")
	slot0._markContainer = slot0._cloakBar:Find("mark")
	slot0._exposeMark = slot0._cloakBar:Find("mark/2")
	slot0._visionMark = slot0._cloakBar:Find("mark/1")

	setActive(slot0._cloakBar, true)
	setActive(slot0._exposeFX, false)
	setActive(slot0._exposeMark, false)
	setActive(slot0._visionMark, false)

	if (slot2 or slot1_0.FORM_RAD) == slot1_0.FORM_RAD then
		slot0._restoreMark.localRotation = Vector3(0, 0, 0)
		slot0.meterConvert = slot1_0.__radMeterConvert
		slot0.restoreConvert = slot1_0.__radRestoreConvert
	else
		slot0.meterConvert = slot1_0.__barMeterConvert
		slot0.restoreConvert = slot1_0.__barRestoreConvert
	end
end

slot1_0.SetActive = function(slot0, slot1)
	setActive(slot0._cloakBar, slot1)
end

slot1_0.ConfigCloak = function(slot0, slot1)
	slot0._cloakComponent = slot1

	slot0:initCloak()
end

slot1_0.UpdateCloakProgress = function(slot0)
	local slot3
	slot0._progress.fillAmount = slot0.meterConvert(slot0._cloakComponent:GetCloakValue() / slot0._meterMaxValue)
	slot3 = slot0._cloakComponent:GetCurrentState()

	if slot3 == slot0_0.Battle.BattleUnitCloakComponent.STATE_CLOAK then
		setActive(slot0._exposeFX, false)
	elseif slot3 == slot0_0.Battle.BattleUnitCloakComponent.STATE_UNCLOAK then
		setActive(slot0._exposeFX, true)
	end

	if slot3 == slot0_0.Battle.BattleUnitCloakComponent.STATE_UNCLOAK then
		setActive(slot0._exposeMark, true)
		setActive(slot0._visionMark, false)
	elseif slot0._cloakComponent:GetExposeSpeed() > 0 then
		setActive(slot0._exposeMark, false)
		setActive(slot0._visionMark, true)
	else
		setActive(slot0._exposeMark, false)
		setActive(slot0._visionMark, false)
	end
end

slot2_0 = Vector3.New(-1, 1, 1)
slot3_0 = Vector3.New(-0.5, 0.5, 1)
slot4_0 = Vector3.New(0.5, 0.5, 1)

slot1_0.UpdateCloarBarPosition = function(slot0, slot1)
	if slot1.x < 0 then
		slot0._cloakBar.position = slot1 + Vector3.right
		slot0._cloakBar.localScale = Vector3.one
		slot0._markContainer.localScale = slot4_0
	else
		slot0._cloakBar.position = slot1 + Vector3.left
		slot0._cloakBar.localScale = slot2_0
		slot0._markContainer.localScale = slot3_0
	end
end

slot1_0.UpdateCloakConfig = function(slot0)
	slot0:initCloak()
end

slot1_0.UpdateCloakLock = function(slot0)
	slot0._lockProgress.fillAmount = slot0.meterConvert(slot0._cloakComponent:GetCloakBottom() / slot0._meterMaxValue)
end

slot1_0.initCloak = function(slot0)
	slot0._meterMaxValue = slot0._cloakComponent:GetCloakMax()

	slot0:updateRestoreMark()
end

slot1_0.updateRestoreMark = function(slot0)
	slot0.restoreConvert(slot0._cloakComponent:GetCloakRestoreValue() / slot0._meterMaxValue, slot0._restoreMark)
end

slot1_0.__radMeterConvert = function(slot0)
	return slot1_0.METER_LENGTH * slot0 + slot1_0.MIN
end

slot1_0.__radRestoreConvert = function(slot0, slot1)
	slot1.localRotation = Quaternion.Euler(0, 0, slot1_0.RESTORE_LEGHTH * slot0 + slot1_0.MIN_ANGLE)
end

slot1_0.__barMeterConvert = function(slot0)
	return slot0
end

slot1_0.__barRestoreConvert = function(slot0, slot1)
	slot1.localPosition = Vector3(slot1_0.BAR_STEP * slot0 + slot1_0.BAR_MIN, 0, 0)
end

slot1_0.Dispose = function(slot0)
	slot0._cloakComponent = nil
	slot0._cloakBar = nil
	slot0._progress = nil
	slot0._restoreMark = nil
	slot0._exposeFX = nil

	Object.Destroy(slot0._cloakBarGO)

	slot0._cloakBarGO = nil
end

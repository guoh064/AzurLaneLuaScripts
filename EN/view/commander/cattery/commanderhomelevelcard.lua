local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("CommanderHomeLevelCard")
slot1_0 = "#9A9898"
slot2_0 = "#a59897"
slot3_0 = "#6a5a5a"

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.view = slot2
	slot0.mask = findTF(slot0._tf, "mask"):GetComponent(typeof(RectMask2D))
	slot0.progress = findTF(slot0._tf, "mask/progress/bar")
	slot0.unlockTF = findTF(slot0._tf, "unlock")
	slot0.doingTF = findTF(slot0._tf, "doing")
	slot0.lockTF = findTF(slot0._tf, "lock")
	slot0.levelTxt = findTF(slot0._tf, "level"):GetComponent(typeof(Text))
	slot0.descUnLockIcon = findTF(slot0._tf, "desc/icon_pass")
	slot0.descDoingIcon = findTF(slot0._tf, "desc/icon_doing")
	slot0.descTxt = findTF(slot0._tf, "desc/Text"):GetComponent(typeof(Text))
	slot0.expTxt = findTF(slot0._tf, "exp"):GetComponent(typeof(Text))
end

slot0.Update = function(slot0, slot1, slot2)
	local slot3, slot4
	slot0:Clear()

	slot0.home = slot1
	slot0.config = slot2
	slot3 = slot2.level
	slot0.mask.enabled = slot2.tail == true

	setActive(slot0.unlockTF, false)
	setActive(slot0.doingTF, false)
	setActive(slot0.lockTF, false)
	setActive(slot0.descUnLockIcon, false)
	setActive(slot0.descDoingIcon, false)

	slot4 = nil

	if slot1.level + 1 == slot2.level then
		slot0:UpdateDoingState()

		slot4 = slot3_0
	elseif slot1.level < slot2.level then
		slot0:UpdateLockState()

		slot4 = slot1_0
	elseif slot2.level <= slot1.level then
		slot0:UpdateUnlockState()

		slot4 = slot2_0
	end

	slot0.levelTxt.text = setColorStr("LV." .. slot2.level, slot4)
	slot0.descTxt.text = setColorStr(shortenString(slot2.desc, 12), slot4)
	slot0.expTxt.text = setColorStr(slot2.totalExp, slot4)
end

slot0.UpdateLockState = function(slot0_1)
	setFillAmount(slot0_1.progress, 0)
	setActive(slot0_1.lockTF, true)
	onButton(nil, slot0_1.lockTF, function ()
		slot0_1:ShowDesc()
	end, SFX_PANEL)
end

slot0.UpdateDoingState = function(slot0_1)
	local slot1, slot2
	slot1 = pg.commander_home[slot0_1.config.level - 1]
	slot2 = 0

	if slot1 then
		slot2 = slot1.home_exp
	end

	setFillAmount(slot0_1.progress, slot0_1.home.exp / slot2)
	setActive(slot0_1.doingTF, true)
	setActive(slot0_1.descDoingIcon, true)
	onButton(nil, slot0_1.doingTF, function ()
		slot0_1:ShowDesc()
	end, SFX_PANEL)
end

slot0.UpdateUnlockState = function(slot0_1)
	setFillAmount(slot0_1.progress, 1)
	setActive(slot0_1.unlockTF, true)
	setActive(slot0_1.descUnLockIcon, true)
	onButton(nil, slot0_1.unlockTF, function ()
		slot0_1:ShowDesc()
	end, SFX_PANEL)
end

slot0.ShowDesc = function(slot0)
	slot0.view:ShowDescWindow(slot0.config.desc, slot0.config.level)
end

slot0.Clear = function(slot0)
	removeOnButton(slot0.lockTF)
	removeOnButton(slot0.doingTF)
	removeOnButton(slot0.unlockTF)
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0

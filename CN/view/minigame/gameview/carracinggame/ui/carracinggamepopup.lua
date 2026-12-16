slot0 = class("CarRacingGamePopup")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._tf = slot1
	slot0._event = slot2
	slot0._buttons = {}

	slot0:Show(false)
end

slot0.Show = function(slot0, slot1)
	if slot1 then
		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	elseif slot0:IsShowing() then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	end

	setActive(slot0._tf, slot1)
end

slot0.IsShowing = function(slot0)
	return isActive(slot0._tf)
end

slot0.BindButton = function(slot0_1, slot1, slot2_1, slot3)
	local slot4
	slot4 = findTF(slot0_1._tf, slot1)

	table.insert(slot0_1._buttons, slot4)
	onButton(slot0_1._event, slot4, function ()
		if slot0_1._disposed or not slot0_1:IsShowing() then
			return
		end

		slot0_1:Show(false)
		slot2_1()
	end, slot3 or SFX_CONFIRM)
end

slot0.SetEndEvent = function(slot0, slot1_1)
	local slot2
	slot0.animator = GetOrAddComponent(slot0._tf, typeof(DftAniEvent))
	slot2 = slot0.animator

	slot2:SetEndEvent(function ()
		slot1_1()
	end)
end

slot0.SetTFText = function(slot0, slot1, slot2)
	setText(slot0._tf:Find(slot1), slot2)
end

slot0.Dispose = function(slot0)
	if slot0._disposed then
		return
	end

	slot0._disposed = true
	slot0.animator = nil

	slot0:Show(false)

	for slot4, slot5 in ipairs(slot0._buttons) do
		removeOnButton(slot5)
	end

	slot0._buttons = {}
	slot0._event = nil
	slot0._tf = nil
end

return slot0

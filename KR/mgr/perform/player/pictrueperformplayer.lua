local slot0_0
slot0_0 = class("StoryPerformPlayer", import(".BasePerformPlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.bgTF = slot0._tf:Find("bg")
	slot0.nameTF = slot0.bgTF:Find("name")
	slot0.imageCom = slot0.bgTF:Find("picture"):GetComponent(typeof(Image))
end

slot0_0.Play = function(slot0_1, slot1, slot2_1, slot3)
	local slot5_1
	slot0_1:Show()

	if slot0_1._anim then
		slot0_1._anim:Play()
	end

	if slot3 then
		setText(slot0_1.nameTF, slot3)
	end

	slot5_1 = slot1.param[2]
	slot5_1 = slot5_1 or 3

	setActive(slot0_1.bgTF, false)
	LoadAnyAsync("educatepicture/" .. (slot1.param[1] or ""), "", typeof(Sprite), function (slot0)
		slot0_1.imageCom.sprite = slot0

		setActive(slot0_1.bgTF, true)

		slot0_1.timer = Timer.New(function ()
			if slot2_1 then
				slot2_1()
			end
		end, slot5_1)

		slot0_1.timer:Start()
	end)
end

slot0_0.Clear = function(slot0)
	slot0.imageCom.sprite = nil

	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	setText(slot0.nameTF, "")
	slot0:Hide()
end

return slot0_0

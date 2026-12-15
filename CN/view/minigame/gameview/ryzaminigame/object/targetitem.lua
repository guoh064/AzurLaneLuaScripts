local slot0, slot1_0
slot0 = class("TargetItem", import("view.miniGame.gameView.RyzaMiniGame.Reactor"))
slot1_0 = {
	hp1 = "4",
	speed = "3",
	spirit = "6",
	power = "2",
	bomb = "1",
	hp2 = "5"
}

slot0.InitUI = function(slot0_1, slot1_1)
	local slot2, slot3
	slot0_1.type = slot1_1.type
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Image")
	slot2 = slot2:GetComponent(typeof(Animator))

	slot2:Play(slot1_0[slot0_1.type])

	slot3 = slot0_1._tf

	setActive(slot3:Find("Burn"), false)

	slot2 = slot0_1._tf
	slot2 = slot2:Find("Burn")
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function ()
		slot0_1:Destroy(false)
	end)

	slot3 = slot0_1._tf

	eachChild(slot3:Find("front"), function (slot0_2)
		slot0_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
		setActive(slot0_2, slot0_2.name == slot1_1.drop)
	end)
end

slot0.InitRegister = function(slot0_1, slot1)
	slot0_1:Register("move", function (slot0)
		if isa(slot0, MoveRyza) then
			slot0:AddItem(slot0_1.type)
			slot0_1:Destroy()
		else
			slot0_1:Destroy(false)
		end
	end, {
		{
			0,
			0
		}
	})
	slot0_1:Register("burn", function ()
		slot0_1:DeregisterAll()
		setActive(slot0_1._tf:Find("Image"), false)
		setActive(slot0_1._tf:Find("Burn"), true)
	end, {
		{
			0,
			0
		}
	})
end

return slot0

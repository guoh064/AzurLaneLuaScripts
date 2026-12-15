slot0 = class("EffectImpack", import("view.miniGame.gameView.RyzaMiniGame.effect.TargetEffect"))

slot0.InitUI = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Lockon")
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function ()
		setActive(slot0_1._tf:Find("Lockon"), false)
		setActive(slot0_1._tf:Find("impack"), true)
	end)

	slot2 = slot0_1._tf
	slot2 = slot2:Find("impack")
	slot2 = slot2:GetComponent(typeof(DftAniEvent))
	slot3 = slot2:GetComponent(typeof(DftAniEvent))

	slot3:SetTriggerEvent(function ()
		if slot0_1.responder:CollideRyza(slot0_1) then
			slot0_1:Calling("hit", {
				1,
				slot0_1.realPos
			}, MoveRyza)
		end
	end)

	slot3 = slot2:GetComponent(typeof(DftAniEvent))

	slot3:SetEndEvent(function ()
		slot0_1:Destroy()
	end)
end

return slot0

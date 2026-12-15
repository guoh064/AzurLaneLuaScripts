slot0 = class("ObjectBreakable", import("view.miniGame.gameView.RyzaMiniGame.object.TargetObject"))

slot0.FirePassability = function(slot0)
	return 1
end

slot0.InitUI = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Image")
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function ()
		slot0_1:TryDrop(slot1_1.drop, "Drop")
		slot0_1:Destroy()
	end)
end

slot0.InitRegister = function(slot0_1, slot1)
	slot0_1:Register("burn", function ()
		slot0_1:Break()
	end, {
		{
			0,
			0
		}
	})
	slot0_1:Register("break", function ()
		slot0_1:Break()
	end, {})
end

slot0.Break = function(slot0)
	slot0:DeregisterAll()
	slot0._tf:Find("Image"):GetComponent(typeof(Animator)):Play("Break")
end

return slot0

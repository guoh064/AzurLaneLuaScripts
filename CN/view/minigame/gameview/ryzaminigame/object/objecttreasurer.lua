slot0 = class("ObjectTreasureR", import("view.miniGame.gameView.RyzaMiniGame.object.TargetObject"))

slot0.FirePassability = function(slot0)
	return 2
end

slot0.InitUI = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Image")
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function ()
		slot0_1:TryDrop(slot1_1.drop, "Drop_Treasure_R")
		slot0_1:Destroy()
	end)
end

slot0.InitRegister = function(slot0_1, slot1)
	slot0_1:Register("touch", function ()
		slot0_1:DeregisterAll()
		slot0_1._tf:Find("Image"):GetComponent(typeof(Animator)):Play("Open")
	end, {
		{
			0,
			0
		}
	})
end

return slot0

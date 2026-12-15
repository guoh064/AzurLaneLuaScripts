local slot0_0
slot0_0 = class("ObjectTreasureN", import("view.miniGame.gameView.RyzaMiniGame.object.ObjectBreakable"))

slot0_0.InitRegister = function(slot0_1, slot1)
	slot0_0.super.InitRegister(slot0_1, slot1)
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

return slot0_0

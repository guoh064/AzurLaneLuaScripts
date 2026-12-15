local slot0_0
slot0_0 = class("EffectLaser", import("view.miniGame.gameView.RyzaMiniGame.effect.TargetEffect"))

slot0_0.GetBaseOrder = function(slot0)
	if slot0.mark == "N" then
		return slot0_0.super.GetBaseOrder(slot0)
	else
		return 500
	end
end

slot0_0.InitUI = function(slot0_1, slot1)
	local slot2
	slot0_1.mark = slot1.mark

	slot0_1:UpdatePos(slot0_1.pos)

	slot2 = slot0_1._tf:Find("scale/" .. slot0_1.mark)

	setActive(slot2, true)
	slot2:Find("base"):GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		slot0_1:Destroy()
	end)

	if slot0_1.responder:CollideRyza(slot0_1) then
		slot0_1:Calling("hit", {
			1,
			slot0_1.realPos
		}, MoveRyza)
	end
end

slot0_0.GetCollideRange = function(slot0)
	local slot1_1
	slot1_1 = nil

	switch(slot0.mark, {
		N = function ()
			slot1_1 = {
				{
					-0.5,
					0.5
				},
				{
					-25,
					-0.5
				}
			}
		end,
		S = function ()
			slot1_1 = {
				{
					-0.5,
					0.5
				},
				{
					0.5,
					25
				}
			}
		end,
		W = function ()
			slot1_1 = {
				{
					-25,
					-0.5
				},
				{
					-0.5,
					0.5
				}
			}
		end,
		E = function ()
			slot1_1 = {
				{
					0.5,
					25
				},
				{
					-0.5,
					0.5
				}
			}
		end
	})

	return {
		slot1_1
	}
end

return slot0_0

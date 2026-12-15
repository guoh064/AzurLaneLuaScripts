local slot0, slot1_0
slot0 = class("EffectFire", import("view.miniGame.gameView.RyzaMiniGame.effect.TargetEffect"))

slot0.GetBaseOrder = function(slot0)
	return "floor"
end

slot1_0 = {
	"S",
	"E",
	"N",
	"W"
}

slot0.InitUI = function(slot0_1, slot1)
	local slot2
	slot0_1.power = slot1.power

	eachChild(slot0_1._tf, function (slot0)
		setActive(slot0, slot0.name == "C")
	end)

	slot2 = slot0_1._tf:Find("C/Image"):GetComponent(typeof(DftAniEvent))

	slot2:SetTriggerEvent(function ()
		slot0_1.triggerCount = defaultValue(slot0_1.triggerCount, 0) + 1

		switch(slot0_1.triggerCount, {
			function ()
				local slot0, slot1, slot2, slot6, slot7, slot8, slot9, slot13
				slot0, slot1, slot2 = slot0_1.responder:GetCrossFire(slot0_1.pos, slot0_1.power)

				for slot6, slot7 in ipairs(slot0) do
					slot8 = slot0_1._tf:Find(slot1_0[slot6])

					for slot12 = slot8.childCount + 1, slot7 do
						slot13 = cloneTplTo(slot8:Find("7"), slot8, slot12)

						if slot6 < 3 then
							slot13:SetAsLastSibling()
						end
					end

					slot9 = slot8.childCount

					for slot13 = 1, slot9 do
						setActive(slot8:Find(slot13), slot13 <= slot7)
					end

					setActive(slot8, true)
				end

				slot0_1:Calling("burn", {}, slot1)

				slot0_1.lenList = slot0

				slot6 = function(slot0)
					slot0_1:Calling("burn", {}, slot0)
				end

				slot7 = slot1

				slot0_1:Register("move", slot6, slot7)

				for slot6, slot7 in pairs(slot2) do
					slot0_1:Calling("block", {
						slot7[2]
					}, slot7[1])
				end
			end,
			function ()
				slot0_1.lenList = nil

				slot0_1:Deregister("move")
			end
		})
	end)
	slot2:SetEndEvent(function ()
		slot0_1:Destroy()
	end)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-ryza-minigame-bomb")
end

slot0.GetCollideRange = function(slot0)
	if slot0.lenList then
		return {
			{
				{
					-0.5 - slot0.lenList[4],
					0.5 + slot0.lenList[2]
				},
				{
					-0.5,
					0.5
				}
			},
			{
				{
					-0.5,
					0.5
				},
				{
					-0.5 - slot0.lenList[3],
					0.5 + slot0.lenList[1]
				}
			}
		}
	else
		return {}
	end
end

return slot0

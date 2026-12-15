local slot0_0
slot0_0 = class("SelectSkinCard", import(".SkinAtlasCard"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.ownTr = slot0._tf:Find("own")
	slot0.timeLimitTr = slot0._tf:Find("timelimit")
end

slot0_0.Update = function(slot0, slot1, slot2, slot3, slot4)
	slot0_0.super.Update(slot0, slot1, slot2)
	setAnchoredPosition(slot0.timeLimitTr, {
		y = (isActive(slot0.usingTr) or isActive(slot0.unavailableTr)) and -40 or 0
	})
	setActive(slot0.timeLimitTr, slot3)
	setActive(slot0.ownTr, slot4)
end

return slot0_0

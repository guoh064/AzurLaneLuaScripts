local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSubmarineButtonSkinElite_20260520", slot0.Battle.BattleSubmarineButton)
slot0.Battle.BattleSubmarineButtonSkinElite_20260520 = slot1_0
slot1_0.__name = "BattleSubmarineButtonSkinElite_20260520"

slot1_0.ConfigSkin = function(slot0, slot1)
	slot1_0.super.ConfigSkin(slot0, slot1)

	slot0._unfill = slot0._icon:Find("unfill/unfill")
	slot0._unfillShade = slot0._icon:Find("unfill/unfill_1")
end

slot1_0.OnFilled = function(slot0)
	slot1_0.super.OnFilled(slot0)
	SetActive(slot0._unfillShade, false)
end

slot1_0.OnUnfill = function(slot0)
	slot1_0.super.OnUnfill(slot0)
	SetActive(slot0._unfillShade, true)
end

slot1_0.SwitchIcon = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3, slot4 = slot1_0.super.SwitchIcon(slot0, slot1, slot2)

	setImageSprite(slot0._unfillShade, LoadSprite("ui/CombatUI" .. slot3 .. "_atlas", "weapon_unfill_" .. slot4))
end

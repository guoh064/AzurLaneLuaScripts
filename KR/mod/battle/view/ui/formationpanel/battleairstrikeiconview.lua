local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = class("BattleAirStrikeIconView")
slot0_0.Battle.BattleAirStrikeIconView = slot2_0
slot2_0.__name = "BattleAirStrikeIconView"
slot2_0.DEFAULT_ICON_NAME = "99shijianbao"

slot2_0.Ctor = function(slot0, slot1)
	slot0._iconList = {}

	slot0:ConfigIconSkin(slot1)
end

slot2_0.ConfigIconSkin = function(slot0, slot1)
	slot0._iconTpl = slot1
	slot0._iconContainer = slot1.parent
end

slot2_0.AppendIcon = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = cloneTplTo(slot0._iconTpl, slot0._iconContainer).gameObject
	slot4 = slot3.transform:Find("FighterIcon")

	slot3:SetActive(true)
	slot0:setIconNumber(slot4, slot2.totalNumber)
	setImageSprite(slot4, slot0_0.Battle.BattleResourceManager.GetInstance():GetAircraftIcon(slot1_0.GetAircraftTmpDataFromID(slot2.templateID).icon or slot2_0.DEFAULT_ICON_NAME))

	slot0._iconList[slot1] = slot3

	if slot3:GetComponent(typeof(Animation)) then
		quickPlayAnimation(slot3, "anim_skinui_AFC_in")
	end
end

slot2_0.RemoveIcon = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = slot0_1._iconList[slot1_1]

	if not slot3_1 then
		return
	end

	if slot2.totalNumber <= 0 then
		local slot4_1
		slot4_1 = function()
			Object.Destroy(slot3_1)

			slot0_1._iconList[slot1_1] = nil
		end

		if slot3_1:GetComponent(typeof(Animation)) then
			slot3_1:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
				slot4_1()
			end)
			quickPlayAnimation(slot3_1, "anim_skinui_AFC_out")
		else
			slot4_1()
		end

		return
	end

	slot0_1:setIconNumber(slot3_1.transform:Find("FighterIcon"), slot2.totalNumber)
end

slot2_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0._iconList) do
		Object.Destroy(slot5)
	end

	slot0._iconList = nil
end

slot2_0.setIconNumber = function(slot0, slot1, slot2)
	slot1.transform:Find("FighterNum"):GetComponent(typeof(Text)).text = "X" .. slot2
end

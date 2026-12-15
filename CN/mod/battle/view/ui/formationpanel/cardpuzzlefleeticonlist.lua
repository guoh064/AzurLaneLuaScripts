local slot1, slot4, slot0_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleCardPuzzleConfig
slot3_0 = slot0_0.Battle.BattleCardPuzzleEvent
slot0_0.Battle.CardPuzzleFleetIconList = class("CardPuzzleFleetIconList")
slot4 = slot0_0.Battle.CardPuzzleFleetIconList
slot4.__name = "CardPuzzleFleetIconList"

slot4.Ctor = function(slot0, slot1)
	slot0._go = slot1

	slot0:init()
end

slot4.SetCardPuzzleComponent = function(slot0, slot1)
	slot0_0.EventListener.AttachEventListener(slot0)

	slot0._info = slot1
	slot0._attrManager = slot0._info:GetAttrManager()
	slot0._buffManager = slot0._info:GetBuffManager()

	slot0._info:RegisterEventListener(slot0, slot3_0.UPDATE_FLEET_ATTR, slot0.onUpdateFleetAttr)
end

slot4.init = function(slot0)
	slot0._buffIconList = {}
	slot0._attrIconList = {}
	slot0._tf = slot0._go.transform
	slot0._iconTpl = slot0._tf:Find("icon_tpl")
	slot0._iconContainer = slot0._tf:Find("icon_list")
end

slot4.AddBuffIcon = function(slot0, slot1)
	local slot3, slot5
	slot2 = cloneTplTo(slot0._iconTpl, slot0._iconContainer)
	slot3 = slot2:Find("count_bg/count_label")
	slot4 = slot2:Find("icon")
	slot5 = slot2:Find("buff_duration"):GetComponent(typeof(Image))
	slot6 = {
		tf = slot2,
		count = slot3,
		durationIMG = slot5,
		buffID = slot1
	}
	slot0._buffIconList[slot1] = slot6

	slot0:updateBuffIcon(slot6)
end

slot4.AddAttrIcon = function(slot0, slot1)
	local slot3
	slot2 = cloneTplTo(slot0._iconTpl, slot0._iconContainer)
	slot3 = slot2:Find("count_bg/count_label")
	slot4 = slot2:Find("icon")
	slot5 = {
		tf = slot2,
		count = slot3,
		attr = slot1
	}
	slot0._attrIconList[slot1] = slot5

	slot0:updateAttrIcon(slot5)
end

slot4.onUpdateFleetAttr = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.attrName

	if slot2_0.FleetIconRegisterAttr[slot2] then
		slot3 = slot0._attrIconList[slot2]

		if slot3 then
			slot0:updateAttrIcon(slot3)
		else
			slot0:AddAttrIcon(slot2)
		end
	end
end

slot4.updateAttrIcon = function(slot0, slot1)
	setText(slot1.count, slot0._attrManager:GetCurrent(slot1.attr))
end

slot4.updateBuffIcon = function(slot0, slot1)
	slot3 = slot0._buffManager:GetCardPuzzleBuff(slot1.buffID)

	setText(slot1.count, slot3:GetStack())

	slot1.durationIMG.fillAmount = slot3:GetDurationRate()
end

slot4.Update = function(slot0)
	local slot7
	for slot5, slot6 in pairs(slot0._buffManager:GetCardPuzzleBuffList()) do
		if slot2_0.FleetIconRegisterBuff[slot5] then
			slot7 = slot0._buffIconList[slot5]

			if slot7 == nil then
				slot0:AddBuffIcon(slot5)
			else
				slot0:updateBuffIcon(slot7)
			end
		end
	end
end

slot4.Dispose = function(slot0)
	slot0._buffIconList = nil
	slot0._attrIconList = nil
	slot0._tf = nil
	slot0._iconTpl = nil
	slot0._iconContainer = nil
end

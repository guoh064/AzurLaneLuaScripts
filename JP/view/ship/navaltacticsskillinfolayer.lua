local slot0_0
slot0_0 = class("NavalTacticsSkillInfoLayer", import(".SkillInfoLayer"))

slot0_0.showBase = function(slot0)
	slot0_0.super.showBase(slot0)
	setActive(slot0.metaBtn, false)
	setActive(slot0.upgradeBtn, false)
end

slot0_0.showInfo = function(slot0, slot1)
	local slot3, slot4
	slot0.isWorld = slot1
	slot2 = slot0.contextData.skillId
	slot3 = slot0.contextData.skillOnShip
	slot4 = slot3 and slot3.level
	slot4 = slot4 or 1

	setText(slot0.skillInfoLv, "Lv." .. slot4)
	setText(slot0.skillInfoIntro, Student.getSkillDesc(slot2, slot4, slot1))
end

return slot0_0

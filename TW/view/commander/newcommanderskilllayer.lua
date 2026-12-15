local slot0_0
slot0_0 = class("NewCommanderSkillLayer", import(".CommanderSkillLayer"))

slot0_0.getUIName = function(slot0)
	return "NewCommanderSkillUI"
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_0.super.didEnter(slot0_1)

	slot0_1.commonFlag = defaultValue(slot0_1.contextData.commonFlag, true)
	slot1 = slot0_1._tf
	slot1 = slot1:Find("panel/bg/tags")

	onToggle(slot0_1, slot1, function (slot0)
		slot0_1.commonFlag = slot0

		slot0_1:UpdateList()
	end, SFX_PANEL)
	triggerToggle(slot1, slot0_1.commonFlag)
end

slot0_0.SetLocaliza = function(slot0)
end

slot0_0.GetColor = function(slot0, slot1)
	return slot1 and "#66472a" or "#a3a2a2"
end

return slot0_0

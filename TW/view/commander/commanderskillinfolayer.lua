local slot0_0
slot0_0 = class("CommanderSkillInfoLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CommanderSkillInfoUI"
end

slot0_0.init = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.skillNameTxt = slot0._tf:Find("panel/bg/skill_name"):GetComponent(typeof(Text))
	slot0.skillLevelTxt = slot0._tf:Find("panel/bg/skill_lv"):GetComponent(typeof(Text))
	slot0.skillDescTxt = slot0._tf:Find("panel/bg/help_panel/skill_intro"):GetComponent(typeof(Text))
	slot0.skillIcon = slot0._tf:Find("panel/bg/skill_icon")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("panel/top/btnBack"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("panel/ok_button"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CONFIRM)
	slot0_1:updateSkill()
end

slot0_0.updateSkill = function(slot0)
	slot1 = slot0.contextData.skill
	slot0.skillNameTxt.text = slot1:getConfig("name")
	slot0.skillLevelTxt.text = "Lv." .. slot1:getLevel()
	slot0.skillDescTxt.text = slot1:getConfig("desc")

	GetImageSpriteFromAtlasAsync("CommanderSkillIcon/" .. slot1:getConfig("icon"), "", slot0.skillIcon)
end

slot0_0.close = function(slot0)
	slot0:emit(slot0_0.ON_CLOSE)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0

local slot1, slot0_0
slot0_0 = class("ANTTFFScenarioPage", import("view.activity.CorePage.CoreScenarioTemplatePage"))
slot1 = import("Mgr/Pool/PoolPlural")
slot0_0.LINE_COLOR = {
	"75828c",
	"23343f",
	"2bc5ff"
}

slot0_0.getUIName = function(slot0)
	return "ANTTFFScenarioPage"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setText(slot0.top:Find("top/deco/Text"), i18n("ANTTFFCoreActivityPtpage_title"))
	setText(slot0.top:Find("top/deco/Text/Text_1"), i18n("ANTTFFCoreActivityPtpage_title2"))
end

slot0_0.UpdateStory = function(slot0, slot1)
	slot0_0.super.UpdateStory(slot0, slot1)
	setText(slot0.progressText, "<color=#27c5ff>" .. slot0.storyReadCount .. "</color><color=#c7c7c7>/" .. slot0.storyReadMax .. "</color>")
end

slot0_0.Show = function(slot0)
	setActive(slot0._parentTf:Find("AD/headline/VX_logo"), false)
	slot0_0.super.Show(slot0)
end

slot0_0.Hide = function(slot0)
	setActive(slot0._parentTf:Find("AD/headline/VX_logo"), true)
	slot0_0.super.Hide(slot0)
end

return slot0_0

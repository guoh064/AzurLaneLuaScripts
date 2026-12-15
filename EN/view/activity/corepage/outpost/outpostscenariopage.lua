local slot0_0
slot0_0 = class("OutPostScenarioPage", import("view.activity.CorePage.CoreScenarioTemplatePage"))
slot0_0.LINE_COLOR = {
	"29374080",
	"293740",
	"ffffff"
}
slot0_0.TITLE_COLOR = {
	"586169",
	"2a343c",
	"5f4c36"
}
slot0_0.TITLE_ALPHA = {
	1,
	1,
	1
}

slot0_0.getUIName = function(slot0)
	return "OutPostScenarioPage"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setText(slot0.top:Find("top/deco/Text"), i18n("260514_story_title"))
	setText(slot0.top:Find("top/deco/Text/Text_1"), i18n("260514_story_title_en"))
end

slot0_0.UpdateStory = function(slot0, slot1)
	slot0_0.super.UpdateStory(slot0, slot1)
	setText(slot0.progressText, "<color=#ffffff>" .. slot0.storyReadCount .. "</color><color=#27353e>/" .. slot0.storyReadMax .. "</color>")
end

return slot0_0

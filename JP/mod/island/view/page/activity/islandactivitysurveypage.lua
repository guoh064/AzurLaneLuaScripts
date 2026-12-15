local slot0_0
slot0_0 = class("IslandActivitySurveyPage", import("Mod.Island.View.page.activity.IslandBaseActivityPage"))

slot0_0.SetEnterTag = function(slot0)
	PlayerPrefs.SetInt("survey_enter_" .. tostring(slot0), 1)
end

slot0_0.IsEverEnter = function(slot0)
	return PlayerPrefs.HasKey("survey_enter_" .. tostring(slot0))
end

slot0_0.ClearEnterTag = function(slot0)
	PlayerPrefs.DeleteKey("survey_enter_" .. tostring(slot0))
end

slot0_0.OnInit = function(slot0)
	slot0.actProxy = getProxy(ActivityProxy)
	slot0.isOpen, slot0.surveyID = slot0.actProxy:isSurveyOpen()

	if slot0.isOpen then
		slot0.isDone = slot0.actProxy:isSurveyDone()
	end

	setText(slot0.tipText1, i18n("island_survey_ui_1"))
	setText(slot0.tipText2, i18n("island_survey_ui_2"))
	setText(slot0.awardTipText, i18n("island_survey_ui_award"))
	setText(slot0.goTip, i18n("island_survey_ui_button"))
end

slot0_0.OnDataSetting = function(slot0)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.goBtn, not slot0_1.isDone)

	slot1 = pg.survey_data_template[slot0_1.surveyID].bonus[1]

	updateCustomDrop(slot0_1.awardTF, Drop.New({
		type = slot1[1],
		id = slot1[2],
		count = slot1[3]
	}))
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.SURVEY_REQUEST, {
			surveyID = slot0_1.surveyID,
			surveyUrlStr = getSurveyUrl(slot0_1.surveyID)
		})

		if IsUnityEditor then
			slot0_0.ClearEnterTag(slot0_1.surveyID)
		end
	end, SFX_PANEL)
	slot0_0.SetEnterTag(slot0_1.surveyID)
end

return slot0_0

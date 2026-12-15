local slot0_0
slot0_0 = class("SurveyPage", import("...base.BaseActivityPage"))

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
	slot0.bg = slot0._tf:Find("BG")
	slot0.bguo = slot0._tf:Find("BGUO")
	slot0.goBtn = slot0._tf:Find("GO")
	slot0.awardTF = slot0._tf:Find("Award")
	slot0.itemTF = slot0._tf:Find("Award/IconTpl")
	slot0.maskTF = slot0._tf:Find("Award/Mask")
	slot0.actProxy = getProxy(ActivityProxy)
	slot0.isOpen, slot0.surveyID = slot0.actProxy:isSurveyOpen()

	if slot0.isOpen then
		slot0.isDone = slot0.actProxy:isSurveyDone()
	end

	setActive(slot0.bg, true)
	setActive(slot0.bguo, false)
	setActive(slot0.goBtn, true)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2_1
	setActive(slot0_1.maskTF, slot0_1.isDone == true)
	setActive(slot0_1.goBtn, not slot0_1.isDone)

	slot1 = pg.survey_data_template[slot0_1.surveyID].bonus[1]
	slot2_1 = {
		type = slot1[1],
		id = slot1[2],
		count = slot1[3]
	}

	updateDrop(slot0_1.itemTF, slot2_1)
	onButton(slot0_1, slot0_1.itemTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_PANEL)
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
	slot0_1:emit(ActivityMainScene.FLUSH_TABS)
end

return slot0_0

slot0 = class("SurveyCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11025, {
		survey_id = slot2_1.surveyID
	}, 11026, function (slot0)
		if slot0.result == 0 then
			print(slot2_1.surveyID, slot2_1.surveyUrlStr)
			pg.SdkMgr.GetInstance():Survey(slot2_1.surveyUrlStr)

			if IsUnityEditor then
				Application.OpenURL(slot2_1.surveyUrlStr)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0

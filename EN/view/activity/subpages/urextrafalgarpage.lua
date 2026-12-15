local slot0_0, slot1_0
slot0_0 = class("UrExTrafalgarPage", import(".TemplatePage.UrExchangeTemplatePage"))
slot1_0 = pg.activity_holiday_site

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot1 = slot0._tf
	slot0.icon = slot1:Find("AD/icon")
	slot0.taskTypeDic = setmetatable({
		[slot0_0.MINI_GAME] = function (slot0_2, slot1)
			local slot4, slot2_2
			slot2_2 = slot1[1]
			slot4 = getProxy(MiniGameProxy):GetHubByGameId(slot2_2).count == 0

			return slot4 and "1/1" or "0/1", not slot4 and function ()
				if getProxy(TaskProxy):getTaskVO(slot1_0[getProxy(ActivityProxy):getActivityById(ActivityConst.HOLIDAY_ACT_ID):getConfig("config_client").function_id[3]].task_id):getTaskStatus() == 2 then
					slot0_2:emit(ActivityMediator.GO_MINI_GAME, slot2_2)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_minigame_unlock"))
				end
			end or nil
		end
	}, {
		__index = slot0.taskTypeDic
	})
end

return slot0_0

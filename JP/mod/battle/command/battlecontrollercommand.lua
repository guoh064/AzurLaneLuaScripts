local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleControllerCommand = class("BattleControllerCommand", slot0_0.MVC.Command)
slot0_0.Battle.BattleControllerCommand.__name = "BattleControllerCommand"

slot0_0.Battle.BattleControllerCommand.Ctor = function(slot0)
	slot0_0.Battle.BattleControllerCommand.super.Ctor(slot0)
end

slot0_0.Battle.BattleControllerCommand.Initialize = function(slot0)
	slot0_0.Battle.BattleControllerCommand.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)

	slot0:InitBattleEvent()
end

slot0_0.Battle.BattleControllerCommand.InitBattleEvent = function(slot0)
end

slot0_0.Battle.BattleControllerCommand.addSpeed = function(slot0)
	slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE = slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE * slot0

	slot0_0.Battle.BattleVariable.AppendIFFFactor(slot0_0.Battle.BattleConfig.FOE_CODE, "cheat_speed_up_" .. slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE, slot0)
	slot0_0.Battle.BattleVariable.AppendIFFFactor(slot0_0.Battle.BattleConfig.FRIENDLY_CODE, "cheat_speed_up_" .. slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE, slot0)
end

slot0_0.Battle.BattleControllerCommand.removeSpeed = function(slot0)
	slot0_0.Battle.BattleVariable.RemoveIFFFactor(slot0_0.Battle.BattleConfig.FOE_CODE, "cheat_speed_up_" .. slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE)
	slot0_0.Battle.BattleVariable.RemoveIFFFactor(slot0_0.Battle.BattleConfig.FRIENDLY_CODE, "cheat_speed_up_" .. slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE)

	slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE = slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE * slot0
end

slot0_0.Battle.BattleControllerCommand.scaleTime = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips("┏━━━━━━━━━━━━┓")
	pg.TipsMgr.GetInstance():ShowTips("┃ヽ(•̀ω•́ )ゝ嗑药 X" .. slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE .. " ！(ง •̀_•́)ง┃")
	pg.TipsMgr.GetInstance():ShowTips("┗━━━━━━━━━━━━┛")
	slot0._state:ScaleTimer()
end

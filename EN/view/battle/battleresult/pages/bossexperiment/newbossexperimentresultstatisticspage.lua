local slot0_0
slot0_0 = class("NewBossExperimentResultStatisticsPage", import("..hpShareActBoss.NewHpShareActBossResultStatisticsPage"))

slot0_0.GetTicketUseCount = function(slot0)
	return 0
end

slot0_0.UpdateTicket = function(slot0, slot1)
	local slot2
	slot0_0.super.UpdateTicket(slot0, slot1)

	slot2 = slot1:Find("playAgain/ticket/checkbox")

	triggerToggle(slot2, false)
	setToggleEnabled(slot2, false)
end

slot0_0.OnPlayAgain = function(slot0, slot1)
	slot0:emit(NewBattleResultMediator.REENTER_STAGE)
end

return slot0_0

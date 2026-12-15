local slot0_0
slot0_0 = class("GuildTechnologyMediator", import("..base.ContextMediator"))
slot0_0.ON_UPGRADE = "GuildTechnologyMediator:ON_UPGRADE"
slot0_0.ON_START = "GuildTechnologyMediator:ON_START"
slot0_0.ON_CANCEL_TECH = "GuildTechnologyMediator:ON_CANCEL_TECH"
slot0_0.ON_OPEN_OFFICE = "GuildTechnologyMediator:ON_OPEN_OFFICE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_OPEN_OFFICE, function ()
		slot0_1:sendNotification(slot0_0.ON_OPEN_OFFICE)
	end)
	slot0_1:bind(slot0_0.ON_CANCEL_TECH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUILD_CANCEL_TECH, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_UPGRADE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUILD_START_TECH, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUILD_START_TECH_TASK, {
			id = slot1
		})
	end)
	slot0_1.viewComponent:setGuild(getProxy(GuildProxy):getData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GuildProxy.GUILD_UPDATED,
		GuildProxy.DONATE_UPDTAE,
		GAME.GUILD_START_TECH_DONE,
		GuildProxy.TECHNOLOGY_START,
		GuildProxy.TECHNOLOGY_STOP,
		GAME.HANDLE_GUILD_AND_PUBLIC_GUILD_TECH_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GuildProxy.GUILD_UPDATED then
		slot0.viewComponent:UpdateGuild(slot3)
	elseif slot2 == GAME.GUILD_START_TECH_DONE then
		slot0.viewComponent:UpdateUpgradeList()
	elseif slot2 == GuildProxy.DONATE_UPDTAE or slot2 == GuildProxy.TECHNOLOGY_START or slot2 == GuildProxy.TECHNOLOGY_STOP then
		slot0.viewComponent:UpdateBreakOutList()
	elseif slot2 == GAME.HANDLE_GUILD_AND_PUBLIC_GUILD_TECH_DONE then
		slot0.viewComponent:UpdateAll()
	end
end

return slot0_0

local slot0_0
slot0_0 = class("PublicGuildMainMediator", import("...base.ContextMediator"))
slot0_0.ON_COMMIT = "PublicGuildMainMediator:ON_COMMIT"
slot0_0.UPGRADE_TECH = "PublicGuildMainMediator:UPGRADE_TECH"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_COMMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PUBLIC_GUILD_COMMIT_DONATE, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.UPGRADE_TECH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PULIC_GUILD_UPGRADE_TECH, {
			id = slot1
		})
	end)
	slot0_1.viewComponent:SetPublicGuild(getProxy(GuildProxy):GetPublicGuild())
	slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PUBLIC_GUILD_COMMIT_DONATE_DONE,
		GAME.PUBLIC_GUILD_REFRESH_DONATE_LIST_DONE,
		PlayerProxy.UPDATED,
		GAME.PULIC_GUILD_UPGRADE_TECH_DONE,
		GAME.GET_PUBLIC_GUILD_USER_DATA_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.PUBLIC_GUILD_COMMIT_DONATE_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		slot0.viewComponent:OnUpdateDonateList()
	elseif slot2 == GAME.PUBLIC_GUILD_REFRESH_DONATE_LIST_DONE then
		slot0.viewComponent:OnUpdateDonateList()
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:OnPlayerUpdate(slot3)
	elseif slot2 == GAME.PULIC_GUILD_UPGRADE_TECH_DONE then
		slot0.viewComponent:OnTechGroupUpdate(slot3.id)
	elseif slot2 == GAME.GET_PUBLIC_GUILD_USER_DATA_DONE then
		slot0.viewComponent:SetPublicGuild(getProxy(GuildProxy):GetPublicGuild())
		slot0.viewComponent:RefreshAll()
	end
end

return slot0_0

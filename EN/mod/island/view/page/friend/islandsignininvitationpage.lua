local slot0_0, slot1_0, slot2_0
slot0_0 = class("IslandSignInInvitationPage", import("...base.IslandBasePage"))
slot1_0 = 1
slot2_0 = 2

slot0_0.getUIName = function(slot0)
	return "IslandSignInInvitationUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot0_1.shareBtn = slot0_1._tf:Find("frame/public")
	slot0_1.onkeyBtn = slot0_1._tf:Find("frame/onkey")
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("frame/close")
	slot0_1.toggles = {
		[slot1_0] = slot0_1._tf:Find("frame/toggles/1"),
		[slot2_0] = slot0_1._tf:Find("frame/toggles/2")
	}
	slot0_1.texts = {
		[slot1_0] = slot0_1._tf:Find("frame/toggles/1/Text"):GetComponent(typeof(Text)),
		[slot2_0] = slot0_1._tf:Find("frame/toggles/2/Text"):GetComponent(typeof(Text))
	}
	slot0_1.names = {
		i18n("island_friend"),
		i18n("island_guild")
	}
	slot0_1._scrollrect = slot0_1._tf:Find("frame/scrollrect"):GetComponent("LScrollRect")

	slot0_1._scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1._scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	setText(slot0_1._tf:Find("frame/public/Text"), i18n("island_public_invitation"))
	setText(slot0_1._tf:Find("frame/onkey/Text"), i18n("island_onekey_invitation"))
end

slot0_0.OnInit = function(slot0_1)
	local slot5, slot4_1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shareBtn, function ()
		slot0_1:DoShare()
	end, SFX_PANEL)

	slot4_1 = function()
		slot0_1:OnOneKey()
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.onkeyBtn, slot4_1, slot5)

	slot0_1.cards = {}

	for slot4_1, slot5 in pairs(slot0_1.toggles) do
		local slot6_1, slot7_1
		slot6_1 = slot0_1.texts[slot4_1]
		slot7_1 = slot0_1.names[slot4_1]

		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end

			slot6_1.text = slot0 and setColorStr(slot7_1, "#FEFEFE") or setColorStr(slot7_1, "#6B6E75")
		end, SFX_PANEL)

		slot6_1.text = setColorStr(slot7_1, "#6B6E75")
	end
end

slot0_0.DoShare = function(slot0)
	if slot0:GetIsland():GetAccessAgency():HasOpenFlag(IslandConst.OPEN_SIGNIN) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_public_invitation_1"))

		return
	end

	slot0:emit(IslandMediator.SHARE_SIGNIN)
end

slot0_0.OnOneKey = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.displays) do
		table.insert(slot1, slot6.id)
	end

	slot0:emit(IslandMediator.SIGN_IN_INVITATION, slot1)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SIGN_IN_INVITATION_DONE, slot0.OnInvitation)
	slot0:AddListener(GAME.ISLAND_SIGN_SHARE_SIGNIN_DONE, slot0.OnShare)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SIGN_IN_INVITATION_DONE, slot0.OnInvitation)
	slot0:RemoveListener(GAME.ISLAND_SIGN_SHARE_SIGNIN_DONE, slot0.OnShare)
end

slot0_0.OnInvitation = function(slot0)
	slot0:FlushList()
end

slot0_0.OnShare = function(slot0)
end

slot0_0.GetDisplayData = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}

	if slot1 == slot1_0 then
		slot2 = getProxy(FriendProxy):getAllFriends()
	elseif slot1 == slot2_0 then
		slot3 = getProxy(GuildProxy):getRawData()
		slot2 = slot3 and slot3:getSortMemberWithoutSelf() or {}
	end

	return slot2
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0.pageIndex = slot1

	slot0:FlushList()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandSignInInvitationCard.New(slot1)

	onButton(slot0_1, slot2_1.btn, function ()
		slot0_1:DoInvitation(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.DoInvitation = function(slot0, slot1)
	slot0:emit(IslandMediator.SIGN_IN_INVITATION, {
		slot1.player.id
	})
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot5 = slot0.displays[slot1 + 1]

	slot3:Update(slot5, slot0:GetIsland():GetSignInAgency():IsInvited(slot5.id))
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	triggerToggle(slot0.toggles[slot1_0], true)
end

slot0_0.FlushList = function(slot0)
	slot0.displays = slot0:GetDisplayData(slot0.pageIndex)

	slot0._scrollrect:SetTotalCount(#slot0.displays)
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0._scrollrect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

return slot0_0

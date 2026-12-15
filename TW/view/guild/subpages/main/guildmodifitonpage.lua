slot0 = class("GuildModiftionPage", import("...base.GuildBasePage"))

slot0.getTargetUI = function(slot0)
	return "GuildModiftionBluePage", "GuildModiftionRedPage"
end

slot0.OnLoaded = function(slot0)
	slot0.nameInput = findTF(slot0._tf, "frame/name_bg/input"):GetComponent(typeof(InputField))
	slot0.factionBLHXToggle = findTF(slot0._tf, "frame/policy_container/faction/blhx")
	slot0.factionCSZZToggle = findTF(slot0._tf, "frame/policy_container/faction/cszz")
	slot0.policyRELAXToggle = findTF(slot0._tf, "frame/policy_container/policy/relax")
	slot0.policyPOWERToggle = findTF(slot0._tf, "frame/policy_container/policy/power")
	slot0.manifestoInput = findTF(slot0._tf, "frame/policy_container/input_frame/input"):GetComponent(typeof(InputField))
	slot0.confirmBtn = findTF(slot0._tf, "frame/confirm_btn")
	slot0.cancelBtn = findTF(slot0._tf, "frame/cancel_btn")
	slot0.quitBtn = findTF(slot0._tf, "frame/quit_btn")
	slot0.dissolveBtn = findTF(slot0._tf, "frame/dissolve_btn")
	slot0.factionMask = findTF(slot0._tf, "frame/policy_container/faction/mask")
	slot0.costTF = findTF(slot0._tf, "frame/confirm_btn/print_container/Text"):GetComponent(typeof(Text))
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot0_1.costTF.text = 0
	slot1 = slot0_1._tf
	slot0_1.modifyBackBG = slot1:Find("bg_decorations")

	setActive(slot0_1._tf, false)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.dissolveBtn, function ()
		local slot0
		if slot0_1.guildVO then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("guild_tip_dissolve"),
				onYes = function ()
					slot0_1:emit(GuildMainMediator.DISSOLVE, slot0_1.guildVO.id)
				end
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.quitBtn, function ()
		seriesAsync({
			function (slot0)
				slot0_1:DealQuit(slot0)
			end
		}, function ()
			slot0_1:emit(GuildMainMediator.QUIT, slot0_1.guildVO.id)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.modifyBackBG, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot1, slot2, slot4, slot0_2, slot3_2
		slot0_2 = Clone(slot0_1.guildVO)
		slot1 = slot0_1.nameInput.text
		slot2 = slot0_1.manifestoInput.text

		if not slot1 or slot1 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_noname"))

			return
		end

		if not nameValidityCheck(slot1, 0, 20, {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"err_name_existOtherChar"
		}) then
			return
		end

		if slot1 ~= slot0_1.guildVO:getName() and getProxy(PlayerProxy):getData():getTotalGem() < pg.gameset.modify_guild_cost.key_value then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_rmb"))

			return
		end

		if not slot2 or slot2 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_nomanifesto"))

			return
		end

		slot0_2:setName(slot1)
		slot0_2:setPolicy(slot0_1.policy)
		slot0_2:setFaction(slot0_1.faction)
		slot0_2:setManifesto(slot2)

		slot3_2 = function()
			if slot0_2:getPolicy() ~= slot0_1.guildVO:getPolicy() then
				slot0_1:emit(GuildMainMediator.MODIFY, 3, slot0_2:getPolicy(), "")
			end

			if slot0_2:getManifesto() ~= slot0_1.guildVO:getManifesto() then
				slot0_1:emit(GuildMainMediator.MODIFY, 4, 0, slot0_2:getManifesto())
			end

			if slot0_2:getName() ~= slot0_1.guildVO:getName() then
				slot0_1:emit(GuildMainMediator.MODIFY, 1, 0, slot0_2:getName())
			end

			slot0_1:Hide()
		end

		if slot0_2:getFaction() ~= slot0_1.guildVO:getFaction() then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("guild_faction_change_tip"),
				onYes = function ()
					slot3_2()
					slot0_1:emit(GuildMainMediator.MODIFY, 2, slot0_2:getFaction(), "")
				end
			})
		else
			slot3_2()
		end
	end, SFX_CONFIRM)

	slot1 = function(slot0_2)
		onInputChanged(slot0_1, slot0_2, function ()
			local slot1, slot2
			slot1, slot2 = wordVer(getInputText(slot0_2), {
				isReplace = true
			})

			if slot1 > 0 then
				setInputText(slot0_2, slot2)
			end

			if getInputText(slot0_1.nameInput) ~= slot0_1.guildVO:getName() then
				setText(slot0_1.costTF, pg.gameset.modify_guild_cost.key_value)
			else
				setText(slot0_1.costTF, 0)
			end
		end)
	end

	slot1(slot0_1.nameInput)
	slot1(slot0_1.manifestoInput)
end

slot0.DealQuit = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot8
	slot2 = slot0.guildVO:GetActiveEvent()

	if not slot2 or slot2 and not slot2:IsParticipant() then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("guild_tip_quit"),
			onYes = slot1
		})
	else
		slot4 = slot2:GetMaxJoinCnt()
		slot5 = slot4 - slot2:GetJoinCnt() + slot2:GetExtraJoinCnt()
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			content = i18n("guild_tip_quit_operation", string.format("<color=%s>%d</color>/%d", slot5 <= 0 and COLOR_RED or COLOR_WHITE, slot5, slot4)),
			onYes = slot1
		})
	end
end

slot0.DealBattleReportAward = function(slot0_1, slot1_1)
	local slot4, slot2_1
	slot2_1 = getProxy(GuildProxy):GetCanGetReports()

	if #slot2_1 == 0 then
		slot1_1()

		return
	end

	slot4 = pg.MsgboxMgr.GetInstance()

	slot4:ShowMsgBox({
		content = i18n("guild_exist_report_award_when_exit"),
		onYes = function ()
			pg.m02:sendNotification(GAME.SUBMIT_GUILD_REPORT, {
				ids = slot2_1,
				callback = slot1_1
			})
		end,
		onNo = function ()
			slot0_1:emit(GuildMainMediator.QUIT, slot0_1.guildVO.id)
		end
	})
end

slot0.Show = function(slot0_1, slot1, slot2)
	local slot3, slot5
	slot0_1.guildVO = slot1
	slot0_1.playerVO = slot2

	setActive(slot0_1._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	slot0_1._tf:SetAsLastSibling()

	slot0_1.isShowModify = true
	slot0_1.nameInput.text = slot0_1.guildVO:getName()
	slot0_1.manifestoInput.text = slot0_1.guildVO.manifesto
	slot3 = slot0_1.guildVO:getDutyByMemberId(slot0_1.playerVO.id) == GuildConst.DUTY_COMMANDER
	slot0_1.nameInput.interactable = slot3
	slot0_1.manifestoInput.interactable = slot3

	setActive(slot0_1.confirmBtn, slot3)
	setActive(slot0_1.cancelBtn, slot3)
	setActive(slot0_1.factionMask, slot0_1.guildVO:inChangefactionTime())

	if slot0_1.guildVO:inChangefactionTime() then
		setText(slot0_1.factionMask:Find("timer_container/Text"), slot0_1.guildVO:changeFactionLeftTime())
	end

	slot5 = slot0_1.guildVO
	slot0_1.faction = slot5:getFaction()

	onToggle(slot0_1, slot0_1.factionBLHXToggle, function (slot0)
		if slot0 then
			slot0_1.faction = GuildConst.FACTION_TYPE_BLHX
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.factionCSZZToggle, function (slot0)
		if slot0 then
			slot0_1.faction = GuildConst.FACTION_TYPE_CSZZ
		end
	end, SFX_PANEL)

	slot5 = slot0_1.guildVO
	slot0_1.policy = slot5:getPolicy()

	onToggle(slot0_1, slot0_1.policyRELAXToggle, function (slot0)
		if slot0 then
			slot0_1.policy = GuildConst.POLICY_TYPE_RELAXATION
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.policyPOWERToggle, function (slot0)
		if slot0 then
			slot0_1.policy = GuildConst.POLICY_TYPE_POWER
		end
	end, SFX_PANEL)

	if slot0_1.faction == GuildConst.FACTION_TYPE_BLHX then
		triggerToggle(slot0_1.factionBLHXToggle, true)
	elseif slot0_1.faction == GuildConst.FACTION_TYPE_CSZZ then
		triggerToggle(slot0_1.factionCSZZToggle, true)
	end

	if slot0_1.policy == GuildConst.POLICY_TYPE_RELAXATION then
		triggerToggle(slot0_1.policyRELAXToggle, true)
	elseif slot0_1.policy == GuildConst.POLICY_TYPE_POWER then
		triggerToggle(slot0_1.policyPOWERToggle, true)
	end

	slot0_1.policyPOWERToggle:GetComponent(typeof(Toggle)).interactable = slot3
	slot0_1.policyRELAXToggle:GetComponent(typeof(Toggle)).interactable = slot3
	slot0_1.factionCSZZToggle:GetComponent(typeof(Toggle)).interactable = slot3
	slot0_1.factionBLHXToggle:GetComponent(typeof(Toggle)).interactable = slot3
	slot5 = slot0_1.guildVO:getDutyByMemberId(slot0_1.playerVO.id)

	setActive(slot0_1.quitBtn, slot5 ~= GuildConst.DUTY_COMMANDER)
	setActive(slot0_1.dissolveBtn, slot5 == GuildConst.DUTY_COMMANDER)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0

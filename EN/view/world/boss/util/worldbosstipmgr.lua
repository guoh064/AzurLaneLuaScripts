local slot0, slot4, slot1_0, slot2_0, slot3_0
pg = pg or {}
pg.WorldBossTipMgr = singletonClass("WorldBossTipMgr")
slot0 = pg.WorldBossTipMgr
slot1_0 = true
slot2_0 = false
slot3_0 = {
	"LevelMediator2",
	"WorldMediator",
	"WorldBossMediator"
}

slot0.Init = function(slot0_1, slot1_1)
	slot0_1.isInit = true
	slot0_1.list = {}

	LoadAnyAsync("ui/WorldBossTipUI", "", typeof(GameObject), function (slot0)
		slot0_1._go = slot0
		slot0_1._tf = tf(slot0)

		setActive(slot0_1._go, true)

		slot0_1.tipTF = slot0_1._tf:Find("BG")
		slot0_1.tipTFCG = slot0_1.tipTF:GetComponent(typeof(CanvasGroup))
		slot0_1.scrollText = slot0_1.tipTF:Find("Text"):GetComponent("ScrollText")

		setParent(slot0_1._tf, GameObject.Find("OverlayCamera/Overlay/UIOverlay").transform)

		slot0_1.richText = slot0_1.tipTF:Find("Text"):GetComponent("RichText")

		setActive(slot0_1.tipTF, false)

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.Show = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9
	if slot2_0 then
		slot2 = function()
			if slot0_1:IsEnable(slot1_1:GetType()) then
				table.insert(slot0_1.list, slot1_1)

				if #slot0_1.list == 1 then
					slot0_1:Start()
				end
			else
				print("Message intercepted")
			end
		end

		if not slot0_1.isInit then
			slot0_1:Init(slot2)
		else
			slot2()
		end
	end

	if slot1_0 and slot0_1:IsEnableNotify(slot1_1:GetType()) then
		slot2 = slot1_1:GetRoleName()
		slot3 = slot1_1:GetType()
		slot4, slot5 = nil

		if WorldBoss.SUPPORT_TYPE_FRIEND == slot3 then
			slot4 = ChatConst.ChannelFriend
			slot5 = i18n("world_word_friend")
		elseif WorldBoss.SUPPORT_TYPE_GUILD == slot3 then
			slot4 = ChatConst.ChannelGuild
			slot5 = i18n("world_word_guild_member")
		else
			slot4 = ChatConst.ChannelWorldBoss
			slot5 = i18n("world_word_guild_player")
		end

		assert(slot4)

		slot7 = getProxy(PlayerProxy):getData()

		print(slot4, slot5)

		slot8 = {
			id = 4,
			timestamp = pg.TimeMgr.GetInstance():GetServerTime()
		}
		slot9 = {
			isDeath = false,
			supportType = slot5,
			playerName = slot2,
			bossName = slot1_1.config.name,
			level = slot1_1.level,
			wordBossId = slot1_1.id,
			lastTime = slot1_1.lastTime,
			wordBossConfigId = slot1_1.configId
		}
		slot8.args = slot9
		slot8.player = slot1_1:GetPlayer() or slot7
		slot8.uniqueId = slot1_1.id .. "_" .. slot1_1.lastTime

		if slot4 == ChatConst.ChannelGuild then
			slot0_1:AddGuildMsg(slot4, slot8)
		else
			getProxy(ChatProxy):addNewMsg(ChatMsg.New(slot4, slot8))
		end
	end
end

slot0.AddGuildMsg = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = getProxy(GuildProxy):getRawData()

	if not slot3 then
		return
	end

	slot4 = slot3:getMemberById(slot2.player.id)

	if not slot4 then
		return
	end

	slot2.player = slot4

	getProxy(GuildProxy):AddNewMsg(ChatMsg.New(slot1, slot2))
end

slot0.IsEnableNotify = function(slot0, slot1)
	return true
end

slot0.IsEnable = function(slot0, slot1)
	local slot4
	slot4 = (function ()
		local slot1_2
		slot1_2 = getProxy(ContextProxy):getCurrentContext()

		return _.any(slot3_0, function (slot0)
			return slot1_2.mediator.__cname == slot0
		end)
	end)()

	return slot0:IsEnableNotify(slot1) and slot4
end

slot0.Start = function(slot0)
	if #slot0.list > 0 then
		slot0:AddTimer()
	end
end

slot0.BuildClickableTxt = function(slot0, slot1)
	return string.format("<material=underline c=#FFFFFF h=1 event=onClick args=" .. slot1.id .. ">%s</material>", slot1:BuildTipText())
end

slot0.AddTimer = function(slot0_1)
	slot0_1:RemoveTimer()
	setActive(slot0_1.tipTF, true)
	slot0_1.scrollText:SetText(slot0_1:BuildClickableTxt(slot0_1.list[1]))
	LeanTween.value(go(slot0_1.tipTF), 1, 0, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.tipTFCG.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		setActive(slot0_1.tipTF, false)
		slot0_1.scrollText:SetText("")

		slot0_1.tipTFCG.alpha = 1

		table.remove(slot0_1.list, 1)
		slot0_1:Start()
	end)):setDelay(4)
end

slot4 = function(slot0, slot1_1)
	local slot2
	if not slot0 or #slot0 == 0 then
		return
	end

	slot2 = _.detect(slot0, function (slot0)
		return slot0.id == tonumber(slot1_1)
	end)

	if not slot2 or slot2:isDeath() then
		return
	end

	return true
end

slot0.OnClick = function(slot0, slot1, slot2_1, slot3_1, slot4_1)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot15, slot17
	slot5 = nowWorld()

	if not slot5 or not slot5:IsActivate() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_unactivated"))

		return
	end

	slot6 = slot5:GetBossProxy()

	if not slot6 then
		return
	end

	slot7 = function(slot0)
		local slot4, slot1_2, slot2_2, slot3_2
		slot1_2 = getProxy(ContextProxy)
		slot2_2 = slot1_2:getCurrentContext()

		slot3_2 = function()
			pg.m02:sendNotification(GAME.CHECK_WORLD_BOSS_STATE, {
				bossId = tonumber(slot2_1),
				time = slot3_1,
				callback = function ()
					slot2_2 = slot1_2:getCurrentContext()

					if slot2_2:getContextByMediator(CombatLoadMediator) then
						return
					end

					if slot2_2.mediator.__cname == "WorldBossMediator" then
						return
					end

					pg.m02:sendNotification(GAME.GO_WORLD_BOSS_SCENE)
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLDBOSS, {
						worldBossId = tonumber(slot2_1)
					})
				end,
				failedCallback = slot4_1
			})
		end

		if slot2_2.mediator.__cname == "BattleMediator" then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("world_joint_exit_battle_tip"),
				onYes = function ()
					pg.m02:sendNotification(GAME.QUIT_BATTLE)
					slot3_2()
				end
			})
		else
			slot3_2()
		end
	end

	if slot6.isSetup then
		slot8 = slot6:GetBossById(tonumber(slot2_1))

		if not slot8 or slot8:isDeath() then
			slot9 = getProxy(ChatProxy)
			slot10 = slot8 and slot8.lastTime
			slot10 = slot10 or "0"
			slot15 = slot10

			for slot15, slot16 in ipairs(slot9:GetMessagesByUniqueId(tonumber(slot2_1) .. "_" .. slot15)) do
				slot16.args.isDeath = true

				slot9:UpdateMsg(slot16)
			end

			slot12 = getProxy(GuildProxy)
			slot17 = slot10

			for slot17, slot18 in ipairs(slot12:GetMessagesByUniqueId(tonumber(slot2_1) .. "_" .. slot17)) do
				slot18.args.isDeath = true

				slot12:UpdateMsg(slot18)
			end

			slot4_1()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))

			return
		end

		slot7()
	end
end

slot0.RemoveTimer = function(slot0)
	if LeanTween.isTweening(go(slot0.tipTF)) then
		LeanTween.cancel(go(slot0.tipTF))
	end
end

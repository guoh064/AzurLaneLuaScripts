local slot0, slot1_0
slot0 = class("RacePage", import("...base.BaseActivityPage"))
slot1_0 = 58

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.help = slot0.bg:Find("help")
	slot0.goBtn = slot0.bg:Find("go_btn")
	slot0.ticketStat = slot0.bg:Find("ticket_static")
	slot0.ticketNum = slot0.bg:Find("ticket_num")
	slot0.costTf = slot0.bg:Find("cost")
	slot0.progressBar = slot0.bg:Find("progress_bar")
	slot0.progressTpl = slot0.bg:Find("progress_tpl")
	slot0.progressContainer = slot0.bg:Find("progress")
	slot0.progressList = UIItemList.New(slot0.progressContainer, slot0.progressTpl)
	slot0.rankBtn = slot0.bg:Find("rank_btn")
	slot0.rankPanel = slot0.bg:Find("rank_panel")
	slot0.rankBlank = slot0.bg:Find("rank_panel/static/blank_img")
	slot0.rankSelf = slot0.bg:Find("rank_panel/self")
	slot0.rankContainer = slot0.bg:Find("rank_panel/list_panel/view_content/list")
	slot0.rankTpl = slot0.bg:Find("rank_panel/list_panel/view_content/tpl")
	slot0.rankMask = slot0.bg:Find("rank_panel/mask")

	slot0:hideRankPanel()
end

slot0.OnDataSetting = function(slot0)
	local slot2
	slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot0.activity:getConfig("config_id"))
	slot1_0 = slot0.activity:getConfig("config_client").gameid and slot1_0
	slot0.is_ranking = pg.mini_game[slot1_0].is_ranking == 1
	slot0.needCount = slot2:getConfig("reward_need")
	slot0.leftCount = slot2.count
	slot0.playedCount = slot2.usedtime
	slot0.curDay = slot0.leftCount + slot0.playedCount
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = getProxy(MiniGameProxy)

	if slot1:CanFetchRank(slot1_0) then
		pg.m02:sendNotification(GAME.MINI_GAME_FRIEND_RANK, {
			id = slot1_0,
			callback = function (...)
				slot0_1:updateRankTf(...)
			end
		})
	else
		slot0_1:updateRankTf(slot1:GetRank(slot1_0))
	end

	setActive(slot0_1.rankBtn, slot0_1.is_ranking)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		local slot0
		slot0 = isActive(slot0_1.rankPanel)

		setActive(slot0_1.rankPanel, not slot0)

		if not slot0 then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = getProxy(MiniGameProxy):GetHubByHubId(slot0_1.activity:getConfig("config_id")).id,
				cmd = MiniGameOPCommand.CMD_SPECIAL_TRACK,
				args1 = {
					slot1_0,
					103
				}
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankMask, function ()
		slot0_1:hideRankPanel()
	end, SFX_PANEL)
	slot0_1.progressList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			local slot5_2
			slot3 = slot2:Find("item_mask/item")
			slot4 = pg.mini_game[slot1_0].simple_config_data.drop[slot1 + 1]
			slot5_2 = {
				type = slot4[1],
				id = slot4[2],
				count = slot4[3]
			}

			updateDrop(slot3, slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setText(slot2:Find("text"), slot1 + 1)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("item_mask/got"), slot1 < slot0_1.playedCount)
			setActive(slot2:Find("got_sequence"), slot1 < slot0_1.playedCount)
		end
	end)
	slot0_1.progressList:align(slot0_1.needCount)
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.help, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.racing_minigame_help.tip
		})
	end, SFX_PANEL)
	setText(slot0_1.costTf:Find("cost_static"), i18n("racing_cost"))
	setText(slot0_1.rankPanel:Find("static/top_text"), i18n("racing_rank_top_text"))
	setText(slot0_1.rankPanel:Find("static/half_h_static"), i18n("racing_rank_half_h"))
	setText(slot0_1.rankBlank:Find("text"), i18n("racing_rank_no_data"))
end

slot0.OnUpdateFlush = function(slot0)
	setActive(slot0.ticketStat, slot0.leftCount ~= 0)
	setText(slot0.ticketNum, slot0.leftCount)
	setText(slot0.costTf, slot0.playedCount)
	setSlider(slot0.progressBar, 0, 1, slot0.playedCount / slot0.needCount)
end

slot0.updateRankTf = function(slot0_1, slot1_1)
	local slot2_1, slot4_1
	slot2_1 = getProxy(FriendProxy)
	slot4_1 = getProxy(PlayerProxy):getData()
	slot1_1 = underscore.filter(slot1_1, function (slot0)
		return slot2_1:isFriend(slot0.player_id) or slot0.player_id == slot4_1.id
	end)

	setActive(slot0_1.rankPanel:Find("list_panel/scroll_bar/handle"), #slot1_1 > 5)

	if #slot1_1 == 0 then
		setActive(slot0_1.rankBlank, true)
		slot0_1:updateRankSelfTf(#slot1_1)

		return
	end

	setActive(slot0_1.rankBlank, false)
	UIItemList.StaticAlign(slot0_1.rankContainer, slot0_1.rankTpl, #slot1_1, function (slot0, slot1, slot2)
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		setText(slot2:Find("name"), slot1_1[slot1 + 1].name)
		setText(slot2:Find("score"), slot0_1:getScoreString(slot1_1[slot1 + 1].score))
		slot0_1:updateRankPosTf(slot2:Find("position"), slot1_1[slot1 + 1].position)
		slot0_1:updateRankFaceTf(slot2:Find("face"), slot1_1[slot1 + 1].display, slot1_1[slot1 + 1].position)
	end)
	slot0_1:updateRankSelfTf(#slot1_1, underscore.detect(slot1_1, function (slot0)
		return slot0.player_id == slot4_1.id
	end))
end

slot0.updateRankPosTf = function(slot0, slot1, slot2)
	setActive(slot1:Find("img1"), slot2 == 1)
	setActive(slot1:Find("img2"), slot2 == 2)
	setActive(slot1:Find("img3"), slot2 == 3)
	setActive(slot1:Find("text"), slot2 > 3 or slot2 == 0)

	if slot2 > 3 then
		setText(slot1:Find("text"), slot2)
	end

	if slot2 == 0 then
		setText(slot1:Find("text"), "--")
	end
end

slot0.updateRankFaceTf = function(slot0, slot1_1, slot2, slot3)
	local slot4, slot5
	if slot3 then
		setActive(slot1_1:Find("frame1"), slot3 == 1)
		setActive(slot1_1:Find("frame2"), slot3 == 2)
		setActive(slot1_1:Find("frame3"), slot3 == 3)
		setActive(slot1_1:Find("frame4"), slot3 > 3)
	end

	slot4 = pg.ship_data_statistics[slot2.icon]
	slot5 = Ship.New({
		configId = slot2.icon,
		skin_id = slot2.skinId,
		propose = slot2.proposeTime
	})

	LoadSpriteAsync("qicon/" .. slot5:getPainting(), "", function (slot0)
		slot1_1:Find("mask/icon"):GetComponent(typeof(Image)).sprite = slot0
	end)
end

slot0.updateRankSelfTf = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot7
	slot4 = getProxy(PlayerProxy):getData()
	slot5 = getProxy(BayProxy):getShipById(slot4.character)
	slot6 = getProxy(MiniGameProxy)
	slot7 = {
		position = slot2 and slot2.position or 0,
		id = slot4.id,
		name = slot4.name,
		score = slot6:GetHighScore(slot1_0),
		display = {
			icon = slot5:getConfig("id"),
			skinId = slot5:getSkinId(),
			proposeTime = slot5.proposeTime
		}
	}

	setText(slot0.rankSelf:Find("name"), slot7.name)
	setText(slot0.rankSelf:Find("score"), slot0:getScoreString(slot7.score))
	slot0:updateRankPosTf(slot0.rankSelf:Find("position"), slot7.position)
	slot0:updateRankFaceTf(slot0.rankSelf:Find("face"), slot7.display, nil)
	setActive(slot0.rankSelf, true)
end

slot0.showRankPanel = function(slot0)
	setActive(slot0.rankPanel, true)
end

slot0.hideRankPanel = function(slot0)
	setActive(slot0.rankPanel, false)
end

slot0.getScoreString = function(slot0, slot1)
	return string.format("%.2fM", (slot1 or 0) / 100)
end

return slot0

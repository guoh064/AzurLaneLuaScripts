local slot0_0
slot0_0 = class("LaunchBallGameMenuUI")
slot0_0.player_item = {
	{
		id = 1,
		name = "Hatsuduki",
		skill_1_desc = "launch_ball_hatsuduki_skill_1_desc",
		skill_2_desc = "launch_ball_hatsuduki_skill_2_desc",
		skill_1 = "launch_ball_hatsuduki_skill_1",
		skill_2 = "launch_ball_hatsuduki_skill_2"
	},
	{
		id = 2,
		name = "Shinano",
		skill_1_desc = "launch_ball_shinano_skill_1_desc",
		skill_2_desc = "launch_ball_shinano_skill_2_desc",
		skill_1 = "launch_ball_shinano_skill_1",
		skill_2 = "launch_ball_shinano_skill_2"
	},
	{
		id = 3,
		name = "Yura",
		skill_1_desc = "launch_ball_yura_skill_1_desc",
		skill_2_desc = "launch_ball_yura_skill_2_desc",
		skill_1 = "launch_ball_yura_skill_1",
		skill_2 = "launch_ball_yura_skill_2"
	},
	{
		id = 4,
		name = "Shimakaze",
		skill_1_desc = "launch_ball_shimakaze_skill_1_desc",
		skill_2_desc = "launch_ball_shimakaze_skill_2_desc",
		skill_1 = "launch_ball_shimakaze_skill_1",
		skill_2 = "launch_ball_shimakaze_skill_2"
	}
}
slot0_0.skill_detail_desc = "launch_ball_skill_desc"

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot3, slot7, slot9, slot10, slot12, slot8_1
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1.menuUI = findTF(slot0_1._tf, "ui/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = LaunchBallGameVo.total_times
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}

	onButton(slot0_1._event, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1._event:emit(BeachGuardGameView.CLOSE_GAME)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "btnRule"), function ()
		slot0_1._event:emit(BeachGuardGameView.SHOW_RULE)
	end, SFX_CANCEL)

	slot0_1.btnStart = findTF(slot0_1.menuUI, "btnStart")
	slot7 = SFX_CANCEL

	onButton(slot0_1._event, findTF(slot0_1.menuUI, "btnStart"), function ()
		if slot0_1.playerId == nil then
			return
		end

		slot0_1._event:emit(BeachGuardGameView.READY_START)
	end, slot7)

	slot3 = findTF(slot0_1.menuUI, "tplBattleItem")

	for slot7 = 1, 7 do
		slot8_1 = tf(instantiate(slot3))
		slot8_1.name = "battleItem_" .. slot7

		setParent(slot8_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))

		slot9 = slot7
		slot10 = findTF(slot8_1, "icon")

		onButton(slot0_1._event, slot10, function ()
		end, SFX_PANEL)
		table.insert(slot0_1.dropItems, slot10)
		setActive(slot8_1, true)
		table.insert(slot0_1.battleItems, slot8_1)
	end

	slot0_1.players = {}

	for slot7 = 1, #slot0_0.player_item do
		local slot11_1
		slot8_1 = slot0_0.player_item[slot7]
		slot9 = findTF(slot0_1.menuUI, "player/" .. slot8_1.name)
		slot10 = LaunchBallActivityMgr.GetPlayerZhuanshuIndex(slot8_1.id)
		slot11_1 = false
		slot11_1 = (not slot10 or LaunchBallActivityMgr.CheckZhuanShuAble(ActivityConst.MINIGAME_ZUMA, slot10)) and true

		if LaunchBallGameVo.game_room_flag then
			slot11_1 = true
		end

		setActive(findTF(slot9, "ad/mask"), not slot11_1)
		setScrollText(findTF(slot9, "ad/skillPanel/skill1/text"), i18n(slot8_1.skill_1))
		setScrollText(findTF(slot9, "ad/skillPanel/skill2/text"), i18n(slot8_1.skill_2))
		setText(findTF(slot9, "ad/skillPanel/detail/img"), i18n(slot0_0.skill_detail_desc))

		slot12 = GetComponent(findTF(slot9, "ad/icon"), typeof(Animator))

		onButton(slot0_1._event, findTF(slot9, "ad/click"), function ()
			if not slot11_1 then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ZUMA_PT_SHOP)

				return
			end

			if slot0_1.playerId == slot8_1.id then
				slot0_1:selectPlayer(nil)
			else
				slot0_1:selectPlayer(slot8_1.id)
			end
		end, SFX_CONFIRM)
		onButton(slot0_1._event, findTF(slot9, "ad/skillPanel"), function ()
			slot0_1:showSkillPanel(slot8_1)
			setActive(slot0_1.skillDetailPanel, true)
		end, SFX_CONFIRM)
		table.insert(slot0_1.players, {
			tf = slot9,
			data = slot8_1,
			anim = slot12
		})
	end

	slot0_1.skillDetailPanel = findTF(slot0_1.menuUI, "skillDetail")

	setActive(slot0_1.skillDetailPanel, false)
	onButton(slot0_1._event, findTF(slot0_1.skillDetailPanel, "ad"), function ()
		setActive(slot0_1.skillDetailPanel, false)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.skillDetailPanel, "ad/btnOk"), function ()
		setActive(slot0_1.skillDetailPanel, false)
	end, SFX_CANCEL)

	slot0_1.selectMask = findTF(slot0_1.menuUI, "selectMask")

	setText(findTF(slot0_1.menuUI, "select"), i18n(LaunchBallGameVo.launchball_minigame_select))
	setText(findTF(slot0_1.menuUI, "selectMask/unSelect"), i18n(LaunchBallGameVo.launchball_minigame_un_select))
	slot0_1:selectPlayer(nil)
end

slot0_0.selectPlayer = function(slot0, slot1)
	for slot5 = 1, #slot0.players do
		if slot0.players[slot5].data.id == slot1 then
			setActive(findTF(slot0.players[slot5].tf, "ad/select"), true)
			slot0.players[slot5].anim:Play("Attack")
		else
			setActive(findTF(slot0.players[slot5].tf, "ad/select"), false)
			slot0.players[slot5].anim:Play("Idle")
		end
	end

	slot0.playerId = slot1

	LaunchBallGameVo.SetPlayer(slot0.playerId)

	if slot0.playerId == nil then
		setActive(slot0.btnStart, false)
		setActive(slot0.selectMask, false)
		setActive(findTF(slot0.menuUI, "select"), true)
	else
		setActive(slot0.btnStart, true)
		setActive(slot0.selectMask, true)
		setActive(findTF(slot0.menuUI, "select"), false)
	end
end

slot0_0.showSkillPanel = function(slot0, slot1)
	local slot2, slot4
	slot2 = i18n(slot1.skill_1)
	slot3 = i18n(slot1.skill_1_desc)
	slot4 = i18n(slot1.skill_2)
	slot5 = i18n(slot1.skill_2_desc)

	if slot2 then
		setText(findTF(slot0.skillDetailPanel, "ad/skill1Bg/skill1Name"), slot2)
		setText(findTF(slot0.skillDetailPanel, "ad/skill1Desc"), slot3)
		setActive(findTF(slot0.skillDetailPanel, "ad/skill1Desc"), true)
		setActive(findTF(slot0.skillDetailPanel, "ad/skill1Bg"), true)
	else
		setActive(findTF(slot0.skillDetailPanel, "ad/skill1Desc"), false)
		setActive(findTF(slot0.skillDetailPanel, "ad/skill1Bg"), false)
	end

	if slot4 then
		setText(findTF(slot0.skillDetailPanel, "ad/skill2Bg/skill2Name"), slot4)
		setText(findTF(slot0.skillDetailPanel, "ad/skill2Desc"), slot5)
		setActive(findTF(slot0.skillDetailPanel, "ad/skill2Desc"), true)
		setActive(findTF(slot0.skillDetailPanel, "ad/skill2Bg"), true)
	else
		setActive(findTF(slot0.skillDetailPanel, "ad/skill2Desc"), false)
		setActive(findTF(slot0.skillDetailPanel, "ad/skill2Bg"), false)
	end
end

slot0_0.show = function(slot0, slot1)
	setActive(slot0.menuUI, slot1)
end

slot0_0.update = function(slot0, slot1)
	local slot2, slot3, slot5
	slot0.mgHubData = slot1
	slot2 = slot0:getGameUsedTimes(slot1)
	slot3 = slot0:getGameTimes(slot1)

	for slot7 = 1, #slot0.battleItems do
		setActive(findTF(slot0.battleItems[slot7], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot7], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot7], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot7], "state_current"), false)

		if slot7 <= slot2 then
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_clear/icon"))
			setActive(slot0.dropItems[slot7], true)
			setActive(findTF(slot0.battleItems[slot7], "state_clear"), true)
		elseif slot7 == slot2 + 1 and slot3 >= 1 then
			setActive(findTF(slot0.battleItems[slot7], "state_current"), true)
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_current/icon"))
			setActive(slot0.dropItems[slot7], true)
		elseif slot2 < slot7 and slot7 <= slot2 + slot3 then
			setActive(findTF(slot0.battleItems[slot7], "state_open"), true)
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_open/icon"))
			setActive(slot0.dropItems[slot7], true)
		else
			setActive(findTF(slot0.battleItems[slot7], "state_closed"), true)
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_closed/icon"))
			setActive(slot0.dropItems[slot7], true)
		end
	end

	slot5 = 1 - (slot2 - 3 < 0 and 0 or slot2 - 3) / (slot0.totalTimes - 4)

	if slot5 > 1 then
		slot5 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot5)
	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot3 > 0)
end

slot0_0.CheckGet = function(slot0)
	local slot1, slot2
	slot1 = slot0.mgHubData

	setActive(findTF(slot0.menuUI, "got"), false)

	slot2 = slot0:getUltimate(slot1)

	if slot2 and slot2 ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot2 == 0 then
		if slot0:getGameUsedTimes(slot1) < LaunchBallGameVo.total_times then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0_0.getGameTimes = function(slot0, slot1)
	return slot1.count
end

slot0_0.getGameUsedTimes = function(slot0, slot1)
	return slot1.usedtime
end

slot0_0.getUltimate = function(slot0, slot1)
	return slot1.ultimate
end

return slot0_0

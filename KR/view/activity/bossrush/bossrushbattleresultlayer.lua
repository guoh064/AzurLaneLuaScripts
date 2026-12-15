local slot0_0, slot1_0, slot2_0
slot0_0 = class("BossRushBattleResultLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BattleResultBossRushUI"
end

slot0_0.getGroupName = function(slot0)
	return "BattleScene"
end

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.loader = AutoLoader.New()
end

slot0_0.GetAtalsName = function(slot0)
	return "ui/battleresult_atlas"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, slot0:GetAtalsName())

	return slot1
end

slot0_0.preload = function(slot0, slot1)
	slot0.loader:LoadBundle(slot0:GetAtalsName())
	existCall(slot1)
end

slot0_0.init = function(slot0)
	slot1 = slot0._tf:Find("main/Series")
	slot0.resultScroll = slot1:Find("Scroll")
	slot0.resultList = slot1:Find("Scroll/List")
	slot0.playerExp = slot1:Find("playerExp")
	slot0.rightBottomPanel = slot1:Find("rightBottomPanel")

	setText(slot0.rightBottomPanel:Find("confirmBtn/Text"), i18n("text_confirm"))
	setText(slot0.resultList:Find("Result/BG/Ships/resulttpl/result/Statistics/kill_count_label"), i18n("battle_result_kill_count"))
	setText(slot0.resultList:Find("Result/BG/Ships/resulttpl/result/Statistics/dmg_count_label"), i18n("battle_result_dmg"))
	setText(slot0.resultList:Find("Result/BG/commanderExp/commander_container"):GetChild(0):Find("empty/add/Text"), i18n("series_enemy_empty_commander_main"))
	setText(slot0.resultList:Find("Result/BG/commanderExp/commander_container"):GetChild(1):Find("empty/add/Text"), i18n("series_enemy_empty_commander_assistant"))
end

slot1_0 = {
	"sucess_title_bg",
	"fail_title_bg",
	"none_title_bg"
}
slot2_0 = {
	"1216207f",
	"48160d7f",
	"3c3c3c7f"
}

slot0_0.didEnter = function(slot0_1)
	local slot1, slot5, slot6, slot7, slot8, slot9, slot17, slot2_1, slot3_1, slot4_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1_1, slot17_1, slot18_1_1, slot19_1_1, slot20_1_1, slot21_1_1, slot22_1, slot23_1, slot24_1, slot26_1, slot27_1
	slot0_1:BlurPanel(slot0_1._tf, {
		staticBlur = true,
		lockGlobalBlur = true
	})

	slot1 = slot0_1.contextData.seriesData
	slot2_1 = slot1:GetBattleStatistics()
	slot3_1 = slot1:GetFinalResults()
	slot4_1 = slot1:GetExpeditionIds()
	slot5, slot6 = slot1:GetModeFleetIDs(slot1:GetMode())
	slot7 = slot1:GetFleets(slot5)
	slot8 = slot1:GetFleets(slot6)[1]
	slot9 = slot8:getTeamByName(TeamType.Submarine)
	slot10_1 = slot8:GetRawCommanderIds()
	slot11_1 = {}
	slot12_1 = {}

	for slot16_1 = 1, #slot4_1 do
		local slot18_1, slot19_1, slot20_1, slot21_1
		slot17 = slot7[slot16_1]
		slot17 = slot17 or slot7[1]
		slot18_1 = slot3_1[slot16_1]
		slot19_1 = {
			index = slot16_1,
			oldShips = {},
			ships = {},
			oldCmds = {},
			cmds = {},
			mvp = slot18_1 and slot18_1.mvp or 0
		}
		slot20_1 = Clone(slot19_1)

		table.Foreach(slot17:getShipIds(), function (slot0, slot1)
			local slot2
			if slot16_1 <= #slot3_1 then
				slot2 = slot18_1.newShips[slot1]

				if slot2 then
					table.insert(slot19_1.ships, slot2)

					slot19_1.oldShips[slot1] = slot18_1.oldShips[slot1]
				end
			else
				slot2 = getProxy(BayProxy):getShipById(slot1)

				table.insert(slot19_1.ships, slot2)

				slot19_1.oldShips[slot1] = slot2
			end
		end)
		table.Foreach(slot9, function (slot0, slot1)
			local slot2
			if slot16_1 <= #slot3_1 then
				slot2 = slot18_1.newShips[slot1]

				if slot2 then
					table.insert(slot20_1.ships, slot2)

					slot20_1.oldShips[slot1] = slot18_1.oldShips[slot1]
				end
			end
		end)

		slot21_1 = slot17:GetRawCommanderIds()

		_.each({
			1,
			2
		}, function (slot0)
			local slot1, slot2
			slot1 = slot21_1[slot0]
			slot1 = slot1 or false

			if slot1 then
				if slot16_1 <= #slot3_1 then
					slot2 = slot18_1.newCmds[slot1]

					if slot2 then
						table.insert(slot19_1.cmds, slot2)

						slot19_1.oldCmds[slot1] = slot18_1.oldCmds[slot1]
					end
				else
					slot2 = getProxy(CommanderProxy):getCommanderById(slot1)

					table.insert(slot19_1.cmds, slot2)

					slot19_1.oldCmds[slot1] = slot2
				end
			else
				table.insert(slot19_1.cmds, false)
			end
		end)
		_.each({
			1,
			2
		}, function (slot0)
			local slot1, slot2
			slot1 = slot10_1[slot0]
			slot1 = slot1 or false

			if slot16_1 <= #slot3_1 then
				if slot1 then
					slot2 = slot18_1.newCmds[slot1]

					if slot2 then
						table.insert(slot20_1.cmds, slot2)

						slot20_1.oldCmds[slot2.id] = slot18_1.oldCmds[slot1]
					else
						table.insert(slot20_1.cmds, false)
					end
				else
					table.insert(slot20_1.cmds, false)
				end
			end
		end)

		slot11_1[slot16_1] = slot19_1

		if next(slot20_1.ships) then
			table.insert(slot12_1, slot20_1)
		end
	end

	slot13_1 = 0
	slot14_1 = 0

	slot15_1 = function(slot0, slot1_2, slot2_2)
		UIItemList.StaticAlign(slot0, slot0:GetChild(0), 2, function (slot0, slot1, slot2)
			local slot3, slot4, slot8
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot2_2[slot1 + 1]
			slot4 = not slot3

			setActive(slot2:Find("empty"), slot4)
			setActive(slot2:Find("exp"), not slot4)

			if slot4 then
				return
			end

			GetImageSpriteFromAtlasAsync("commandericon/" .. slot3:getPainting(), "", slot2:Find("exp/icon"))
			setText(slot2:Find("exp/name_text"), slot3:getName())
			setText(slot2:Find("exp/lv_text"), "Lv." .. slot3.level)
			setText(slot2:Find("exp/exp_text"), "+" .. math.max(0, slot1_2[slot3.id].expAdd or 0))

			slot8 = nil
			slot2:Find("exp/exp_progress"):GetComponent(typeof(Image)).fillAmount = slot3:isMaxLevel() and 1 or slot3.exp / slot3:getNextLevelExp()
		end)
	end

	slot16_1_1 = function(slot0, slot1, slot2)
		setActive(slot0:Find("result/mvpBG"), slot1 == slot2)
	end

	slot17_1 = function(slot0, slot1_2, slot2_2, slot3_2)
		UIItemList.StaticAlign(slot0, slot0:GetChild(0), #slot1_2, function (slot0, slot1, slot2)
			local slot3, slot4, slot5, slot12, slot13, slot14, slot10_3, slot11_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_2[slot1 + 1]
			slot4 = slot2_2[slot3.id]

			setActive(slot2:Find("result/Exp"), true)
			setActive(slot2:Find("result/Statistics"), false)
			slot16_1_1(slot2, slot3.id, slot3_2)

			slot5 = slot2:Find("result/mask/icon")

			setImageSprite(slot2:Find("result/type"), GetSpriteFromAtlas("shiptype", shipType2print(slot4:getShipType())), true)
			setImageSprite(slot5, LoadSprite("herohrzicon/" .. slot4:getPainting()))

			slot10_3 = slot4:getStar()
			slot11_3 = slot4:getMaxStar()

			UIItemList.StaticAlign(findTF(slot2, "result/stars"), findTF(slot2, "result/stars/star_tpl"), slot11_3, function (slot0, slot1, slot2)
				local slot3
				if slot0 ~= UIItemList.EventUpdate then
					return
				end

				slot3 = slot11_3 - slot1

				SetActive(slot2:Find("empty"), slot10_3 < slot3)
				SetActive(slot2:Find("star"), slot3 <= slot10_3)
			end)
			setText(slot2:Find("result/Exp/Level"), "Lv." .. slot3.level)
			setText(slot2:Find("result/Exp/name"), slot3:getName())

			slot12 = slot2:Find("result/Exp/exp_text")
			slot13 = slot4:getConfig("rarity")

			if slot4.level < slot3.level then
				slot14 = 0

				for slot18 = slot4.level, slot3.level - 1 do
					slot14 = slot14 + getExpByRarityFromLv1(slot13, slot18)
				end

				setText(slot12, "+" .. slot14 + slot3:getExp() - slot4:getExp())
			elseif slot4.level == slot4:getMaxLevel() then
				setText(slot12, "+" .. slot3:getExp() - slot4:getExp())
			else
				setText(slot12, "+" .. (slot4.expAdd or 0))
			end

			slot2:Find("result/Progress/progress_bar"):GetComponent(typeof(Image)).fillAmount = slot3:getExp() / getExpByRarityFromLv1(slot13, slot3.level)
		end)
	end

	slot18_1_1 = function(slot0, slot1_2, slot2_2, slot3_2, slot4_2)
		local slot5_2
		slot4_2 = slot4_2 and slot4_2.statistics
		slot5_2 = 0

		if not slot4_2 then
			slot5_2 = 10000
		elseif slot3_2 == 0 then
			slot5_2 = 0

			for slot9, slot10 in pairs(slot2_2) do
				slot5_2 = math.max(slot4_2[slot10.id].output, slot5_2)
			end
		elseif slot3_2 > 0 then
			slot5_2 = slot4_2[slot3_2].output
		end

		UIItemList.StaticAlign(slot0, slot0:GetChild(0), #slot1_2, function (slot0, slot1, slot2)
			local slot3, slot4, slot5, slot12, slot14, slot15, slot16, slot10_3, slot11_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_2[slot1 + 1]
			slot4 = slot2_2[slot3.id]

			setActive(slot2:Find("result/Statistics"), true)
			setActive(slot2:Find("result/Exp"), false)
			slot16_1_1(slot2, slot3.id, slot3_2)

			slot5 = slot2:Find("result/mask/icon")

			setImageSprite(slot2:Find("result/type"), GetSpriteFromAtlas("shiptype", shipType2print(slot4:getShipType())), true)
			setImageSprite(slot5, LoadSprite("herohrzicon/" .. slot4:getPainting()))

			slot10_3 = slot4:getStar()
			slot11_3 = slot4:getMaxStar()

			UIItemList.StaticAlign(findTF(slot2, "result/stars"), findTF(slot2, "result/stars/star_tpl"), slot11_3, function (slot0, slot1, slot2)
				local slot3
				if slot0 ~= UIItemList.EventUpdate then
					return
				end

				slot3 = slot11_3 - slot1

				SetActive(slot2:Find("empty"), slot10_3 < slot3)
				SetActive(slot2:Find("star"), slot3 <= slot10_3)
			end)

			slot12 = slot4_2 and slot4_2[slot4.id].output
			slot12 = slot12 or 0
			slot14 = slot2:Find("result/Statistics/atk")

			setText(slot14, 0)
			setText(slot14, slot12)

			slot15 = slot2:Find("result/Statistics/killCount")

			setText(slot15, 0)
			setText(slot15, slot4_2 and slot4_2[slot4.id].kill_count or 0)

			slot16 = slot2:Find("result/Progress/progress_bar")
			slot16:GetComponent(typeof(Image)).fillAmount = 0
			slot16:GetComponent(typeof(Image)).fillAmount = slot12 / slot5_2
		end)
	end

	slot19_1_1 = function(slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot12, slot8_2, slot9_2, slot10_2, slot11_2
		slot2 = slot2 and slot2.statistics
		slot4 = slot0:Find("Title/Label")
		slot5 = slot0:Find("Title/Letter")
		slot6 = {
			"d",
			"c",
			"b",
			"a",
			"s"
		}
		slot7, slot8_2, slot9_2, slot10_2, slot11_2 = nil

		if slot2 then
			slot7 = slot6[slot2._battleScore + 1]
			slot10_2 = "letter_" .. slot7
			slot8_2 = "battlescore/battle_score_" .. slot7 .. "/letter_" .. slot7
			slot11_2 = "label_" .. slot7
			slot9_2 = "battlescore/battle_score_" .. slot7 .. "/label_" .. slot7

			if slot2._scoreMark == ys.Battle.BattleConst.DEAD_FLAG then
				slot11_2 = "label_flag_destroy"
				slot9_2 = "battlescore/battle_score_c/label_flag_destroy"
			end
		else
			slot10_2 = ""
			slot11_2 = "label_none"
			slot9_2 = "battlescore/grade_label_none"
		end

		eachChild(slot4, function (slot0)
			setActive(slot0, slot0.name == slot11_2)

			if slot0.name == slot11_2 then
				slot0_1.loader:GetSprite(slot9_2, "", slot0)
			end
		end)
		eachChild(slot5, function (slot0)
			setActive(slot0, slot0.name == slot10_2)

			if slot0.name == slot10_2 then
				slot0_1.loader:GetSprite(slot8_2, "", slot0)
			end
		end)

		slot12 = 0
		slot12 = not slot2 and 3 or ys.Battle.BattleConst.BattleScore.C < slot2._battleScore and 1 or 2

		slot0_1.loader:GetSprite(slot0_1:GetAtalsName(), slot1_0[slot12], slot0:Find("Title"))
		setImageColor(slot0:Find("BG"), SummerFeastScene.TransformColor(slot2_0[slot12]))
		setText(slot0:Find("Title/Name"), pg.expedition_data_template[slot4_1[slot3]].name)
		setText(slot0:Find("BG/FleetName/Text"), i18n("series_enemy_fleet_prefix", GetRomanDigit(slot1.index)))
		slot15_1(slot0:Find("BG/commanderExp/commander_container"), slot1.oldCmds, slot1.cmds)
	end

	slot20_1_1 = function()
		local slot1_2
		if slot14_1 == 1 then
			slot1_2 = slot12_1

			if not slot1_2 then
				slot1_2 = slot11_1
			end
		end

		UIItemList.StaticAlign(slot0_1.resultList, slot0_1.resultList:GetChild(0), #slot1_2, function (slot0, slot1, slot2)
			local slot3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_2[slot1 + 1]

			slot19_1_1(slot2, slot3, slot2_1[slot3.index], slot3.index)
			warning("yzh----RefreshExps--")
			slot17_1(slot2:Find("BG/Ships"), slot3.ships, slot3.oldShips, slot3.mvp)
		end)
	end

	slot21_1_1 = function()
		local slot1_2
		if slot14_1 == 1 then
			slot1_2 = slot12_1

			if not slot1_2 then
				slot1_2 = slot11_1
			end
		end

		UIItemList.StaticAlign(slot0_1.resultList, slot0_1.resultList:GetChild(0), #slot1_2, function (slot0, slot1, slot2)
			local slot3, slot4
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_2[slot1 + 1]
			slot4 = slot2_1[slot3.index]

			slot19_1_1(slot2, slot3, slot4, slot3.index)
			slot18_1_1(slot2:Find("BG/Ships"), slot3.ships, slot3.oldShips, slot3.mvp, slot4)
		end)
	end

	slot22_1 = slot0_1.rightBottomPanel:Find("submarine")
	slot23_1 = slot0_1.rightBottomPanel:Find("main")

	setActive(slot22_1, #slot12_1 > 0)

	slot24_1 = function()
		setActive(slot23_1, slot14_1 == 1)
		setActive(slot22_1, slot14_1 == 0 and #slot12_1 > 0)

		if slot13_1 == 0 then
			slot20_1_1()
		elseif slot13_1 == 1 then
			slot21_1_1()
		end
	end

	slot24_1();
	(function ()
		local slot0, slot1
		slot0 = getProxy(PlayerProxy):getRawData()
		slot1 = _.reduce(slot3_1, 0, function (slot0, slot1)
			return slot0 + slot1.playerExp.addExp
		end)

		setText(slot0_1._tf:Find("main/Series/playerExp/name_text"), slot0.name)
		setText(slot0_1._tf:Find("main/Series/playerExp/lv_text"), "Lv." .. slot0.level)
		setText(slot0_1._tf:Find("main/Series/playerExp/exp_text"), "+" .. slot1)

		slot0_1._tf:Find("main/Series/playerExp/exp_progress"):GetComponent(typeof(Image)).fillAmount = slot0.exp / getConfigFromLevel1(pg.user_level, slot0.level).exp_interval
	end)()
	onButton(slot0_1, slot0_1.rightBottomPanel:Find("statisticsBtn"), function ()
		slot13_1 = 1 - slot13_1

		slot24_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot22_1, function ()
		slot14_1 = 1

		slot24_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot23_1, function ()
		slot14_1 = 0

		slot24_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rightBottomPanel:Find("confirmBtn"), function ()
		slot0_1:emit(BossRushBattleResultMediator.ON_SETTLE)
	end, SFX_PANEL)

	slot26_1 = slot0_1._tf:Find("main/Series/ArrowLeft")
	slot27_1 = slot0_1._tf:Find("main/Series/ArrowRight")

	Canvas.ForceUpdateCanvases()

	if slot0_1.resultList.rect.width <= slot0_1.resultScroll.rect.width then
		setActive(slot26_1, false)
		setActive(slot27_1, false)
	else
		setActive(slot26_1, false)
		setActive(slot27_1, true)
		onScroll(slot0_1, slot0_1.resultScroll, function (slot0)
			setActive(slot26_1, slot0.x > 0.01)
			setActive(slot27_1, slot0.x < 0.99)
		end)
	end
end

slot0_0.HideConfirmPanel = function(slot0)
	setActive(slot0.rightBottomPanel:Find("confirmBtn"), false)
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.rightBottomPanel:Find("confirmBtn"))
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.loader:Clear()

	if slot0.contextData.OnClose then
		slot0.contextData.OnClose()
	end
end

return slot0_0

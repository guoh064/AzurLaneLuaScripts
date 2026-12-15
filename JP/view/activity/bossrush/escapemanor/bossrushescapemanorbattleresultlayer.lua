slot0 = class("BossRushEscapeManorBattleResultLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "BattleResultBossRushEscapeManorEXUI"
end

slot0.init = function(slot0)
	setText(slot0._tf:Find("TotalScore/Desc"), i18n("series_enemy_total_score"))
end

slot0.didEnter = function(slot0_1)
	local slot1, slot3_1, slot2_1, slot4_1
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot1 = slot0_1.contextData.seriesData

	onButton(slot0_1, slot0_1._tf:Find("Confirm"), function ()
		slot0_1:emit(BossRushBattleResultMediator.ON_SETTLE)
	end, SFX_PANEL)

	slot3_1 = slot0_1._tf:Find("Confirm/Text")

	setText(slot3_1, i18n("battle_result_confirm"))

	if slot1 then
		slot3_1 = slot1

		if not slot1.GetFinalResults(slot3_1) then
			slot2_1 = {}
		end
	end

	slot3_1 = slot1 and slot1:GetEXScores()
	slot4_1 = 0
	slot0_1.retPaintings = {}

	_.each(_.range(#slot3_1), function (slot0_2)
		local slot1, slot2, slot3, slot4, slot6
		slot1 = slot0_1._tf:Find("Paintings"):GetChild(slot0_2 - 1)
		slot2 = slot1:Find("content/text")
		slot3 = slot1:Find("content/desc")
		slot4 = slot1:Find("mask/painting")

		setActive(slot1, slot0_2 <= #slot3_1)

		if slot0_2 > #slot3_1 then
			return
		end

		setText(slot2, slot3_1[slot0_2])
		setText(slot3, i18n("series_enemy_score") .. " ")

		slot4_1 = slot4_1 + slot3_1[slot0_2]
		slot6 = (function ()
			local slot2, slot3, slot0_3
			slot0_3 = slot2_1[slot0_2]

			if not slot0_3 then
				return
			end

			slot2 = (function ()
				if slot0_3.mvp ~= 0 then
					return slot0_3.mvp
				end

				return slot0_3.newShips[1] and slot0_3.newShips[1].id or nil
			end)()

			if not slot2 then
				return
			end

			slot3 = getProxy(BayProxy):RawGetShipById(slot2)

			if not slot3 then
				return
			end

			return slot3:getPainting()
		end)()
		slot6 = slot6 or "changdao"

		slot0_1:setPainting(slot4, slot6)
		table.insert(slot0_1.retPaintings, {
			slot4,
			slot6
		})
	end)
	setText(slot0_1._tf:Find("TotalScore/Text"), slot4_1)
	slot0_1:loadUI()
end

slot0.setPainting = function(slot0, slot1, slot2, slot3)
	setPaintingPrefabAsync(slot1, slot2, "biandui", slot3)
end

slot0.retPainting = function(slot0, slot1, slot2)
	retPaintingPrefab(slot1, slot2)
end

slot0.onBackPressed = function(slot0)
	triggerButton(slot0._tf:Find("Confirm"))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.retPaintings and #slot0.retPaintings > 0 then
		for slot4, slot5 in ipairs(slot0.retPaintings) do
			slot0:retPainting(slot5[1], slot5[2])
		end
	end
end

slot0.loadUI = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(PlayerProxy):getRawData()
	slot2 = getProxy(UserProxy):getRawData()
	slot3 = getProxy(ServerProxy):getRawData()[slot2 and slot2.server or 0]
	slot6 = slot0._tf:Find("share")

	setText(slot6:Find("name/value"), slot1 and slot1.name or "")
	setText(slot6:Find("server"), i18n("zengke_series_serverinfo"))
	setText(slot6:Find("server/value"), slot3 and slot3.name or "")
	setText(slot6:Find("lv/value"), slot1.level)
end

return slot0

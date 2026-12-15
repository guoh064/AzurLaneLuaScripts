slot0 = class("BossRushEXBattleResultLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "BattleResultBossRushEXUI"
end

slot0.init = function(slot0)
	setText(slot0._tf:Find("TotalScore/Desc"), i18n("series_enemy_total_score"))
end

slot0.didEnter = function(slot0_1)
	local slot1, slot3_1, slot4_1, slot2_1
	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)

	slot1 = slot0_1.contextData.seriesData
	slot3_1 = slot0_1
	slot4_1 = slot0_1._tf

	onButton(slot3_1, slot4_1:Find("Confirm"), function ()
		slot0_1:emit(BossRushBattleResultMediator.ON_SETTLE)
	end, SFX_PANEL)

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
		local slot1, slot2, slot3, slot4, slot5, slot7
		slot1 = slot0_1._tf:Find("List"):GetChild(slot0_2 - 1)
		slot2 = slot0_1._tf:Find("Paintings"):GetChild(slot0_2 - 1)
		slot3 = slot1:Find("content/text")
		slot4 = slot1:Find("content/desc")
		slot5 = slot2:Find("mask/painting")

		setActive(slot1, slot0_2 <= #slot3_1)
		setActive(slot2, slot0_2 <= #slot3_1)

		if slot0_2 > #slot3_1 then
			return
		end

		setText(slot3, slot3_1[slot0_2])
		setText(slot4, i18n("series_enemy_score") .. " ")

		slot4_1 = slot4_1 + slot3_1[slot0_2]
		slot7 = (function ()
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
		slot7 = slot7 or "changdao"

		slot0_1:setPainting(slot5, slot7)
		table.insert(slot0_1.retPaintings, {
			slot5,
			slot7
		})
	end)
	setText(slot0_1._tf:Find("TotalScore/Text"), slot4_1)
	slot0_1:loadUI()
end

slot0.shareEx = function(slot0)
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

slot0.loadUI = function(slot0_1)
	local slot1
	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("ShareUI", false, function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot12
		slot1 = slot0.transform
		slot2 = slot1:Find("panel")
		slot3 = slot1:Find("panel_pink")

		setParent(slot1, slot0_1._tf)

		slot4 = slot1:Find("deck")

		setActive(slot2, false)
		setActive(slot3, false)
		GetComponent(slot1:Find("deck/logo"), "Image"):SetNativeSize()

		slot6 = pg.share_template[pg.ShareMgr.TypeBossRushEX]

		assert(slot6, "share_template not exist: " .. pg.ShareMgr.TypeBossRushEX)

		slot7 = getProxy(PlayerProxy):getRawData()
		slot8 = getProxy(UserProxy):getRawData()
		slot9 = getProxy(ServerProxy):getRawData()[slot8 and slot8.server or 0]
		slot12 = pg.ShareMgr.ANCHORS_TYPE[slot6.deck]
		slot12 = slot12 or {
			0.5,
			0.5,
			0.5,
			0.5
		}
		slot4.anchorMin = Vector2(slot12[1], slot12[2])
		slot4.anchorMax = Vector2(slot12[3], slot12[4])

		setText(slot4:Find("name/value"), slot7 and slot7.name or "")
		setText(slot4:Find("server/value"), slot9 and slot9.name or "")
		setText(slot4:Find("lv/value"), slot7.level)

		if PLATFORM_CODE == PLATFORM_CHT or PLATFORM_CODE == PLATFORM_CH then
			setActive(slot4:Find("code_bg"), true)
		else
			setActive(slot4:Find("code_bg"), false)
		end

		slot4.anchoredPosition3D = Vector3(slot6.qrcode_location[1], slot6.qrcode_location[2], -100)
		slot4.anchoredPosition = Vector2(slot6.qrcode_location[1], slot6.qrcode_location[2])
	end)
end

return slot0

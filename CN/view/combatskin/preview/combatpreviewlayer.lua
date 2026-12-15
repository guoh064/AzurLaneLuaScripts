local slot1, slot2, slot3, slot0_0
slot0_0 = class("CombatPreviewLayer", import("view.base.BaseSubView"))
slot1 = 12
slot2 = 3
slot3 = Vector3(0, 1, 40)

slot0_0.getUIName = function(slot0)
	return "CombatPreviewUI"
end

slot0_0.PushAllResource = function()
	local slot1, slot7, slot0_1
	slot0_1 = {}

	slot1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot0_1, slot0) then
			table.insert(slot0_1, slot0)
		end
	end

	for slot5, slot6 in ipairs(pg.item_data_battleui.all) do
		slot7 = pg.item_data_battleui[slot6]

		if slot7 and noEmptyStr(slot7.key) then
			slot1("ui/CombatUI" .. slot7.key)
			slot1("ui/CombatHPBar" .. slot7.key)
			slot1(ys.Battle.BattleResourceManager.GetUIPath("CombatHPPop" .. slot7.key))
		end
	end

	return slot0_1
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2
	slot0_1.OverlayMain = pg.UIMgr.GetInstance().OverlayMain

	setParent(slot0_1._go, slot0_1.OverlayMain)

	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)

	slot1 = slot0_1._tf
	slot0_1.preview = slot1:Find("preview")
	slot1 = slot0_1._tf
	slot0_1.uiLayer = slot1:Find("preview/ui")
	slot1 = slot0_1._tf
	slot0_1.sea = slot1:Find("preview/sea")
	slot1 = slot0_1.sea
	slot0_1.rawImage = slot1:GetComponent("RawImage")
	slot2 = slot0_1.preview

	setText(slot2:Find("bg/title/Image"), i18n("word_preview"))
	onButton(slot0_1, slot0_1.preview, function ()
		slot0_1.callBack()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	local slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot0_1.callBack = slot2
	slot4_1 = pg.item_data_battleui[slot1].key
	slot5_1 = "CombatUI" .. slot4_1
	slot6_1 = "CombatHPBar" .. slot4_1
	slot7_1, slot8_1, slot9_1 = nil

	parallelAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1._loader

			slot1:GetPrefab("ui/" .. slot6_1, "", true, function (slot0)
				slot8_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1._loader

			slot1:GetPrefab("ui/" .. slot6_1, "", true, function (slot0)
				slot9_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1._loader

			slot1:GetPrefab("ui/" .. slot5_1, "", true, function (slot0)
				slot7_1 = slot0

				slot0_2()
			end)
		end
	}, function ()
		local slot0, slot2, slot4
		if slot0_1._state == slot0_0.STATES.DESTROY then
			slot0 = PoolMgr.GetInstance()

			slot0:ReturnUI(slot6_1, slot8_1)
			slot0:ReturnUI(slot6_1, slot9_1)
			slot0:ReturnUI(slot5_1, slot7_1)

			return
		end

		slot0 = slot7_1.transform

		slot0:SetParent(slot0_1.uiLayer, false)

		slot0 = slot8_1.transform

		slot0:SetParent(slot0_1.uiLayer, false)

		slot0 = slot9_1.transform

		slot0:SetParent(slot0_1.uiLayer, false)

		slot7_1.transform.localScale = Vector3(slot0_1.sea.rect.width / 1920, slot0_1.sea.rect.height / 1080, 1)
		slot0_1.previewer = CombatUIPreviewer.New(slot0_1.rawImage)
		slot2 = slot0_1.previewer

		slot2:setDisplayWeapon({
			100
		})

		slot2 = slot0_1.previewer

		slot2:setCombatUI(slot7_1, slot8_1, slot9_1, slot4_1)

		slot4 = slot0_1.previewer

		slot4:load(40000, Ship.New({
			id = 100001,
			configId = 100001,
			skin_id = 100000
		}), Ship.New({
			id = 100011,
			configId = 100011,
			skin_id = 100010
		}), {}, function ()
		end)
	end)
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.previewer then
		slot0.previewer:clear()

		slot0.previewer = nil
	end
end

return slot0_0

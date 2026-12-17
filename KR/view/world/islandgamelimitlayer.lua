local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("IslandGameLimitLayer", import("view.base.BaseUI"))
slot0.limit_type_jiujiu = "IslandGameJiuJiuLimitUI"
slot0.limit_type_catch = "IslandGameCatchLimitUI"
slot0.limit_type_stone = "IslandGameStoneLimitUI"
slot1_0 = "island_game_limit_help"
slot2_0 = "island_game_limit_num"
slot3_0 = "island_act_tips1"

slot0.getUIName = function(slot0)
	return "IslandGameLimitUI"
end

slot0.init = function(slot0)
	local slot4
	slot2 = ActivityConst.ISLAND_GAME_ID
	slot0.itemConfig = Item.getConfigData(pg.activity_template[slot2].config_client.item_id)
	slot4 = pg.activity_template[slot2].config_id
	slot0.num = getProxy(MiniGameProxy):GetHubByHubId(slot4).count or 0
	slot0.dayLimit = pg.mini_game_hub[slot4].reborn_times
	slot0.allWindows = {}

	slot0:showWindow(slot0.contextData.type or IslandGameLimitLayer.limit_type_jiujiu)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.showWindow = function(slot0, slot1)
	if not slot0.allWindows[slot1] then
		slot2 = LoadAny("ui/" .. slot1, "", typeof(GameObject))

		slot0:prepareWindow(slot2)
		setParent(slot2, findTF(slot0._tf, "ad"))

		slot0.allWindows[slot1] = slot2
	end

	for slot5, slot6 in pairs(slot0.allWindows) do
		setActive(slot6, slot5 == slot1)
	end
end

slot0.prepareWindow = function(slot0_1, slot1)
	onButton(slot0_1, findTF(slot1, "ad"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.dropIcon = findTF(slot1, "ad/icon/IconTpl")

	updateDrop(slot0_1.dropIcon, {
		id = slot0_1.itemConfig.id,
		type = DROP_TYPE_ITEM
	})
	setText(findTF(slot1, "ad/name"), slot0_1.itemConfig.name)
	setText(findTF(slot1, "ad/desc"), slot0_1.itemConfig.display)
	setText(findTF(slot1, "ad/num"), i18n(slot2_0, slot0_1.num))
	setText(findTF(slot1, "ad/help"), i18n(slot1_0, slot0_1.dayLimit))
	setText(findTF(slot1, "ad/clickClose"), i18n(slot3_0))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0

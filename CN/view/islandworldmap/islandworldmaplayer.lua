slot0 = class("IslandWorldMapLayer", import("view.base.BaseUI"))
slot1 = "1"

slot0.getUIName = function(slot0)
	return "IslandWorldMapUI"
end

slot0.init = function(slot0)
end

slot0.didEnter = function(slot0)
	slot0.ad = findTF(slot0._tf, "ad")

	slot0:initPanel()
	slot0:initButtonEvent()
	slot0:initMapTestButton()
	pg.UIMgr.GetInstance():BlurPanel(slot0.ad)
end

slot0.initPanel = function(slot0)
	slot0.mapContainer = IslandMapContainer.New(findTF(slot0.ad, "map"), slot0)

	slot0.mapContainer:loadMap()

	slot0.buildPanel = IslandMapBuildPanel.New(findTF(slot0.ad, "panel/buildDetailPanel"), slot0)
	slot0.missionPanel = IslandMissionPanel.New(findTF(slot0.ad, "panel/missionPanel"), slot0)

	slot0.buildPanel:setActive(false)
	slot0.missionPanel:setActive(false)
end

slot0.initButtonEvent = function(slot0_1)
	slot0_1.tempIndex = 0

	onButton(slot0_1, findTF(slot0_1.ad, "ui/btnBuild"), function ()
		if slot0_1.tempIndex % 2 == 0 then
			slot0_1.mapContainer:setScale(2)
		else
			slot0_1.mapContainer:setScale(1)
		end

		slot0_1.tempIndex = slot0_1.tempIndex + 1
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1.ad, "ui/btnClose"), function ()
		slot0_1:closeView()
	end, SFX_CONFIRM)
end

slot0.initMapTestButton = function(slot0_1)
	local slot7
	slot0_1.btnMapTpl = findTF(slot0_1.ad, "ui/btnMapGuide")

	setActive(slot0_1.btnMapTpl, false)

	for slot4, slot5 in ipairs(pg.island_map.all) do
		local slot6_1
		slot6_1 = pg.island_map[slot5]

		if slot6_1.sceneName and slot6_1.sceneName ~= "" then
			slot7 = tf(instantiate(slot0_1.btnMapTpl))

			SetParent(slot7, findTF(slot0_1.ad, "ui/mapGuide"))
			setActive(slot7, true)
			setText(findTF(slot7, "text"), "跳转地图: " .. slot6_1.name)
			onButton(slot0_1, slot7, function ()
				slot0_1:emit(IslandWorldMapMediator.GO_ISLAND, slot6_1.id)
				slot0_1:closeView()
			end, SFX_CONFIRM)
		end
	end
end

slot0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0.willExit = function(slot0)
	slot0.mapContainer:dispose()
	slot0.buildPanel:dispose()
	slot0.missionPanel:dispose()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.ad, slot0._tf)
end

return slot0

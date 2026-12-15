local slot0_0
slot0_0 = class("CourtyardInteractionPreview", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BackYardInterActionPreview"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.mask = slot0._tf:Find("frame/mask")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Destroy()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Destroy()
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("frame/title"), i18n("word_preview"))
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.storeyId = 999
	slot0.furnitureId = slot1
	slot0.shipId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2].ship_group).id
	slot0.shipSkinId = slot2
	slot0.furniturePosition = Vector2(0, 0)
	slot0.step = 0
	slot0.instance = nil

	slot0:SetUp()
end

slot0_0.SetUp = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	setActive(slot0_1.mask, false)

	slot0_1.instance = CourtYardBridge.New(slot0_1:GenCourtYardData(id))
	slot1_1 = slot0_1.instance:GetController()
	slot2_1 = slot0_1.instance:GetView()
	slot3_1 = slot0_1:GetPutFurniture()
	slot4 = 0
	slot0_1.timer = Timer.New(function ()
		local slot0
		if slot0_1.step == 2 then
			slot0 = slot1_1:GetStorey():GetFurniture(slot3_1.id)

			if slot0 and not slot0:AnySlotIsLoop() and not slot0:IsInteractionState() then
				GetOrAddComponent(slot2_1:GetRect(), typeof(CanvasGroup)).alpha = 0

				setActive(slot0_1.mask, true)
				onButton(slot0_1, slot0_1.mask, function ()
					slot0_1.step = 1

					setActive(slot0_1.mask, false)
				end, SFX_PANEL)

				slot0_1.step = 3
			end
		end

		if slot0_1.step == 1 and slot2_1:GetCurrStorey():ItemsIsLoaded() then
			slot0_1:StartInteraction(slot1_1)

			GetOrAddComponent(slot2_1:GetRect(), typeof(CanvasGroup)).alpha = 1
			slot0_1.step = 2
		end

		if slot2_1:IsInit() and slot1_1:IsLoaed() and slot0_1.step == 0 then
			slot0_1.step = 1
			GetOrAddComponent(slot2_1:GetRect(), typeof(CanvasGroup)).alpha = 0

			slot1_1:AddFurniture(slot3_1)
			slot1_1:AddShip(slot0_1:GetPutShip())
		end
	end, 0.01, -1)

	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.StartInteraction = function(slot0, slot1)
	if slot0.shipId then
		slot1:DragShip(slot0.shipId)
		slot1:DragShipEnd(slot0.shipId, slot0.furniturePosition)
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveTimer()

	if slot0.instance then
		slot0.instance:Dispose()
	end

	slot0.instance = nil
end

slot0_0.GenCourtYardData = function(slot0)
	local slot4
	slot1 = slot0.storeyId
	slot2 = 4
	slot4 = Dorm.StaticGetMapSize(slot2)

	return {
		system = CourtYardConst.SYSTEM_VISIT,
		storeys = {
			[slot1] = {
				id = slot1,
				level = slot2,
				furnitures = {},
				ships = {}
			}
		},
		storeyId = slot1,
		style = CourtYardConst.STYLE_PREVIEW,
		mapSize = slot4,
		name = slot0:getUIName()
	}
end

slot0_0.GetPutFurniture = function(slot0)
	return BackyardThemeFurniture.New({
		id = 9999,
		isNewStyle = true,
		configId = slot0.furnitureId,
		position = slot0.furniturePosition
	})
end

slot0_0.GetPutShip = function(slot0)
	if not slot0.shipId or slot0.shipId <= 0 then
		return {}
	end

	return Ship.New({
		id = slot0.shipId,
		template_id = slot0.shipId,
		skin_id = slot0.shipSkinId
	})
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0

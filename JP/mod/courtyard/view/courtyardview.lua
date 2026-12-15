slot0 = class("CourtYardBaseView")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.name = slot1
	slot0.storey = slot2

	slot0:Init()
end

slot0.Init = function(slot0_1)
	local slot1_1, slot2_1
	slot0_1.isInit = false
	slot1_1 = slot0_1:GetStoreyModule()
	slot2_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadUI(slot1_1.__cname, function (slot0)
				slot2_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:InitObjPool(slot0)
		end
	}, function ()
		slot0_1.storeyModule = slot1_1.New(slot0_1.storey, slot2_1)
		slot0_1.isInit = true
	end)
end

slot0.IsInit = function(slot0)
	return slot0.isInit == true
end

slot0.LoadUI = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1.resName = slot1
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("UI/" .. slot0_1.resName, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1, slot2
		slot1 = nil
		slot2 = Object.Instantiate(slot0, (slot0_1.storey:GetStyle() ~= CourtYardConst.STYLE_PREVIEW or pg.UIMgr.GetInstance().OverlayMain:Find("BackYardInterActionPreview(Clone)/frame/view")) and pg.UIMgr.GetInstance().UIMain:Find(slot0_1.name .. "(Clone)"))
		slot0_1._go = slot2

		slot2.transform:SetSiblingIndex(1)
		setActive(slot2, true)

		slot0_1.poolRoot = slot2.transform:Find("root")

		slot2_1(slot2)
	end), true, true)
end

slot0.GetRect = function(slot0)
	assert(slot0.storeyModule)

	return slot0.storeyModule.rectTF
end

slot0.GetStoreyModule = function(slot0)
	return ({
		[CourtYardConst.STYLE_INNER] = CourtYardStoreyModule,
		[CourtYardConst.STYLE_OUTSIDE] = CourtYardOutStoreyModule,
		[CourtYardConst.STYLE_FEAST] = CourtYardFeastStoreyModule,
		[CourtYardConst.STYLE_PREVIEW] = CourtYardStoreyPreviewModule,
		[CourtYardConst.STYLE_REVERSE_PACMAN] = CourtYardReversePacmanStoreyModule
	})[slot0.storey:GetStyle()]
end

slot0.InitObjPool = function(slot0, slot1)
	slot4 = ({
		[CourtYardConst.STYLE_INNER] = CourtYardPoolMgr,
		[CourtYardConst.STYLE_OUTSIDE] = CourtYardPoolMgr,
		[CourtYardConst.STYLE_FEAST] = CourtYardFeastPoolMgr,
		[CourtYardConst.STYLE_PREVIEW] = CourtYardPoolMgr,
		[CourtYardConst.STYLE_REVERSE_PACMAN] = CourtYardReversePacmanPoolMgr
	})[slot0.storey:GetStyle()].New()

	slot4:Init(slot0.poolRoot, slot1)

	slot0.poolMgr = slot4
end

slot0.GetCurrStorey = function(slot0)
	return slot0.storeyModule
end

slot0.Dispose = function(slot0)
	if slot0.storeyModule then
		slot0.storeyModule:Dispose()

		slot0.storeyModule = nil
	end

	slot0.storey = nil

	slot0.poolMgr:Dispose()

	slot0.poolMgr = nil
end

return slot0

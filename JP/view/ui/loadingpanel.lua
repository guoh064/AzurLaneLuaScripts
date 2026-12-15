local slot0_0, slot1_0
slot0_0 = class("LoadingPanel", import("..base.BaseUI"))

slot0_0.Ctor = function(slot0_1, slot1_1)
	slot0_0.super.Ctor(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:preload(slot0)
		end
	}, function ()
		local slot0
		slot0 = PoolMgr.GetInstance()

		slot0:GetUI("Loading", true, function (slot0)
			slot0.transform:SetParent(GameObject.Find("Overlay/UIOverlay").transform, false)
			slot0:SetActive(false)
			slot0_1:onUILoaded(slot0)
			slot1_1()
		end)
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = nil
	slot2, slot3 = getLoginConfig()

	if slot2 then
		slot1 = {
			"effect/" .. slot3
		}
	else
		slot4 = LOGIN_HX and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value
		slot1 = {
			(slot4 and "loadingbg_hx/" or "loadingbg/") .. slot3
		}
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2
	slot0_1.isCri, slot0_1.bgPath = getLoginConfig()

	if slot0_1.isCri then
		LoadAndInstantiateAsync("effect", slot0_1.bgPath, function (slot0)
			slot0_1.criBgGo = slot0

			if slot1_1 then
				slot1_1()
			end
		end)
	else
		slot2 = LOGIN_HX and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value

		LoadSpriteAsync((slot2 and "loadingbg_hx/" or "loadingbg/") .. slot0_1.bgPath, function (slot0)
			slot0_1.staticBgSprite = slot0

			if slot1_1 then
				slot1_1()
			end
		end)
	end
end

slot0_0.init = function(slot0)
	slot0.infos = slot0._tf:Find("infos")
	slot0.infoTpl = slot0:getTpl("infos/info_tpl")
	slot0.indicator = slot0._tf:Find("load")
	slot0.bg = slot0._tf:Find("BG")

	slot0:displayBG(true)
end

slot0_0.appendInfo = function(slot0, slot1)
	local slot4, slot2_1
	slot2_1 = cloneTplTo(slot0.infoTpl, slot0.infos)

	setText(slot2_1, slot1)

	slot4 = LeanTween.alphaCanvas(GetOrAddComponent(slot2_1, "CanvasGroup"), 0, 0.3)

	slot4:setDelay(1.5)
	slot4:setOnComplete(System.Action(function ()
		destroy(slot2_1)
	end))
end

slot0_0.onLoading = function(slot0)
	return slot0._go.activeInHierarchy
end

slot1_0 = 0

slot0_0.on = function(slot0_1, slot1)
	local slot2
	slot0_1.displayIndicator = defaultValue(slot0_1.displayIndicator, true) and defaultValue(slot1, true)

	setImageAlpha(slot0_1._tf, slot1 and 0.01 or 0)

	if not slot0_1.displayIndicator then
		setActive(slot0_1.indicator, slot1)

		if slot0_1.delayTimer then
			pg.TimeMgr.GetInstance():RemoveTimer(slot0_1.delayTimer)

			slot0_1.delayTimer = nil
		end
	elseif not slot0_1.delayTimer then
		slot2 = pg.TimeMgr.GetInstance()
		slot0_1.delayTimer = slot2:AddTimer("loading", 1, 0, function ()
			setImageAlpha(slot0_1._tf, 0.2)
			setActive(slot0_1.indicator, true)
		end)
	end

	if slot1_0 * (slot1_0 + 1) == 0 then
		setActive(slot0_1._go, true)
		slot0_1._go.transform:SetAsLastSibling()
	end

	slot1_0 = slot1_0 + 1
end

slot0_0.off = function(slot0)
	if slot1_0 * (slot1_0 - 1) == 0 then
		setActive(slot0._go, false)
		setActive(slot0.indicator, false)

		slot0.displayIndicator = true

		if slot0.delayTimer then
			pg.TimeMgr.GetInstance():RemoveTimer(slot0.delayTimer)

			slot0.delayTimer = nil
		end
	end

	slot1_0 = slot1_0 - 1

	assert(slot1_0 >= 0)
end

slot0_0.displayBG = function(slot0, slot1)
	local slot2, slot4
	setActive(slot0.bg, slot1)

	slot2 = GetComponent(slot0.bg, "Image")

	if slot1 then
		if not slot0.isCri then
			if IsNil(slot2.sprite) then
				slot2.sprite = slot0.staticBgSprite
			end
		elseif slot0.bg.childCount == 0 then
			slot2.enabled = false
			slot3 = slot0.criBgGo.transform

			slot3:SetParent(slot0.bg.transform, false)
			slot3:SetAsFirstSibling()

			slot4 = slot0.criBgGo:GetComponent("AspectRatioFitter")

			if slot4 then
				slot4.enabled = true
			end
		end
	else
		if not slot0.isCri then
			slot2.sprite = nil
		else
			removeAllChildren(slot0.bg)
		end

		slot0.criBgGo = nil
		slot0.staticBgSprite = nil
	end
end

slot0_0.getRetainCount = function(slot0)
	return slot1_0
end

return slot0_0

local slot0_0, slot1_0
pg = pg or {}
slot0_0 = pg
slot0_0.ShareMgr = singletonClass("ShareMgr")
slot1_0 = slot0_0.ShareMgr
slot1_0.TypeAdmira = 1
slot1_0.TypeShipProfile = 2
slot1_0.TypeNewShip = 3
slot1_0.TypeBackyard = 4
slot1_0.TypeNewSkin = 5
slot1_0.TypeSummary = 6
slot1_0.TypePhoto = 7
slot1_0.TypeReflux = 8
slot1_0.TypeCommander = 9
slot1_0.TypeColoring = 10
slot1_0.TypeChallenge = 11
slot1_0.TypeInstagram = 12
slot1_0.TypePizzahut = 13
slot1_0.TypeSecondSummary = 14
slot1_0.TypePoraisMedals = 15
slot1_0.TypeIcecream = 16
slot1_0.TypeValentineQte = 17
slot1_0.TypeBossRushEX = 18
slot1_0.TypeTWCelebrationShare = 5000
slot1_0.TypeCardTower = 17
slot1_0.TypeDorm3dPhoto = 19
slot1_0.AuctionGame = 20
slot1_0.PANEL_TYPE_BLACK = 1
slot1_0.PANEL_TYPE_PINK = 2
slot1_0.ANCHORS_TYPE = {
	{
		0,
		0,
		0,
		0
	},
	{
		1,
		0,
		1,
		0
	},
	{
		0,
		1,
		0,
		1
	},
	{
		1,
		1,
		1,
		1
	},
	{
		0.5,
		0.5,
		0.5,
		0.5
	}
}

slot1_0.Init = function(slot0_1)
	slot0_1._loader = slot0_0.AutoLoaderMgr.GetInstance():GetAutoLoader(nil, nil)

	slot0_1._loader:GetPrefab("ui/ShareUI", "", false, function (slot0)
		slot0_1.go = slot0

		slot0_1.go:SetActive(false)

		slot0_1.tr = slot0.transform

		setParent(slot0_1.tr, slot0_0.UIMgr.GetInstance().OverlayMain.transform, false)

		slot0_1.panelBlack = slot0_1.tr:Find("panel")
		slot0_1.panelPink = slot0_1.tr:Find("panel_pink")
		slot0_1.deckTF = slot0_1.tr:Find("deck")

		setActive(slot0_1.panelBlack, false)
		setActive(slot0_1.panelPink, false)

		slot0_1.logo = slot0_1.tr:Find("deck/logo")

		GetComponent(slot0_1.logo, "Image"):SetNativeSize()
		slot0_0.DelegateInfo.New(slot0_1)
	end)

	slot0_1.screenshotPath = Application.persistentDataPath .. "/screen_scratch/last_picture_for_share.jpg"
	slot0_1.cacheComps = {}
	slot0_1.cacheShowComps = {}
	slot0_1.cacheMoveComps = {}
end

slot1_0.UpdateDeck = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = getProxy(PlayerProxy):getRawData()
	slot3 = getProxy(UserProxy):getRawData()
	slot4 = getProxy(ServerProxy):getRawData()[slot3 and slot3.server or 0]

	setText(slot1:Find("name/value"), slot2 and slot2.name or "")
	setText(slot1:Find("server/value"), slot4 and slot4.name or "")
	setText(slot1:Find("lv/value"), slot2.level)

	if PLATFORM_CODE == PLATFORM_CHT or PLATFORM_CODE == PLATFORM_CH then
		setActive(slot1:Find("code_bg"), true)
	else
		setActive(slot1:Find("code_bg"), false)
	end
end

slot1_0.Share = function(slot0_1, slot1, slot2, slot3, slot4, slot5, slot6_1)
	local slot7, slot8, slot9, slot10, slot12
	slot0_1.noBlur = slot4
	slot7 = LuaHelper.GetCHPackageType()

	if not IsUnityEditor and PLATFORM_CODE == PLATFORM_CH and slot7 ~= PACKAGE_TYPE_BILI then
		slot0_0.TipsMgr.GetInstance():ShowTips("指挥官，当前平台不支持分享功能哦")

		return
	end

	slot0_1:Init()

	slot8 = slot0_0.share_template[slot1]

	assert(slot8, "share_template not exist: " .. slot1)

	slot9 = slot0_1.deckTF
	slot10 = slot0_1.ANCHORS_TYPE[slot8.deck]
	slot10 = slot10 or {
		0.5,
		0.5,
		0.5,
		0.5
	}
	slot9.anchorMin = Vector2(slot10[1], slot10[2])
	slot9.anchorMax = Vector2(slot10[3], slot10[4])
	slot9.anchoredPosition3D = Vector3(slot8.qrcode_location[1], slot8.qrcode_location[2], -100)
	slot9.anchoredPosition = Vector2(slot8.qrcode_location[1], slot8.qrcode_location[2])
	slot12 = GameObject.Find(slot8.camera):GetComponent(typeof(Camera)).transform:GetChild(0)

	if slot5 then
		local slot13_1, slot14_1
		slot13_1 = (slot12.sizeDelta.x - slot5.x) / 2
		slot14_1 = (slot12.sizeDelta.y - slot5.y) / 2

		(function ()
			if slot6_1 then
				slot13_1 = slot13_1 + slot6_1[1]
				slot14_1 = slot14_1 + slot6_1[2]
			end
		end)()

		slot9.anchoredPosition3D = Vector3(slot8.qrcode_location[1] - slot13_1, slot8.qrcode_location[2] + slot14_1, -100)
		slot9.anchoredPosition = Vector2(slot8.qrcode_location[1] - slot13_1, slot8.qrcode_location[2] + slot14_1)
	end

	slot0_1:UpdateDeck(slot9)
	_.each(slot8.hidden_comps, function (slot0)
		local slot1
		slot1 = GameObject.Find(slot0)

		if not IsNil(slot1) and slot1.activeSelf then
			table.insert(slot0_1.cacheComps, slot1)
			slot1:SetActive(false)
		end
	end)
	_.each(slot8.show_comps, function (slot0)
		local slot1
		slot1 = GameObject.Find(slot0)

		if not IsNil(slot1) and not slot1.activeSelf then
			table.insert(slot0_1.cacheShowComps, slot1)
			slot1:SetActive(true)
		end
	end)
	_.each(slot8.move_comps, function (slot0)
		local slot1
		slot1 = GameObject.Find(slot0.path)

		if not IsNil(slot1) then
			table.insert(slot0_1.cacheMoveComps, {
				slot1,
				slot1.transform.anchoredPosition.x,
				slot1.transform.anchoredPosition.y
			})
			setAnchoredPosition(slot1, {
				x = slot0.x,
				y = slot0.y
			})
		end
	end)
	SetParent(slot9, slot12, false)
	slot9:SetAsLastSibling()
	slot0_1:ShotAndSave(slot1, slot5, slot12)
	SetParent(slot9, slot0_1.tr, false)
	_.each(slot0_1.cacheComps, function (slot0)
		slot0:SetActive(true)
	end)

	slot0_1.cacheComps = {}

	_.each(slot0_1.cacheShowComps, function (slot0)
		slot0:SetActive(false)
	end)

	slot0_1.cacheShowComps = {}

	_.each(slot0_1.cacheMoveComps, function (slot0)
		setAnchoredPosition(slot0[1], {
			x = slot0[2],
			y = slot0[3]
		})
	end)

	slot0_1.cacheMoveComps = {}

	if not slot0_1:ShowSharePanel(slot1, slot2, slot3, slot4) then
		slot0_1:Dispose()
	end
end

slot1_0.ShotAndSave = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5, slot8, slot9, slot6_1
	slot4 = slot0_0.share_template[slot1]

	assert(slot4, "share_template not exist: " .. slot1)

	slot5 = LuaHelper.GetCHPackageType()
	slot6_1 = GameObject.Find(slot4.camera):GetComponent(typeof(Camera))
	slot8 = slot0_1:TakeTexture(slot1, ScreenShooter.New(Screen.width, Screen.height, TextureFormat.ARGB32), slot6_1)
	slot9 = {}

	table.insert(slot9, function (slot0)
		slot0_0.UIMgr.GetInstance():LoadingOn(false)
		BLHX.Rendering.HotUpdate.ScreenShooterPass.TakePhoto(slot6_1, slot0)
	end)
	table.insert(slot9, function (slot0, slot1)
		local slot2
		slot0_0.UIMgr.GetInstance():LoadingOff()

		slot2 = function(slot0, slot1)
			local slot2, slot3, slot7
			slot2 = slot1.x / slot3_1.sizeDelta.x * Screen.width
			slot3 = slot1.y / slot3_1.sizeDelta.y * Screen.height
			slot7 = UnityEngine.Texture2D.New(slot2, slot3)

			slot7:SetPixels(slot0:GetPixels((Screen.width - slot2) / 2, (Screen.height - slot3) / 2, slot2, slot3))
			slot7:Apply()

			return slot7
		end

		if slot2_1 then
			slot1 = slot2(slot1, slot2_1)
		end

		slot0_1:SaveImageWithBytes(Tex2DExtension.EncodeToJPG(slot1))
		slot0()
	end)
	seriesAsync(slot9, callback)
end

slot1_0.ShowSharePanel = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot8
	slot0.noBlur = slot4
	slot5 = slot0_0.share_template[slot1]

	assert(slot5, "share_template not exist: " .. slot1)

	slot6 = LuaHelper.GetCHPackageType()

	if (PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US) and slot0_0.SdkMgr.GetInstance():GetIsPlatform() then
		slot8 = UnityEngine.Texture2D.New(Screen.width, Screen.height, TextureFormat.ARGB32, false)

		Tex2DExtension.LoadImage(slot8, System.IO.File.ReadAllBytes(slot0.screenshotPath))
		slot0_0.SdkMgr.GetInstance():GameShare(slot5.description, slot8)
		slot0_0.UIMgr.GetInstance():LoadingOn()
		onDelayTick(function ()
			slot0_0.UIMgr.GetInstance():LoadingOff()
		end, 2)
	elseif PLATFORM_CODE == PLATFORM_CHT then
		slot0_0.SdkMgr.GetInstance():ShareImg(slot0.screenshotPath, function ()
		end)
	elseif PLATFORM_CODE == PLATFORM_CH and slot6 == PACKAGE_TYPE_BILI then
		slot0_0.SdkMgr.GetInstance():GameShare(slot5.description, slot0.screenshotPath)
	else
		slot0:ShowOwnUI(slot1, slot2, slot3, slot4)

		return true
	end
end

slot1_0.TakeTexture = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	if slot1 == slot1_0.TypeValentineQte then
		slot4 = System.Collections.Generic.List_UnityEngine_Camera()
		slot6 = GameObject.Find("OverlayCamera"):GetComponent(typeof(Camera))

		slot4:Add(GameObject.Find("UICamera"):GetComponent(typeof(Camera)))
		slot4:Add(slot6)

		return slot2:EncodeToJPG(slot2:TakePhotoMultiCam(slot4))
	else
		return slot2:EncodeToJPG(slot2:TakePhoto(slot3))
	end
end

slot1_0.TakePhoto = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	if slot1 == slot1_0.TypeValentineQte then
		slot4 = System.Collections.Generic.List_UnityEngine_Camera()
		slot6 = GameObject.Find("OverlayCamera"):GetComponent(typeof(Camera))

		slot4:Add(GameObject.Find("UICamera"):GetComponent(typeof(Camera)))
		slot4:Add(slot6)

		return slot2:TakeMultiCam(slot4, slot0.screenshotPath)
	else
		return slot2:Take(slot3, slot0.screenshotPath)
	end
end

slot1_0.ShowOwnUI = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot6_1
	slot0_1.noBlur = slot4

	assert(slot0_0.share_template[slot1], "share_template not exist: " .. slot1)
	slot0_1.go:SetActive(true)
	setActive(slot0_1.deckTF, false)

	slot2 = slot2 or slot1_0.PANEL_TYPE_BLACK

	if slot2 == slot1_0.PANEL_TYPE_BLACK then
		slot0_1.panel = slot0_1.panelBlack
	elseif slot2 == slot1_0.PANEL_TYPE_PINK then
		slot0_1.panel = slot0_1.panelPink
	end

	setActive(slot0_1.panelBlack, slot2 == slot1_0.PANEL_TYPE_BLACK)
	setActive(slot0_1.panelPink, slot2 == slot1_0.PANEL_TYPE_PINK)

	if not slot4 then
		slot6_1 = slot0_0.UIMgr.GetInstance()

		slot6_1:BlurPanel(slot0_1.panel, setmetatable({
			staticBlur = true
		}, {
			__index = slot3
		}))
	end

	slot6_1 = function()
		slot0_1:Dispose()
	end

	onButton(slot0_1, slot0_1.panel:Find("main/top/btnBack"), slot6_1)
	onButton(slot0_1, slot0_1.panel:Find("main/buttons/weibo"), function ()
		slot6_1()
	end)
	onButton(slot0_1, slot0_1.panel:Find("main/buttons/weixin"), function ()
		slot6_1()
	end)

	if PLATFORM_CODE == PLATFORM_KR then
		onButton(slot0_1, slot0_1.panel:Find("main/buttons/facebook"), function ()
			slot0_0.SdkMgr.GetInstance():ShareImg(slot0_1.screenshotPath)
			slot6_1()
		end)
	end
end

slot1_0.Dispose = function(slot0)
	slot0.go:SetActive(false)

	if slot0.panel and not slot0.noBlur then
		slot0_0.UIMgr.GetInstance():UnOverlayPanel(slot0.panel, slot0.tr)
	end

	slot0_0.AutoLoaderMgr.GetInstance():ReleaseAutoLoader(tostring(slot0._loader))

	slot0._loader = nil

	slot0_0.DelegateInfo.Dispose(slot0)

	slot0.go = nil
	slot0.tr = nil
	slot0.panel = nil
end

slot1_0.SaveImageWithBytes = function(slot0, slot1)
	BackYardThemeTempalteUtil.CheckSaveDirectory()
	System.IO.File.WriteAllBytes(slot0.screenshotPath, slot1)
end

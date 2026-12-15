local slot0, slot2, slot1_0, slot3_0
slot0 = class("FulankelinMainPage", import("view.base.BaseActivityPage"))
slot1_0 = 71122
slot2 = ActivityConst.Valleyhospital_ACT_ID
slot3_0 = ActivityConst.Valleyhospital_ACT_ID

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.ad = slot1:Find("AD")
	slot0_1.btnCollect = findTF(slot0_1.ad, "btnCollect")
	slot0_1.btnSkin = findTF(slot0_1.ad, "btnSkin")
	slot0_1.btnSkinText = findTF(slot0_1.btnSkin, "bgTime/text")
	slot0_1.btnAct = findTF(slot0_1.ad, "btnAct")
	slot0_1.btnActText = findTF(slot0_1.btnAct, "bgTime/text")
	slot0_1.btnBuild = findTF(slot0_1.ad, "btnBuild")
	slot0_1.btnBuildText = findTF(slot0_1.btnBuild, "bgTime/text")
	slot1 = GetComponent(slot0_1.btnCollect, typeof(Image))

	slot1:SetNativeSize()

	slot1 = GetComponent(slot0_1.btnSkin, typeof(Image))

	slot1:SetNativeSize()

	slot1 = GetComponent(slot0_1.btnAct, typeof(Image))

	slot1:SetNativeSize()

	slot1 = GetComponent(slot0_1.btnBuild, typeof(Image))

	slot1:SetNativeSize()
	onButton(slot0_1, slot0_1.btnCollect, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.WORLD_COLLECTION, {
			page = WorldMediaCollectionScene.PAGE_ALBUM
		})
	end)
	onButton(slot0_1, slot0_1.btnSkin, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnAct, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CLUE_MAP)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnBuild, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD
		})
	end, SFX_CONFIRM)
end

slot0.OnDataSetting = function(slot0)
end

slot0.OnFirstFlush = function(slot0)
	slot0:updateUI()
end

slot0.OnUpdateFlush = function(slot0)
	slot0:updateUI()
end

slot0.updateUI = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1, slot2 = pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(slot1_0).time)
	slot3 = nil

	if slot2 then
		slot3 = skinCommdityTimeStamp(pg.TimeMgr.GetInstance():Table2ServerTime(slot2))
	end

	slot4, slot5 = pg.TimeMgr.GetInstance():inTime(pg.activity_template[slot3_0].time)
	slot6 = nil

	if slot5 then
		slot6 = skinCommdityTimeStamp(pg.TimeMgr.GetInstance():Table2ServerTime(slot5))
	end

	if slot3 then
		setText(slot0.btnSkinText, slot3)
	else
		setActive(findTF(slot0.btnSkin, "bgTime"), false)
	end

	setText(slot0.btnActText, "")

	if slot6 then
		setText(slot0.btnBuildText, slot6)
	else
		setActive(findTF(slot0.btnBuild, "bgTime"), false)
	end
end

return slot0

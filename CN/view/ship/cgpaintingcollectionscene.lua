local slot0_0, slot1_0
slot0_0 = class("CGPaintingCollectionScene", import("..base.BaseUI"))
slot1_0 = 9

slot0_0.getUIName = function(slot0)
	return "CGPaintingCollectionUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in ipairs(CgSkin.GetCgConfigList()) do
		table.insert(slot1, "cgpaintingicon/" .. slot7.prefab)
		table.insert(slot1, "cgpaintingvitaeicon/" .. slot7.prefab)
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0)
	slot0._cgPaintingConfigList = CgSkin.GetCgConfigList()
	slot0._initGridCount = math.max(#slot0._cgPaintingConfigList, slot1_0)
end

slot0_0.didEnter = function(slot0_1)
	local slot4, slot5
	slot0_1._ad = findTF(slot0_1._tf, "ad")
	slot0_1._emptyTF = findTF(slot0_1._ad, "empty")
	slot0_1._listTF = findTF(slot0_1._ad, "list")
	slot0_1._listContent = findTF(slot0_1._listTF, "ScoreView/Viewport/Content")
	slot0_1._listGridTpl = findTF(slot0_1._listContent, "grid_tpl")

	setActive(slot0_1._listGridTpl, false)

	slot4 = "cg_skin_title"

	setText(findTF(slot0_1._ad, "top/title/Text"), i18n(slot4))

	slot0_1._grids = {}

	for slot4 = 1, slot0_1._initGridCount do
		slot5 = cloneTplTo(slot0_1._listGridTpl, slot0_1._listContent)

		setActive(slot5, true)
		table.insert(slot0_1._grids, slot5)
	end

	onButton(slot0_1, findTF(slot0_1._ad, "top/closeBtn"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1._ad, "top/homeBtn"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_UI_HOME_SELECT)
	slot0_1:updateUI()
end

slot0_0.updateUI = function(slot0)
	if 1 == 0 then
		slot0:setPageEmpty(true)

		return
	else
		slot0:setPageEmpty(false)
	end

	for slot5 = 1, #slot0._grids do
		if slot5 <= #slot0._cgPaintingConfigList then
			slot0:setGridData(slot0._grids[slot5], slot0._cgPaintingConfigList[slot5])
		else
			slot0:setGridData(slot0._grids[slot5], nil)
		end
	end
end

slot0_0.setGridData = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot10, slot9_1
	if not slot1 then
		return
	end

	if not slot2_1 then
		slot0_1:setGridEmpty(slot1, true)

		return
	end

	slot0_1:setGridEmpty(slot1, false)

	slot3 = false
	slot4 = findTF(slot1, "ad/buy")
	slot5 = findTF(slot1, "ad/select")
	slot6 = getProxy(PlayerProxy):getRawData()

	setActive(slot4, (slot2_1.pay_id and slot2_1.pay_id > 0 or false) and not slot6:ExistCgId(slot2_1.id))
	setActive(slot5, slot6:ExistCgId(slot2_1.id))

	if slot2_1.scene then
		onButton(slot0_1, slot4, function ()
			if CgSkin.GetCgSkinShopInTime(slot2_1.id) then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE[slot2_1.scene[1]], slot2_1.scene[2])
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("cg_skin_shop_buy_time_out"))
			end
		end, SFX_CONFIRM)
	end

	onButton(slot0_1, slot5, function ()
		pg.m02:sendNotification(GAME.CHANGE_CG_PAINTING, {
			id = slot2_1.id
		})
		slot0_1:closeView()
	end, SFX_CONFIRM)

	slot9_1 = findTF(slot1, "ad/cg")

	LoadSpriteAsync("cgpaintingicon/" .. slot2_1.prefab, "", function (slot0)
		if not IsNil(slot9_1) then
			slot9_1:GetComponent(typeof(Image)).sprite = slot0
		end
	end)

	slot10 = findTF(slot1, "ad/cg/image")
end

slot0_0.setGridEmpty = function(slot0, slot1, slot2)
	setActive(findTF(slot1, "ad"), not slot2)
	setActive(findTF(slot1, "empty"), slot2)
end

slot0_0.setPageEmpty = function(slot0, slot1)
	setActive(slot0._emptyTF, slot1)
	setActive(slot0._listTF, not slot1)
end

slot0_0.willExit = function(slot0)
end

return slot0_0

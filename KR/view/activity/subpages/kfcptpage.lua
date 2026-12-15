local slot0_0
slot0_0 = class("KFCPTPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.SpineCharName = {
	"lafei_11",
	"lingbo_14"
}
slot0_0.SpineCharActionName = "stand_normal"
slot0_0.SpineShopActionSpeed = {
	0.8,
	1,
	1.2
}

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.bg:Find("sdBtn"), function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3, slot6, slot7_2
		slot0 = {}
		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
			{
				slot1.type,
				slot1.id,
				slot1.count
			}
		})

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})
			slot0_1:SetLocalData()
		end)
	end, SFX_PANEL)

	slot0_1.sdContainer = slot0_1.bg:Find("sdcontainer")
	slot0_1.sdSpine = nil
	slot0_1.sdName = slot0_1.GetRandomName()
	slot0_1.sdSpineLRQ = GetSpineRequestPackage.New(slot0_1.sdName, function (slot0)
		local slot1
		SetParent(slot0, slot0_1.sdContainer)

		slot0_1.sdSpine = slot0
		slot0_1.sdSpine.transform.localScale = Vector3.one
		slot1 = slot0_1.sdSpine:GetComponent("SpineAnimUI")

		if slot1 then
			slot1:SetAction(slot0_0.SpineCharActionName, 0)
		end

		slot0_1.sdSpineLRQ = nil
	end):Start()
	slot0_1.shopSpine = slot0_1.bg:Find("shop/shop")
	slot0_1.shopAnim = slot0_1.shopSpine:GetComponent("SpineAnimUI")
	slot0_1.shopGraphic = slot0_1.shopSpine:GetComponent("SkeletonGraphic")

	slot0_1.shopAnim:SetAction("normal", 0)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, (slot3 >= 1 and setColorStr(slot1, "#ffc563") or slot1) .. "/" .. slot2)

	if slot0.ptData:CanGetMorePt() then
		slot0:GetLocalData()

		if slot0.finishCount == 0 then
			slot0.shopAnim:SetAction("normal", 0)
		else
			slot0.shopAnim:SetAction("action", 0)

			slot0.shopGraphic.timeScale = slot0_0.SpineShopActionSpeed[slot0.finishCount]
		end
	else
		slot0.shopAnim:SetAction("action", 0)

		slot0.shopGraphic.timeScale = slot0_0.SpineShopActionSpeed[#slot0_0.SpineShopActionSpeed]
	end
end

slot0_0.GetLocalData = function(slot0)
	slot0.playerId = getProxy(PlayerProxy):getData().id
	slot1 = pg.TimeMgr.GetInstance()
	slot0.curDay = slot1:DiffDay(slot0.ptData.startTime, slot1:GetServerTime()) + 1
	slot0.finishCount = PlayerPrefs.GetInt("kfc_pt_" .. slot0.playerId .. "_day_" .. slot0.curDay)
end

slot0_0.SetLocalData = function(slot0)
	local slot1
	slot0.finishCount = slot0.finishCount + 1
	slot1 = #slot0_0.SpineShopActionSpeed
	slot0.finishCount = slot0.finishCount < slot1 and slot0.finishCount or slot1

	PlayerPrefs.SetInt("kfc_pt_" .. slot0.playerId .. "_day_" .. slot0.curDay, slot0.finishCount)
	PlayerPrefs.Save()
end

slot0_0.GetRandomName = function()
	return slot0_0.SpineCharName[math.random(#slot0_0.SpineCharName)]
end

slot0_0.OnDestroy = function(slot0)
	if slot0.sdSpineLRQ then
		slot0.sdSpineLRQ:Stop()

		slot0.sdSpineLRQ = nil
	end

	if slot0.sdSpine then
		slot0.sdSpine.transform.localScale = Vector3.one

		pg.PoolMgr.GetInstance():ReturnSpineChar(slot0.sdName, slot0.sdSpine)

		slot0.sdSpine = nil
		slot0.sdName = nil
	end
end

return slot0_0

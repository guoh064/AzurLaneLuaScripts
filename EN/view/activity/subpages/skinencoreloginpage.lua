slot0 = class("SkinEncoreLoginPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.rtSkinCoupon = slot0._tf:Find("AD/skin_coupon")
	slot0.rtLogin = slot0._tf:Find("AD/login")
	slot0.btnShop = slot0._tf:Find("AD/btn_shop")
	slot0.btnGift = slot0._tf:Find("AD/btn_gift")
	slot0.btnHelp = slot0._tf:Find("AD/btn_help")
end

slot0.OnDataSetting = function(slot0)
	local slot1
	slot0.couponItemId = slot0.activity:getConfig("config_client").item_id
	slot0.couponGet = slot0.activity:getData1()
	slot1 = getProxy(ActivityProxy):getActivityById(Item.getConfigData(slot0.couponItemId).link_id)
	slot0.couponCount = slot1 and not slot1:isEnd() and slot1:GetCanUsageCnt() or 0
	slot0.subActivity = getProxy(ActivityProxy):getActivityById(slot0.activity:getConfig("config_client").sub_act_id)
	slot0.nday = slot0.subActivity.data3
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.subActivity:getConfig("config_data")

	return updateActivityTaskStatus(slot0.subActivity)
end

slot0.GetPageLink = function(slot0)
	return {
		slot0.activity:getConfig("config_client").sub_act_id
	}
end

slot0.OnFirstFlush = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot8
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1:GetTips()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnShop, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP, {
			page = NewSkinShopScene.PAGE_RETURN
		})
	end, SFX_PANEL)

	slot4 = function()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CHARGE, {
			wrap = slot0_1:GetGiftShopType()
		})
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.btnGift, slot4, slot5)

	for slot4, slot5 in ipairs(slot0_1.taskGroup) do
		local slot7_1, slot9_1
		slot6 = slot5[1]
		slot7_1 = slot0_1.taskProxy:getTaskVO(slot6)
		slot7_1 = slot7_1 or Task.New({
			id = slot6
		})
		slot8 = slot0_1.rtLogin:GetChild(slot4 - 1)

		setText(slot8:Find("day/Text"), "DAY" .. slot4)

		slot9_1 = Drop.Create(slot7_1:getConfig("award_display")[1])

		updateDrop(slot8:Find("IconTpl"), slot9_1)
		onButton(slot0_1, slot8:Find("get"), function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot7_1)
		end, SFX_CONFIRM)
		onButton(slot0_1, slot8, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot9_1)
		end)
	end

	slot3 = slot0_1.rtSkinCoupon

	onButton(slot0_1, slot3:Find("icon/get"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("shop_new_coupon_tip3"),
			onYes = function ()
				slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.activity.id
				})
			end
		})
	end, SFX_CONFIRM)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot7, slot8, slot9, slot10, slot13, slot2_1
	slot1 = false

	for slot5, slot6 in ipairs(slot0_1.taskGroup) do
		slot7 = slot6[1]
		slot8 = slot0_1.taskProxy:getTaskVO(slot7)
		slot8 = slot8 or Task.New({
			id = slot7
		})
		slot9 = slot0_1.rtLogin:GetChild(slot5 - 1)
		slot10 = slot8:isReceive()
		slot13 = slot9

		setActive(slot9.Find(slot13, "got"), slot10 or slot5 < slot0_1.nday)
		setActive(slot9:Find("get"), not slot1 and not slot10 and slot5 == slot0_1.nday)

		slot1 = slot1 or isActive(slot9:Find("get"))
	end

	slot2_1 = Drop.New({
		type = 8,
		id = slot0_1.couponItemId,
		count = slot0_1.couponGet
	})

	onButton(slot0_1, slot0_1.rtSkinCoupon:Find("icon"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_CONFIRM)
	updateDrop(slot0_1.rtSkinCoupon:Find("icon/IconTpl"), slot2_1)
	setActive(slot0_1.rtSkinCoupon:Find("icon/get"), slot0_1.couponGet > 0)
	setText(slot0_1.rtSkinCoupon:Find("count"), i18n("SkinDiscount_Got", slot0_1:GetCouponCountText()))
	setActive(slot0_1.rtSkinCoupon:Find("icon/get"), slot0_1.couponGet > 0)
end

slot0.GetTips = function(slot0)
	return pg.gametip.SkinDiscountHelp_School.tip
end

slot0.GetCouponCountText = function(slot0)
	return slot0.couponCount
end

slot0.GetGiftShopType = function(slot0)
	return ChargeScene.TYPE_GIFT
end

return slot0

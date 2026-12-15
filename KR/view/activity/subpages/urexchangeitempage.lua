slot0 = class("UrExchangeItemPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.exchangeBtn = slot1:Find("AD/exchange")
	slot1 = slot0_1._tf
	slot0_1.exchangeTip = slot1:Find("AD/exchange/tip")
	slot1 = slot0_1._tf
	slot0_1.battleBtn = slot1:Find("AD/battle")
	slot1 = slot0_1._tf
	slot0_1.taskBtn = slot1:Find("AD/task")
	slot1 = slot0_1._tf
	slot0_1.progress = slot1:Find("AD/progress/Image")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("AD/Text")
	slot0_1.progressTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.itemTF = slot1:Find("AD/item")
	slot1 = slot0_1._tf
	slot0_1.helpBtn = slot1:Find("AD/help")
	slot1 = slot0_1._tf
	slot0_1.moreBtn = slot1:Find("AD/more")

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ur_exchange_help_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.moreBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ur_exchange_help_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exchangeBtn, function ()
		local slot1, slot2
		slot1, slot2 = pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "FragmentShop")

		if not slot1 then
			pg.TipsMgr.GetInstance():ShowTips(slot2)

			return
		end

		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER_STEEET, {
			warp = NewShopsScene.TYPE_FRAGMENT
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
end

slot0.OnFirstFlush = function(slot0)
	slot1 = pg.gameset.urpt_chapter_max.description
	slot2 = slot1[1]
	slot3 = slot1[2]
	slot4 = getProxy(BagProxy):GetLimitCntById(slot2)
	slot0.progressTxt.text = slot4 .. "/" .. slot3

	setFillAmount(slot0.progress, slot4 / slot3)
	updateDrop(slot0.itemTF, Drop.New({
		count = 0,
		type = DROP_TYPE_ITEM,
		id = slot2
	}))
	setActive(slot0.exchangeTip, NotifyTipHelper.ShouldShowUrTip())
end

slot0.OnUpdateFlush = function(slot0)
end

slot0.OnDestroy = function(slot0)
end

return slot0

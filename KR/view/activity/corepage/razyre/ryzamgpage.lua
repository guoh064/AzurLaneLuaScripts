local slot0, slot2, slot1_0
slot0 = class("RyzaMGPage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = 43
slot2 = "temp"

slot0.OnInit = function(slot0)
	slot0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(slot1_0)
	slot0.drops = pg.mini_game[slot1_0].simple_config_data.drop_ids
	slot0.totalTimes = #slot0.drops
	slot0.useTimes = slot0.mgHubData.usedtime
	slot0.gameTimes = slot0.mgHubData.count
end

slot0.OnFirstFlush = function(slot0_1)
	local slot4, slot6
	slot0_1.btnStart = findTF(slot0_1._tf, "ad/start")
	slot0_1.btnRule = findTF(slot0_1._tf, "ad/rule")
	slot0_1.moveLeft = findTF(slot0_1._tf, "ad/moveLeft")
	slot0_1.moveRight = findTF(slot0_1._tf, "ad/moveRight")
	slot0_1.awardsTf = findTF(slot0_1._tf, "ad/awards")
	slot0_1.awardContent = findTF(slot0_1._tf, "ad/awards/content")
	slot4 = ScrollRect
	slot0_1.awardsRect = GetComponent(slot0_1.awardsTf, typeof(slot4))
	slot0_1.itemTpl = findTF(slot0_1._tf, "ad/awards/content/itemTpl")

	setActive(slot0_1.itemTpl, false)

	for slot4 = 1, #slot0_1.drops do
		local slot5_1, slot7_1
		slot5_1 = tf(Instantiate(slot0_1.itemTpl))

		setParent(slot5_1, slot0_1.awardContent)
		setActive(slot5_1, true)

		slot6 = slot0_1.drops[slot4]
		slot7_1 = {
			type = slot6[1],
			id = slot6[2],
			count = slot6[3]
		}

		updateDrop(findTF(slot5_1, "ad/IconTpl"), slot7_1)
		onButton(slot0_1, slot5_1, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot7_1)
		end, SFX_PANEL)
		GetSpriteFromAtlasAsync("ui/ryzamgpage_atlas", "day_" .. slot4, function (slot0)
			setImageSprite(findTF(slot5_1, "ad/complete"), slot0, true)
		end)
		GetSpriteFromAtlasAsync("ui/ryzamgpage_atlas", "day_c_" .. slot4, function (slot0)
			setImageSprite(findTF(slot5_1, "ad/open"), slot0, true)
		end)
		setActive(findTF(slot5_1, "ad/open"), slot0_1.useTimes < slot4)
		setActive(findTF(slot5_1, "ad/complete"), slot4 <= slot0_1.useTimes)
		setActive(findTF(slot5_1, "ad/got"), slot4 <= slot0_1.useTimes)
	end

	onButton(slot0_1, slot0_1.btnStart, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_0)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnRule, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ryza_mini_game.tip
		})
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.moveRight, function ()
		local slot0
		slot0 = slot0_1.awardsRect.normalizedPosition.x + 1 / (slot0_1.totalTimes - 4)

		if slot0 <= 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.awardsRect, slot0, 0)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.moveLeft, function ()
		local slot0
		slot0 = slot0_1.awardsRect.normalizedPosition.x - 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.awardsRect, slot0, 0)
	end, SFX_CONFIRM)
	scrollTo(slot0_1.awardsRect, 1 - (slot0_1.totalTimes - 4 < 0 and 0 or slot0_1.totalTimes - 4) / (slot0_1.totalTimes - 4), 0)
end

slot0.willExit = function(slot0)
end

return slot0

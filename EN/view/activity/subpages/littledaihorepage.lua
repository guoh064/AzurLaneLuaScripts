local slot0_0
slot0_0 = class("LittleDaihoRePage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot1 = slot0.bg:Find("step_content")
	slot0.itemList = UIItemList.New(slot1, slot1:Find("tpl"))
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3, slot6, slot7_2
		if slot0_1.inLT then
			return
		end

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

		table.insert(slot0, function (slot0)
			local slot1
			slot0_1.inLT = true
			slot1 = cloneTplTo(slot0_1.itemList.container:Find("tpl"), slot0_1.itemList.container)

			setLocalScale(slot1, Vector2.zero)
			LeanTween.scale(slot1, Vector3.one, 0.6):setEase(LeanTweenType.easeInBack):setOnComplete(System.Action(slot0))
		end)
		table.insert(slot0, function (slot0)
			LeanTween.delayedCall(0.2, System.Action(slot0))
		end)
		seriesAsync(slot0, function ()
			local slot0, slot1
			slot0_1.inLT = false
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("littleTaihou_npc")
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)
	slot0.itemList:align(slot0.ptData:GetLevel())

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, (slot3 >= 1 and setColorStr(slot1, "#9F413AFF") or slot1) .. "/" .. slot2)
end

return slot0_0

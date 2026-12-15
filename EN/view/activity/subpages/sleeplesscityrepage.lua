local slot0_0
slot0_0 = class("SleeplessCityRePage", import(".TemplatePage.PtTemplatePage"))
slot0_0.COLOR = "#BD3F40"

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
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
				arg1 = slot1,
				callback = function ()
					slot0_1:OnUpdateFlush()
				end
			})
		end)
	end, SFX_PANEL)
	slot0_1:OnUpdateFlush()
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot8_1
	slot1 = slot0_1.activity:getConfig("config_client").story

	if slot0_1.level and checkExist(slot1, {
		slot0_1.level
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot1[slot0_1.level][1])
	end

	slot0_1.level = slot0_1.ptData:getTargetLevel()

	if slot0_1.step then
		slot2, slot3, slot4 = slot0_1.ptData:GetLevelProgress()

		setText(slot0_1.step, slot2 .. "/" .. slot3)
	end

	slot2, slot3, slot4 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progress, (slot4 >= 1 and setColorStr(slot2, COLOR_GREEN) or setColorStr(slot2, slot0_0.COLOR)) .. "/" .. slot3)
	setSlider(slot0_1.slider, 0, 1, slot4)

	slot5 = slot0_1.ptData:CanGetAward()
	slot6 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot5 and slot6)
	setActive(slot0_1.getBtn, slot5)
	setActive(slot0_1.gotBtn, not slot6)

	slot8_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot8_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot8_1)
	end, SFX_PANEL)
	setText(slot0_1.bg:Find("description"), i18n("activity_victory"))

	if not slot6 and slot4 >= 1 and not slot5 then
		slot0_1.level = slot0_1.level + 1
	end
end

return slot0_0

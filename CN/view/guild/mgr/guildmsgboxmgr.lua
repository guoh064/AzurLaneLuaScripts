local slot0_0
pg = pg or {}
pg.GuildMsgBoxMgr = singletonClass("GuildMsgBoxMgr")
slot0_0 = pg.GuildMsgBoxMgr
slot0_0.UI_PATH = "ui/GuildMsgBoxUI"

slot0_0.Init = function(slot0_1, slot1_1)
	pg.UIMgr.GetInstance():LoadingOn()
	seriesAsync({
		function (slot0)
			SplitPackConst.DownloadByLuaArr({
				slot0_0.UI_PATH
			}, slot0)
		end,
		function ()
			LoadAnyAsync("ui/GuildMsgBoxUI", "", typeof(GameObject), function (slot0)
				if IsNil(slot0) then
					warning("GuildMsgBoxMgr: load " .. slot0_0.UI_PATH .. " failed")
					pg.UIMgr.GetInstance():LoadingOff()

					return
				end

				pg.DelegateInfo.New(slot0_1)

				slot0_1._go = slot0

				slot0_1._go:SetActive(false)

				slot0_1._tf = slot0_1._go.transform
				slot0_1.UIOverlay = GameObject.Find("Overlay/UIOverlay")

				slot0_1._go.transform:SetParent(slot0_1.UIOverlay.transform, false)

				slot0_1.confirmBtn = findTF(slot0_1._go, "frame/confirm_btn")
				slot0_1.cancelBtn = findTF(slot0_1._go, "frame/cancel_btn")

				setText(slot0_1.cancelBtn:Find("Text"), i18n("text_iknow"))
				setText(slot0_1.confirmBtn:Find("Text"), i18n("text_forward"))

				slot0_1.contextTxt = findTF(slot0_1._go, "frame/content/Text"):GetComponent(typeof(Text))

				pg.UIMgr.GetInstance():LoadingOff()

				slot0_1.isInited = true

				if slot1_1 then
					slot1_1()
				end
			end)
		end
	})
end

slot0_0.Notification = function(slot0_1, slot1_1)
	assert(slot1_1.condition)

	if slot1_1.condition() then
		if not slot0_1.isInited then
			slot0_1:Init(function ()
				slot0_1:RefreshView(slot1_1)
			end)
		else
			slot0_1:RefreshView(slot1_1)
		end
	elseif slot1_1.OnNo then
		slot1_1.OnNo()
	end
end

slot0_0.RefreshView = function(slot0_1, slot1_1)
	local slot2
	slot0_1.settings = slot1_1

	setActive(slot0_1._tf, true)

	slot0_1.contextTxt.text = slot1_1.content or ""

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot1_1.OnYes then
			slot1_1.OnYes()
		end

		slot0_1:Close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		if slot1_1.OnNo then
			slot1_1.OnNo()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot1_1.OnNo then
			slot1_1.OnNo()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1._go, "frame/close"), function ()
		if slot1_1.OnNo then
			slot1_1.OnNo()
		end

		slot0_1:Hide()
	end, SFX_PANEL)

	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1._tf, {
		blurCamList = slot1_1.blurCamList
	})
	slot0_1._tf:SetAsLastSibling()
end

slot0_0.Close = function(slot0)
	if slot0._tf and isActive(slot0._tf) then
		slot0.settings = nil

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.UIOverlay)
		setActive(slot0._tf, false)
	end
end

slot0_0.Hide = function(slot0)
	if slot0._tf and isActive(slot0._tf) and slot0.settings.OnHide then
		slot0.settings.OnHide()
	end

	slot0:Close()
end

slot0_0.Destroy = function(slot0)
	if slot0.isInited then
		pg.DelegateInfo.Dispose(slot0)

		slot0.isInited = nil

		Destroy(slot0._go)
	end
end

slot0_0.NotificationForGuildEvent = function(slot0, slot1)
	local slot2
	slot2 = getProxy(GuildProxy):getRawData()

	if slot2 then
		local slot3_1
		slot3_1 = slot2:GetActiveWeeklyTask()

		if slot3_1 and slot1.id == slot3_1:GetPresonTaskId() then
			slot0:Notification({
				condition = function ()
					return slot3_1:SamePrivateTaskType(GuildTask.PRIVATE_TASK_TYPE_EVENT) and slot3_1:PrivateBeFinished()
				end,
				content = i18n("guild_mission_complate", slot3_1:GetPrivateTaskName()),
				OnYes = function ()
					pg.m02:sendNotification(GuildMainMediator.SWITCH_TO_OFFICE)
				end
			})
		end
	end
end

slot0_0.OnBeginBattle = function(slot0)
	local slot1, slot2, slot3
	if not getProxy(GuildProxy) then
		return
	end

	slot1 = getProxy(GuildProxy):getRawData()

	if slot1 then
		slot3 = slot1
		slot2 = slot1.GetActiveWeeklyTask(slot3)
		slot0.taskFinished = slot2 and slot2:PrivateBeFinished() and slot2:SamePrivateTaskType(GuildTask.PRIVATE_TASK_TYPE_BATTLE)

		print("taskFinished : ", slot0.taskFinished)
	end
end

slot0_0.OnFinishBattle = function(slot0, slot1)
	local slot2, slot3
	if not getProxy(GuildProxy) then
		return
	end

	slot2 = getProxy(GuildProxy):getRawData()

	if slot2 and slot1 and SYSTEM_SCENARIO <= slot1.system and slot1.system <= SYSTEM_WORLD then
		slot3 = slot2:GetActiveWeeklyTask()
		slot4 = slot3 and slot3:PrivateBeFinished() and slot3:SamePrivateTaskType(GuildTask.PRIVATE_TASK_TYPE_BATTLE)

		if not slot0.taskFinished and slot4 then
			slot0.shouldShowBattleTip = true
		end
	end

	slot0.taskFinished = nil
end

slot0_0.NotificationForBattle = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.shouldShowBattleTip then
		local slot3_1
		slot2 = getProxy(GuildProxy)
		slot3_1 = slot2
		slot2 = slot2.getRawData(slot3_1)
		slot3_1 = slot2 and slot2:GetActiveWeeklyTask()

		if slot3_1 then
			local slot4_1
			slot4_1 = false

			seriesAsync({
				function (slot0_2)
					slot0_1:SubmitTask(function (slot0, slot1, slot2)
						slot4_1 = slot0

						slot0_2()
					end)
				end,
				function (slot0)
					local slot1, slot2, slot3
					slot1 = slot4_1 and "\n" .. i18n("guild_task_autoaccept_2", slot3_1:GetPrivateTaskName()) or ""
					slot2 = getProxy(ChapterProxy):getActiveChapter()
					slot3 = {
						pg.UIMgr.CameraLevel
					}

					if slot2 and slot2:CheckChapterWin() then
						slot3 = nil
					end

					slot0_1:Notification({
						condition = function ()
							return true
						end,
						content = i18n("guild_mission_complate", slot3_1:GetPrivateTaskName()) .. slot1,
						OnYes = function ()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
								page = "office"
							})
						end,
						blurCamList = slot3,
						OnHide = slot1_1
					})
				end
			})
		elseif slot1_1 then
			slot1_1()
		end
	elseif slot1_1 then
		slot1_1()
	end

	slot0_1.shouldShowBattleTip = nil
end

slot0_0.NotificationForDailyBattle = function(slot0_1)
	local slot1
	if slot0_1.shouldShowBattleTip then
		local slot2_1
		slot1 = getProxy(GuildProxy)
		slot2_1 = slot1
		slot1 = slot1.getRawData(slot2_1)
		slot2_1 = slot1 and slot1:GetActiveWeeklyTask()

		if slot2_1 then
			local slot3_1
			slot3_1 = false

			seriesAsync({
				function (slot0_2)
					slot0_1:SubmitTask(function (slot0, slot1, slot2)
						slot3_1 = slot0

						slot0_2()
					end)
				end,
				function ()
					slot0_1:Notification({
						condition = function ()
							return true
						end,
						content = i18n("guild_mission_complate", slot2_1:GetPrivateTaskName()) .. (slot3_1 and "\n" .. i18n("guild_task_autoaccept_2", slot2_1:GetPrivateTaskName()) or ""),
						OnYes = function ()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
								page = "office"
							})
						end
					})
				end
			})
		end
	end

	slot0_1.shouldShowBattleTip = nil
end

slot0_0.NotificationForWorld = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.shouldShowBattleTip then
		local slot3_1
		slot2 = getProxy(GuildProxy)
		slot3_1 = slot2
		slot2 = slot2.getRawData(slot3_1)
		slot3_1 = slot2 and slot2:GetActiveWeeklyTask()

		if slot3_1 then
			local slot4_1
			slot4_1 = false

			seriesAsync({
				function (slot0_2)
					slot0_1:SubmitTask(function (slot0, slot1, slot2)
						slot4_1 = slot0

						slot0_2()
					end)
				end,
				function ()
					slot0_1:Notification({
						condition = function ()
							return true
						end,
						content = i18n("guild_mission_complate", slot3_1:GetPrivateTaskName()) .. (slot4_1 and "\n" .. i18n("guild_task_autoaccept_2", slot3_1:GetPrivateTaskName()) or ""),
						OnYes = function ()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
								page = "office"
							})
						end,
						OnHide = slot1_1
					})
				end
			})
		elseif slot1_1 then
			slot1_1()
		end
	elseif slot1_1 then
		slot1_1()
	end

	slot0_1.shouldShowBattleTip = nil
end

slot0_0.GetShouldShowBattleTip = function(slot0)
	return slot0.shouldShowBattleTip
end

slot0_0.CancelShouldShowBattleTip = function(slot0)
	slot0.shouldShowBattleTip = nil
end

slot0_0.SubmitTask = function(slot0, slot1_1)
	local slot2, slot6, slot9, slot3_1, slot4_1, slot5_1, slot8_1
	slot1_1 = slot1_1 or function ()
	end
	slot2 = getProxy(GuildProxy)
	slot3_1 = slot2
	slot2 = slot2.getRawData(slot3_1)

	if not slot2 then
		slot3_1 = slot1_1

		slot3_1()

		return
	end

	slot3_1 = slot2 and slot2:GetActiveWeeklyTask()

	if not slot3_1 then
		slot1_1()

		return
	end

	if slot3_1 and slot3_1:isFinished() then
		slot1_1()

		return
	end

	slot4_1 = slot3_1:GetPresonTaskId()
	slot5_1 = getProxy(TaskProxy)
	slot6 = slot5_1:getTaskById(slot4_1)
	slot6 = slot6 or slot5_1:getFinishTaskById(slot4_1)

	if slot6 and not slot6:isFinish() then
		slot1_1()

		return
	end

	if not slot2:hasWeeklyTaskFlag() then
		slot1_1(false, false, slot4_1)

		return
	end

	slot8_1 = false
	slot9 = {}

	if slot6 and slot6:isFinish() and not slot6:isReceive() then
		table.insert(slot9, function (slot0_2)
			pg.m02:sendNotification(GAME.SUBMIT_TASK, slot4_1, function (slot0)
				slot8_1 = slot0

				slot0_2()
			end)
		end)
	end

	table.insert(slot9, function (slot0)
		local slot1
		slot1 = slot5_1:getTaskById(slot4_1) or slot5_1:getFinishTaskById(slot4_1)

		if slot3_1 and not slot3_1:isFinished() and (not slot1 or slot1 and slot1:isFinish() and slot1:isReceive()) then
			pg.m02:sendNotification(GAME.TRIGGER_TASK, slot4_1, slot0)
		else
			slot0()
		end
	end)
	seriesAsync(slot9, function ()
		slot1_1(slot5_1:getTaskById(slot4_1) ~= nil, slot8_1, slot4_1)
	end)
end

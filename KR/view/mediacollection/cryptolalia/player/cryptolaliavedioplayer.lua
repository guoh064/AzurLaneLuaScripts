local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
slot0 = class("CryptolaliaVedioPlayer")
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5

slot6_0 = function(slot0)
	return PathMgr.getAssetBundle("originsource/cipher/" .. slot0 .. ".txt")
end

slot7_0 = function(slot0)
	return PathMgr.getAssetBundle("originsource/cipher/" .. slot0 .. ".cpk")
end

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.root = slot1
	slot0.state = slot1_0

	if not slot0.handle then
		slot0.handle = UpdateBeat:CreateListener(slot0.Update, slot0)
	end

	slot0.text = nil
	slot0.subtile = nil
	slot0.player = nil
	slot0.nowTime = nil
	slot0.endTime = nil

	UpdateBeat:AddListener(slot0.handle)
end

slot0.Play = function(slot0_1, slot1_1, slot2, slot3)
	if not slot0_1:CheckCpkAndSubtitle(slot1_1, next) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("资源不存在"))

		return
	end

	slot0_1.captionsColor = slot2
	slot0_1.onExit = slot3

	seriesAsync({
		function (slot0)
			slot0_1:DownloadCpkAndSubtitle(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:LoadVedioPlayer(slot1_1, slot0)
		end
	}, function ()
		slot0_1:RegisterEvent()
	end)
end

slot0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.playBtn, function ()
		if not slot0_1.player then
			return
		end

		slot0_1:_Play()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if not slot0_1.player then
			return
		end

		if slot0_1.onExit then
			slot0_1.onExit()
		end

		slot0_1:Stop()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._go, function ()
		slot0_1:Pause()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.loop, function (slot0)
		getProxy(CryptolaliaProxy):SetLoop(slot0)
		setActive(slot0_1.loopOn, slot0)
		setActive(slot0_1.loopOff, not slot0)
	end)
	triggerToggle(slot0_1.loop, getProxy(CryptolaliaProxy):GetLoop())
end

slot0._Play = function(slot0)
	if slot0.state == slot3_0 then
		slot0.player:Pause(false)
	elseif slot0.state == slot4_0 then
		slot0.subtile = Clone(slot0.subtileBackUp)

		if slot0.targetFrame then
			slot0.player.player:SetSeekPosition(slot0.targetFrame)
		else
			slot0.player.player:SetSeekPosition(0)
		end

		slot0.player.player:Start()
	else
		slot0.subtile = Clone(slot0.subtileBackUp)

		slot0.player:PlayCpk()
	end

	setActive(slot0.playBtn, false)
	setActive(slot0.backBtn, false)
	setActive(slot0.bottom, false)

	slot0.state = slot2_0
end

slot8_0 = function(slot0)
	if not slot0.frameInfo then
		return 0
	end

	slot1 = slot0.frameInfo

	return slot1.frameNo / slot1.framerateN / slot1.framerateD * 1000000
end

slot9_0 = function(slot0, slot1)
	local slot2
	if not slot0 or #slot0 <= 0 then
		return ""
	end

	slot2 = slot0[1]

	if slot2.startTime <= slot1 and slot1 <= slot2.endTime then
		table.remove(slot0, 1)

		return slot2.content, slot2.endTime
	elseif slot2.startTime < slot1 and slot2.endTime < slot1 then
		table.remove(slot0, 1)
	end

	return ""
end

slot10_0 = function(slot0, slot1)
	local slot2
	if not slot0 or #slot0 <= 0 then
		return ""
	end

	while #slot0 > 0 do
		slot2 = slot0[1]

		if slot1 < slot2.startTime then
			return ""
		elseif slot2.startTime <= slot1 and slot1 <= slot2.endTime then
			table.remove(slot0, 1)

			return slot2.content, slot2.endTime
		elseif slot2.endTime < slot1 then
			table.remove(slot0, 1)
		end
	end
end

slot0.Pause = function(slot0_1)
	local slot1, slot2, slot3, slot4
	if slot0_1.state ~= slot2_0 then
		return
	end

	slot0_1.state = slot3_0

	setActive(slot0_1.playBtn, true)

	slot1 = slot0_1.player

	slot1:Pause(true)
	setActive(slot0_1.backBtn, true)
	setActive(slot0_1.bottom, true)

	slot2 = math.ceil(slot8_0(slot0_1.player.player))

	setText(slot0_1.nowTime, math.floor(slot2 / 60) .. ":" .. string.format("%02d", slot2 % 60))

	slot3 = slot0_1.progress
	slot3 = slot3:GetComponent(typeof(Slider))
	slot4 = slot3.onValueChanged

	slot4:RemoveAllListeners()

	slot3.value = slot2 / slot0_1.totalTime
	slot4 = slot3.onValueChanged

	slot4:AddListener(function (slot0)
		local slot1, slot5, slot2_2, slot3_2
		if slot0_1.state ~= slot4_0 then
			slot0_1.state = slot4_0
			slot0_1.totalFrames = slot0_1.player.player.movieInfo.totalFrames
		end

		slot0_1.player.player:StopForSeek()

		slot0_1.targetFrame = math.floor(slot0 * slot0_1.totalFrames)

		if slot0_1.targetFrame == slot0_1.totalFrames then
			slot0_1.targetFrame = slot0_1.totalFrames - 10
		end

		slot1 = slot0_1.totalTime * slot0

		setText(slot0_1.nowTime, math.floor(slot1 / 60) .. ":" .. string.format("%02d", slot1 % 60))

		slot0_1.subtile = Clone(slot0_1.subtileBackUp)
		slot2_2, slot3_2 = slot10_0(slot0_1.subtile, slot1)
		slot5 = slot0_1

		slot5:RemoveTimer()

		slot5 = slot0_1

		slot5:StartTimer(function ()
			slot0_1.timeStamp = nil

			slot0_1.player.player:SetSeekPosition(slot0_1.targetFrame)
			slot0_1.player.player:Start()

			slot0_1.hasStopped = false

			if slot2_2 and slot2_2 ~= "" then
				slot0_1.hideTime = slot3_2
				slot0_1.text.text = "<color=" .. slot0_1.captionsColor .. ">" .. slot2_2 .. "</color>"

				setActive(slot0_1.text.gameObject, true)
			else
				slot0_1.hideTime = nil
				slot0_1.text.text = ""

				setActive(slot0_1.text.gameObject, false)
			end
		end, 0.5)
	end)
end

slot0.Stop = function(slot0)
	slot0:Dispose()

	slot0.state = slot5_0
end

slot0.CheckCpkAndSubtitle = function(slot0, slot1, slot2)
	return PathMgr.FileExists(slot7_0(slot1)) and PathMgr.FileExists(slot6_0(slot1))
end

slot0.DownloadCpkAndSubtitle = function(slot0, slot1, slot2)
	slot2()
end

slot11_0 = function(slot0)
	local slot2, slot9, slot10, slot13
	slot2 = {}

	for slot7, slot8 in ipairs(PathMgr.ReadAllLines(slot6_0(slot0)):ToTable()) do
		slot9 = string.match(slot8, "#%d+#%d+$")
		slot10 = string.split(slot9, "#")
		slot13 = string.gsub(slot8, slot9, "")

		table.insert(slot2, {
			startTime = tonumber(slot10[2]),
			endTime = tonumber(slot10[3]),
			content = slot13
		})
	end

	return slot2
end

slot0.LoadVedioPlayer = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("Cryptolalia/" .. slot1_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = Object.Instantiate(slot0, slot0_1.root)
		slot0_1.text = slot1.transform:Find("Text"):GetComponent(typeof(Text))
		slot0_1.subtileBackUp = slot11_0(slot1_1)
		slot0_1.player = slot1.transform:Find("cpk"):GetComponent(typeof(CriManaCpkUI))
		slot0_1.playBtn = slot1.transform:Find("play")
		slot0_1.backBtn = slot1.transform:Find("back")
		slot0_1.bottom = slot1.transform:Find("bottom")
		slot0_1.nowTime = slot1.transform:Find("bottom/nowTime")
		slot0_1.endTime = slot1.transform:Find("bottom/endTime")
		slot0_1.progress = slot1.transform:Find("bottom/progress")
		slot0_1.loop = slot1.transform:Find("bottom/loop")
		slot0_1.loopOff = slot1.transform:Find("bottom/loop/off")
		slot0_1.loopOn = slot1.transform:Find("bottom/loop/on")
		slot0_1._go = slot1

		slot0_1.player:SetCpkTotalTimeCallback(function (slot0)
			slot0_1.totalTime = math.ceil(slot0)

			setText(slot0_1.endTime, math.floor(slot0_1.totalTime / 60) .. ":" .. string.format("%02d", slot0_1.totalTime % 60))
		end)
		slot0_1:_Play()
		slot2_1()
	end), true, true)
end

slot0.OnPlayEnd = function(slot0)
	if getProxy(CryptolaliaProxy):GetLoop() then
		slot0.player.player:Stop()

		slot0.subtile = Clone(slot0.subtileBackUp)

		slot0.player.player:SetSeekPosition(0)
		slot0.player:PlayCpk()
	else
		triggerButton(slot0.backBtn)
	end
end

slot0.Update = function(slot0)
	local slot1, slot2, slot3
	if slot0.text == nil or slot0.subtile == nil or slot0.player == nil or slot0.player.player.frameInfo == nil then
		return
	end

	if slot0.state == slot4_0 and slot0.player.player.frameInfo.frameNo == slot0.targetFrame and not slot0.hasStopped then
		slot0.hasStopped = true

		slot0.player.player:StopForSeek()
	end

	if slot0.state == slot3_0 or slot0.state == slot4_0 then
		return
	end

	if slot0.player.player.frameInfo.frameNo >= slot0.player.player.movieInfo.totalFrames - 1 then
		slot0:OnPlayEnd()

		return
	end

	slot1 = slot8_0(slot0.player.player)
	slot2, slot3 = slot9_0(slot0.subtile, slot1)

	if slot2 and slot2 ~= "" then
		slot0.hideTime = slot3
		slot0.text.text = "<color=" .. slot0.captionsColor .. ">" .. slot2 .. "</color>"

		setActive(slot0.text.gameObject, true)
	elseif slot0.hideTime and slot0.hideTime <= slot1 then
		slot0.text.text = ""
		slot0.hideTime = nil

		setActive(slot0.text.gameObject, false)
	end
end

slot0.Dispose = function(slot0)
	if slot0.state == slot5_0 then
		return
	end

	pg.DelegateInfo.Dispose(slot0)

	if slot0.player then
		slot0.player:SetPlayEndHandler(nil)
		slot0.player.player:Stop()
	end

	if slot0.player and not IsNil(slot0.player.gameObject) then
		Object.Destroy(slot0.player.gameObject.transform.parent.gameObject)
	end

	slot0.onExit = nil
	slot0.text = nil
	slot0.nowTime = nil
	slot0.endTime = nil
	slot0.subtile = nil
	slot0.player = nil
	slot0.hideTime = nil

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end
end

slot0.StartTimer = function(slot0, slot1, slot2)
	slot0.timer = Timer.New(slot1, slot2, 1)

	slot0.timer:Start()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()
	end
end

return slot0

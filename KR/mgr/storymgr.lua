local slot0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0
pg = pg or {}
pg.StoryMgr = singletonClass("StoryMgr")
slot0 = pg.StoryMgr
slot0.ENABLE = true

if PlayerPrefs.GetInt("storyEnable") == 1 then
	slot0.ENABLE = false
end

slot2_0 = false
slot3_0 = 1
slot4_0 = createLog("StoryMgr", LOG_STORY)
slot5_0 = pg.ship_skin_template
slot6_0 = {}
slot7_0 = {}
slot8_0 = {}

slot9_0 = function(slot0)
	slot4_0("load story: " .. slot0.id)
	table.insert(slot6_0, slot0)

	slot7_0[slot0.id] = slot0
end

slot10_0 = {
	"",
	"JP",
	"KR",
	"US"
}

slot0.GetStoryByName = function(slot0, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot10_0[PLATFORM_CODE]

	if slot1 == "index" then
		slot1 = slot1 .. slot2
	end

	slot3_1 = "GameCfg.story" .. "." .. slot1

	if Application.isEditor then
		slot6 = slot3_1

		print("Story Path:", slot6)
	end

	slot4, slot5 = pcall(function ()
		return require(slot3_1)
	end)

	if not slot4 then
		errorMsg("不存在剧情ID对应的Lua:" .. slot1)
	end

	return slot4 and slot5
end

slot0.Ctor = function(slot0)
	slot0._go = nil
end

slot11_0 = {
	BG = 3,
	ASIDE = 1,
	DIALOG = 2
}
slot12_0 = {
	RIGHT = 1,
	CENTER = 2,
	LEFT = 0
}
slot13_0 = 0.3
slot14_0 = 1

slot0.Init = function(slot0_1, slot1_1)
	local slot2
	print("initializing story manager...")

	slot2 = PoolMgr.GetInstance()

	slot2:GetUI("StoryUI", true, function (slot0)
		slot0_1._go = slot0

		slot0_1:Load()
		slot1_1()
	end)
end

slot0.Load = function(slot0)
	slot0._go:SetActive(false)

	slot0.UIOverlay = GameObject.Find("Overlay/UIOverlay")

	slot0._go.transform:SetParent(slot0.UIOverlay.transform, false)

	slot0._curtain = findTF(slot0._go, "curtain")
	slot0._curtainCG = slot0._curtain:GetComponent(typeof(CanvasGroup))
	slot0._option_tpl = findTF(slot0._go, "options_panel/options/option_tpl")
	slot1 = slot0._option_tpl

	slot1:SetParent(tf(slot0._go), false)
	SetActive(slot0._option_tpl, false)

	slot0._dialogue = findTF(slot0._go, "dialogue")
	slot0._asideContainer = findTF(slot0._go, "aside")
	slot0._asideTpl = findTF(slot0._go, "aside_txt_tpl")
	slot0._asideContainer2 = findTF(slot0._go, "aside_2")
	slot0._asideTpl2 = findTF(slot0._go, "aside_txt_tpl_2")
	slot0._asideSignDate = findTF(slot0._go, "aside_sign_date")
	slot0._bg = findTF(slot0._go, "bg")
	slot0._bg1 = findTF(slot0._go, "bg/bg_type1")
	slot0._bg2 = findTF(slot0._go, "bg/bg_type2")
	slot0._bgCG = GetOrAddComponent(slot0._bg, typeof(CanvasGroup))
	slot0._main = findTF(slot0._go, "dialogue/main")
	slot0.content = findTF(slot0._go, "dialogue/main/content")
	slot0.nextTF = findTF(slot0._go, "dialogue/main/next")
	slot0.actorLeft = findTF(slot0._go, "dialogue/actor/actor_left")
	slot0.nameLeft = findTF(slot0._go, "dialogue/main/name_left")
	slot0.actorRight = findTF(slot0._go, "dialogue/actor/actor_right")
	slot0.nameRight = findTF(slot0._go, "dialogue/main/name_right")
	slot0.actorMiddle = findTF(slot0._go, "dialogue/actor/actor_middle")
	slot0.actors = {
		slot0.actorLeft,
		slot0.actorRight,
		slot0.actorMiddle
	}
	slot0.options = findTF(slot0._go, "options_panel")
	slot0.optionsCg = slot0.options:GetComponent(typeof(CanvasGroup))
	slot0.optionsContainer = findTF(slot0._go, "options_panel/options")
	slot0.optionsBg = findTF(slot0._go, "options_panel/bg")
	slot0.skipBtn = findTF(slot0._go, "skip_button")
	slot0.typeWriter = slot0.content:GetComponent(typeof(Typewriter))
	slot0._subBg = findTF(slot0._bg, "sub")

	setActive(slot0._subBg, false)

	slot0._effectPanel = findTF(slot0._go, "effect")
	slot0._effectCG = GetOrAddComponent(slot0._effectPanel, "CanvasGroup")
	slot0._flash = findTF(slot0._go, "flash")
	slot0._flashCG = slot0._flash:GetComponent(typeof(CanvasGroup))
	slot0.effectObjs = {}
	slot0.posActorLeft = slot0.actorLeft.localPosition
	slot0.posActorMiddle = slot0.actorMiddle.localPosition
	slot0.posActorRight = slot0.actorRight.localPosition
	slot0.material1 = findTF(slot0._go, "material1"):GetComponent(typeof(Image)).material
	slot0.material2 = findTF(slot0._go, "material2"):GetComponent(typeof(Image)).material
end

slot0.IsPlayed = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(PlayerProxy)

	if slot3 then
		return slot3:getData():IsPlayed(slot1, slot2)
	end

	return false
end

slot0.Reset = function(slot0)
end

slot0.hideEffects = function(slot0)
	local slot5
	for slot4 = 1, slot0._effectPanel.childCount do
		slot5 = slot0._effectPanel:GetChild(slot4 - 1)

		if slot5 then
			setActive(slot5, false)
		end
	end
end

slot15_0 = {
	"LevelScene",
	"BattleScene",
	"EventListScene",
	"MilitaryExerciseScene",
	"DailyLevelScene"
}

slot0.PlayOnTaskAdded = function(slot0, slot1, slot2, slot3, slot4, slot5)
	if not table.contains(slot15_0, getProxy(ContextProxy):getCurrentContext().viewComponent.__cname) then
		slot0.Play(slot0, slot1, slot2, slot3, slot4, slot5)
	end
end

slot16_0 = function()
	local slot1
	slot1 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

	if slot1 then
		return slot1.data.chapterVO
	end
end

slot0.Play = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	local slot6, slot7, slot8
	if not slot0_1.GetStoryByName(slot0_1, slot1) then
		return slot2_1 and slot2_1()
	end

	slot0_1._effectCG.alpha = 1
	slot6 = getProxy(ChapterProxy)
	slot7 = false

	if slot16_0() and slot6 then
		slot8 = slot6.getActiveChapter(slot6)

		if slot8 and PlayerPrefs.GetInt("skip_events_on_" .. slot8.id, 1) == 0 then
			slot7 = true
		end
	end

	slot3 = slot3 or slot7
	slot0_1.force = slot3

	if slot0_1.storyId then
		slot0_1.addQuery(slot0_1, slot1, slot2_1)

		return false
	end

	slot0_1.storyId = slot1

	slot9_0(slot0_1:GetStoryByName(slot1))

	slot8 = slot7_0[slot1]

	if (slot2_0 and true or slot8.type ~= slot3_0) and not slot0_1.ENABLE and slot0_1.IsPlayed(slot0_1, slot1) then
		if slot2_1 then
			slot2_1(true)
		end

		slot0_1.storyId = nil

		slot0_1.popQuery(slot0_1)

		return false
	end

	if not slot3 and slot8.once and slot0_1.IsPlayed(slot0_1, slot1) then
		if slot2_1 then
			slot2_1(true)
		end

		slot0_1.storyId = nil

		slot0_1.popQuery(slot0_1)

		return false
	end

	slot0_1.StartStory(slot0_1, slot8, function ()
		slot0_1.keepSeletedOptions = true

		if slot0_1.nextEpisode and not slot0_1:isRecall() then
			slot0_1:Play(slot0_1.nextEpisode)
		end

		if slot2_1 then
			slot2_1()
		end

		slot0_1.keepSeletedOptions = false
	end, slot4, slot5)

	return true
end

slot0.getSelectedOptions = function(slot0)
	return slot0.selectedOptions
end

slot0.storyLog = function(slot0, slot1)
	local slot2, slot3, slot4, slot8, slot10
	slot9_0(slot0.GetStoryByName(slot0, slot1))

	slot2 = slot7_0[slot1]

	if not slot2 then
		print("no story:" .. slot1 .. "|" .. #slot7_0)

		return ""
	end

	slot3 = ""

	slot4 = function(slot0)
		string.gsub(slot0 or "", "{namecode:(%d+)}", function (slot0)
			local slot1, slot2
			slot2 = tonumber(slot0)
			slot1 = pg.name_code[slot2]

			return slot1 and slot1.name
		end)
	end

	for slot8, slot9 in ipairs(slot2.scripts) do
		if slot9.say then
			slot10 = ""

			if not slot9.actorName and not slot9.actor then
				slot10 = "背景音\n"
			elseif slot9.actor > 0 then
				slot10, slot8 = slot0.getNameAndPainting(slot0, slot9)
			elseif slot9.actor == 0 then
				return "指挥官"
			elseif slot9.actor == -1 then
				return "秘书舰"
			end

			slot3 = slot3 .. "\n" .. HXSet.hxLan(slot10, true) .. ":\n" .. HXSet.hxLan(slot9.say, true)
		end

		if slot9.sequence then
			for slot13, slot14 in pairs(slot9.sequence) do
				if slot14 and slot14[1] then
					slot3 = slot3 .. "\n旁白:\n" .. slot14[1]
				end
			end
		end
	end

	return slot3
end

slot0.isRecall = function(slot0)
	return getProxy(ContextProxy):getCurrentContext().mediator == CollectionMediator
end

slot0.StartStory = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot8, slot9, slot5_1, slot6_1, slot7_1
	pg.CriMgr.GetInstance():StopCV_V3()

	if not slot0_1.keepSeletedOptions then
		slot0_1.selectedOptions = {}
	end

	slot0_1.nextEpisode = nil
	slot0_1.optionFlag = 0
	slot5_1 = false
	slot0_1.interactive = true

	if not slot1_1.skippable then
		slot6_1 = slot0_1:IsPlayed(slot1_1.id)

		if slot6_1 then
			slot6_1 = not slot3
		end
	end

	setActive(slot0_1.skipBtn, not slot4)
	pg.m02:sendNotification(GAME.STORY_BEGIN, slot1_1.id)
	pg.DelegateInfo.New(slot0_1)
	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot1_1.id
	})
	setText(slot0_1._asideSignDate, "")
	removeAllChildren(slot0_1.actorLeft:Find("fitter"))
	removeAllChildren(slot0_1.actorLeft:Find("actor_sub"))
	removeAllChildren(slot0_1.actorRight:Find("fitter"))
	removeAllChildren(slot0_1.actorRight:Find("actor_sub"))
	removeAllChildren(slot0_1.actorMiddle:Find("fitter"))
	removeAllChildren(slot0_1.actorMiddle:Find("actor_sub"))
	SetActive(slot0_1.options, false)

	slot0_1.optionsBg.transform.localPosition = Vector3(1485, 40)

	if slot0_1.tweenObjs then
		for slot10, slot11 in ipairs(slot0_1.tweenObjs) do
			LeanTween.cancel(slot11)
		end

		slot0_1.tweenObjs = {}
	end

	if type(slot1_1.jumpto) == "string" then
		slot0_1.nextEpisode = slot1_1.jumpto
	end

	if type(slot1_1.jumpto) == "function" then
		slot0_1.nextEpisode = slot1_1.jumpto()
	end

	if slot1_1.randFlag then
		slot7_1 = 0
		slot8 = {}

		for slot12, slot13 in ipairs(slot1_1.randFlag) do
			table.insert(slot8, {
				slot13[1],
				slot7_1 + slot13[2]
			})
		end

		slot9 = math.random(1, slot7_1)

		for slot13, slot14 in ipairs(slot8) do
			if slot9 <= slot14[2] then
				slot0_1.optionFlag = slot14[1]

				break
			end
		end
	end

	slot7_1 = nil
	slot7_1 = coroutine.wrap(function ()
		local slot6, slot7, slot8, slot12, slot13, slot14, slot15
		for slot3, slot4 in ipairs(slot1_1.scripts) do
			local slot4_2
			if slot4_2.say then
				slot4_2.say = HXSet.hxLan(slot4_2.say)
			end

			if slot4_2.optionFlag and slot0_1.optionFlag ~= slot4_2.optionFlag then
				-- Nothing
			elseif slot5_1 and not slot4_2.options then
				if slot4_2.compulsory then
					if slot0_1:isRecall() then
						-- Nothing
					end
				end
			else
				local slot5_2
				slot5_1 = false
				slot5_2 = true

				setActive(slot0_1._flash, false)

				slot0_1.blackSkip = false
				slot6 = slot4_2.mode
				slot6 = slot6 or slot1_1.mode

				if slot6 == slot11_0.ASIDE then
					if slot4_2.flashout then
						slot7 = slot0_1

						slot7:flashout(slot4_2, function ()
							slot0_1:initAside(slot4_2)

							if table.getCount(slot4_2.sequence or {}) == 0 then
								slot5_2 = nil
							end
						end)
					else
						slot0_1:initAside(slot4_2)

						if table.getCount(slot4_2.sequence or {}) == 0 then
							slot5_2 = nil
						end
					end
				elseif slot6 == slot11_0.DIALOG then
					if slot4_2.flashout then
						slot7 = slot0_1

						slot7:flashout(slot4_2, function ()
							slot0_1:initDialog(slot4_2)
						end)
					else
						slot0_1:initDialog(slot4_2)
					end
				elseif slot6 == slot11_0.BG then
					if slot4_2.flashout then
						slot7 = slot0_1

						slot7:flashout(slot4_2, function ()
							slot0_1:initBg(slot4_2)
						end)
					else
						slot0_1:initBg(slot4_2)
					end
				end

				if slot4_2.options then
					slot0_1.skipBtn:GetComponent(typeof(Button)).interactable = false

					if not slot4_2.typewriter then
						slot7 = slot0_1

						slot7:initOptions(slot4_2, function ()
							slot7_1()
						end)
					else
						slot0_1.typeWriteCallback = function()
							local slot0
							if slot0_1.storyId == nil then
								return
							end

							slot0_1.typeWriteCallback = nil
							slot0 = slot0_1

							slot0:initOptions(slot4_2, function ()
								slot7_1()
							end)
						end
					end
				end

				if slot4_2.effects then
					slot0_1:setEffects(slot4_2.effects)
				end

				SetActive(slot0_1.nextTF, true)

				if slot4_2.bgm then
					if slot4_2.bgmDelay then
						slot7 = pg.CriMgr.GetInstance()

						slot7:StopBGM(true)

						slot0_1.stopBGM = true

						LeanTween.delayedCall(slot4_2.bgmDelay, System.Action(function ()
							if slot0_1.storyId == slot1_1.id then
								slot0_1.bgm = slot4_2.bgm
								slot0_1.stopBGM = nil

								pg.CriMgr.GetInstance():PlayBGM(slot4_2.bgm, true)
							end
						end))
					else
						slot0_1.bgm = slot4_2.bgm
						slot0_1.stopBGM = nil

						pg.CriMgr.GetInstance():PlayBGM(slot4_2.bgm, true)
					end
				elseif slot4_2.stopbgm then
					pg.CriMgr.GetInstance():StopBGM(true)

					slot0_1.stopBGM = true
				end

				if slot4_2.flash then
					slot7 = slot0_1._flash:GetComponent(typeof(Image))

					if not slot4_2.flash.black or not Color(0, 0, 0) then
						local slot11_2
						slot11_2 = 1
						slot8 = Color(1, 1, slot11_2)
					end

					slot7.color = slot8
					slot0_1._flashCG.alpha = slot4_2.flash.alpha[1]

					setActive(slot0_1._flash, true)

					for slot11_2 = 1, slot4_2.flash.number do
						slot12 = LeanTween.alpha
						slot13 = rtf(slot0_1._flash)
						slot14 = slot4_2.flash.alpha[2]
						slot15 = slot4_2.flash.dur and slot4_2.flash.dur / 2

						slot12(slot13, slot14, slot15 or slot4_2.flash.dur1):setFrom(slot4_2.flash.alpha[1]):setDelay((slot11_2 - 1) * slot4_2.flash.delay):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
							local slot0, slot1, slot2, slot3
							slot0 = LeanTween.alpha
							slot1 = rtf(slot0_1._flash)
							slot2 = slot4_2.flash.alpha[1]
							slot3 = slot4_2.flash.dur and slot4_2.flash.dur / 2

							slot0(slot1, slot2, slot3 or slot4_2.flash.dur2):setFrom(slot4_2.flash.alpha[2]):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
								if slot4_2.flash.number <= slot11_2 then
									setActive(slot0_1._flash, false)
								end
							end)):setDelay(slot4_2.flash.wait)
						end))
					end
				end

				if slot4_2.flashN then
					slot0_1._flash:GetComponent(typeof(Image)).color = slot4_2.flashN.color and Color(slot4_2.flashN.color[1], slot4_2.flashN.color[2], slot4_2.flashN.color[3]) or Color(0, 0, 0)

					setActive(slot0_1._flash, true)

					for slot11, slot12 in ipairs(slot4_2.flashN.alpha) do
						slot13 = LeanTween.value(go(slot0_1._flash), slot12[1], slot12[2], slot12[3])

						slot13:setDelay(slot12[4] or 0):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
							slot0_1._flashCG.alpha = slot0
						end))
					end
				end

				if slot4_2.dialogShake then
					slot0_1.interactive = false
					slot7 = LeanTween.moveX(slot0_1._dialogue, slot4_2.dialogShake.x, slot4_2.dialogShake.speed)

					slot7:setDelay(slot4_2.dialogShake.delay or 0):setLoopPingPong(slot4_2.dialogShake.number):setOnComplete(System.Action(function ()
						slot0_1.interactive = true
					end))
				end

				if slot4_2.soundeffect then
					if slot4_2.seDelay then
						LeanTween.delayedCall(slot4_2.seDelay, System.Action(function ()
							slot0_1.bgm = slot4_2.bgm
							slot0_1.stopBGM = nil

							pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_2.soundeffect)
						end))
					else
						pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_2.soundeffect)
					end
				end

				if slot4_2.movie then
					slot7 = pg.CriMgr.GetInstance()

					slot7:StopBGM()
					playMovie(slot4_2.movie, function ()
						onNextTick(function ()
							if not slot0_1.stopBGM then
								if slot0_1.bgm then
									pg.CriMgr.GetInstance():ResumeStoryBGM()
								else
									pg.CriMgr.GetInstance():ResumeNormalBGM()
								end
							end

							slot7_1()
						end)
					end)

					slot5_2 = true
				end

				if type(slot4_2.jumpto) == "string" then
					slot0_1.nextEpisode = slot4_2.jumpto

					break
				end

				if type(slot4.jumpto) == "function" then
					slot0_1.nextEpisode = slot4.jumpto()

					break
				end

				if slot5_2 then
					coroutine.yield()
				end
			end
		end

		if not slot1_1.continueBgm then
			pg.CriMgr.GetInstance():ResumeNormalBGM()
		end

		pg.CriMgr.GetInstance():StopSE_V3()

		if not slot5_1 and slot1_1.fadeOut then
			if slot1_1.noWaitFade and slot2_1 then
				slot2_1()
				slot0_1:fadeOut(slot1_1.fadeType, slot1_1.fadeOut)
			else
				slot0_1:fadeOut(slot1_1.fadeType, slot1_1.fadeOut, slot2_1)
			end

			slot5_1 = true
		elseif not slot5_1 and slot1_1.occlusion then
			slot0_1.occlusion = true
			slot0_1.blackScreenTimer = Timer.New(function ()
				slot0_1:EndStory()
				slot0_1.blackScreenTimer:Stop()

				slot0_1.blackScreenTimer = nil
				slot0_1.occlusion = nil

				if slot2_1 then
					slot2_1()
				end
			end, slot1_1.occlusion, 1)

			slot0_1.blackScreenTimer:Start()

			slot5_1 = true
		else
			slot0_1:EndStory(slot2_1)
		end
	end)
	slot8 = slot0_1._go.transform

	slot8:SetAsLastSibling()
	SetActive(slot0_1._go, true)
	onButton(slot0_1, slot0_1.skipBtn, function ()
		local slot1, slot0_2
		if (not slot0_1.interactive or slot5_1) and not slot0_1.blackSkip then
			return
		end

		slot0_2 = function()
			local slot0
			if slot0_1.inTypeWritter then
				slot0_1.typeWriter:setSpeed(slot0_1.typeWritterSpeedUp * Time.timeScale)
			end

			slot0 = go(slot0_1._go):GetComponentsInChildren(typeof(Transform))

			for slot4 = 0, slot0.Length - 1 do
				LeanTween.cancel(go(slot0[slot4]), true)
			end

			slot5_1 = true

			slot7_1()
		end

		if slot6_1 then
			slot0_2()
		else
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				parent = rtf(slot0_1._go),
				content = i18n("story_skip_confirm"),
				onYes = function ()
					slot0_2()
				end
			})
		end
	end)
	onButton(slot0_1, slot0_1._go, function ()
		if slot0_1.inTypeWritter then
			slot0_1.typeWriter:setSpeed(slot0_1.typeWritterSpeedUp * Time.timeScale)

			return
		end

		if not slot0_1.interactive then
			return
		end

		if slot0_1.blankScreen then
			return
		end

		if slot0_1.occlusion then
			return
		end

		if slot0_1.inflashin then
			return
		end

		if slot0_1.inflashout then
			return
		end

		if slot0_1.inAction then
			return
		end

		if slot0_1.inFadeOut then
			slot0_1.inFadeOut = false

			LeanTween.cancel(go(slot0_1._curtain))
			slot0_1:EndStory(slot2_1)

			return
		end

		slot7_1()
	end)
	slot7_1()
end

slot0.fadeOut = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5_1
	slot4 = slot1 == 1 and slot0_1._curtain
	slot4 = slot4 or slot0_1._bg
	slot5_1 = slot1 == 1 and slot0_1._curtainCG or slot0_1._bgCG
	slot0_1.inFadeOut = true

	setActive(slot4, true)
	LeanTween.value(go(slot4), 1, 0, slot2):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
		slot0_1._effectCG.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		if slot0_1.inFadeOut then
			slot0_1:EndStory(slot3_1)

			slot0_1.inFadeOut = false
		end
	end))
	LeanTween.alpha(rtf(slot0_1._go), 0, slot2):setUseEstimatedTime(true)

	if go(slot0_1._asideContainer).activeSelf then
		for slot9 = 1, slot0_1._asideContainer.childCount do
			LeanTween.textAlpha(slot0_1._asideContainer:GetChild(slot9 - 1), 0, slot2):setUseEstimatedTime(true)
		end
	end

	if go(slot0_1._asideContainer2).activeSelf then
		for slot9 = 1, slot0_1._asideContainer2.childCount do
			LeanTween.textAlpha(slot0_1._asideContainer2:GetChild(slot9 - 1), 0, slot2):setUseEstimatedTime(true)
		end
	end

	if go(slot0_1._dialogue).activeSelf then
		SetActive(slot0_1._dialogue, false)
	end
end

slot0.initAside = function(slot0_1, slot1_1)
	local slot4, slot6, slot2_1, slot3_1, slot5_1
	if not slot1_1.asideType or slot1_1.asideType == 1 then
		slot2_1 = slot0_1._asideContainer

		if not slot2_1 then
			slot2_1 = slot0_1._asideContainer2
		end
	end

	slot3_1 = (not slot1_1.asideType or slot1_1.asideType == 1) and slot0_1._asideTpl or slot0_1._asideTpl2

	slot4_0("enter aside mode............")
	SetActive(slot2_1, true)
	setActive(slot0_1._curtain, true)

	slot0_1._curtainCG.alpha = slot1_1.alpha or 1
	slot0_1.interactive = false
	slot0_1.blackSkip = true

	removeAllChildren(slot2_1)
	setActive(slot0_1._subBg, false)

	slot4 = slot1_1.bgSpeed or 0.5

	if slot1_1.bgFade and slot0_1.preBg then
		slot0_1.interactive = false
		slot5_1 = LeanTween.value(go(slot0_1._bg), 1, 0, slot4):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
			slot0_1._bgCG.alpha = slot0
		end))

		slot5_1:setDelay(delay or 0):setOnComplete(System.Action(function ()
			slot0_1.interactive = true
			slot0_1.preBg = nil

			setActive(slot0_1._bg, false)
		end))
	else
		slot0_1.preBg = nil

		setActive(slot0_1._bg, false)
	end

	if slot0_1.preStep and slot1_1.paintingFadeOut then
		slot0_1.interactive = false

		slot0_1.paintingFadeOut(slot0_1, slot0_1.preStep, slot1_1, function ()
			slot0_1.interactive = true

			SetActive(slot0_1._dialogue, false)
		end)
	else
		SetActive(slot0_1._dialogue, false)
	end

	slot5_1 = function()
		local slot0, slot1, slot2, slot3, slot7, slot8
		slot0 = 0
		slot1 = nil
		slot2 = ipairs
		slot3 = slot1_1.sequence or {}

		for slot5, slot6 in slot2(slot3) do
			slot7 = cloneTplTo(slot3_1, slot2_1)
			slot8 = HXSet.hxLan(slot6[1])

			setActive(slot7, true)
			setText(slot7, slot8)
			setTextAlpha(slot7, 0)

			slot1 = LeanTween.textAlpha(slot7, 1, slot1_1.sequenceSpd or 1):setDelay(slot6[2]):setUseEstimatedTime(true)
		end

		if slot1_1.signDate then
			setText(slot0_1._asideSignDate, slot1_1.signDate[1])
			setTextAlpha(slot0_1._asideSignDate, 0)

			slot1 = LeanTween.textAlpha(slot0_1._asideSignDate, 1, slot1_1.sequenceSpd or 1):setDelay(slot1_1.signDate[2]):setUseEstimatedTime(true)

			if slot1_1.signDate[3] then
				setAnchoredPosition(slot0_1._asideSignDate, Vector2(slot1_1.signDate[3][1], slot1_1.signDate[3][2]))
			end
		else
			setText(slot0_1._asideSignDate, "")
		end

		if slot1 then
			slot1.setOnComplete(slot1, System.Action(function ()
				slot0_1.interactive = true

				if slot1_1.autoComplete then
					triggerButton(slot0_1._go)
				end
			end))
		end
	end

	if slot1_1.flashin then
		slot0_1.flashin(slot0_1, slot1_1, function ()
			slot5_1()
		end)
	else
		slot5_1()
	end

	if table.getCount(slot1_1.sequence or {}) == 0 then
		slot0_1.interactive = true
	end

	if slot1_1.bgName then
		slot0_1._bgCG.alpha = 1

		setActive(slot0_1._bg2, false)
		setActive(slot0_1._bg1, false)

		slot6 = slot1_1.useBg2 and slot0_1._bg2
		slot6 = slot6 or slot0_1._bg1
		slot6:GetComponent(typeof(Image)).color = Color.New(1, 1, 1)

		setActive(slot0_1._bg, true)
		setActive(slot6, true)
		setImageSprite(slot6, LoadSprite("bg/" .. slot1_1.bgName))
	end

	if slot1_1.bgShadow then
		local slot7_1
		slot6 = slot1_1.useBg2 and slot0_1._bg2
		slot6 = slot6 or slot0_1._bg1
		slot7_1 = slot6:GetComponent(typeof(Image))

		LeanTween.value(go(slot6), slot1_1.bgShadow[1], slot1_1.bgShadow[2], slot1_1.bgShadow[3]):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
			slot7_1.color = Color.New(slot0, slot0, slot0)
		end))
	end
end

slot0.initDialog = function(slot0_1, slot1_1)
	local slot2, slot5, slot6, slot10, slot11, slot12, slot17, slot18, slot3_1, slot4_1, slot6_1
	slot4_0("enter dialogue mode............")
	SetActive(slot0_1._dialogue, true)
	SetActive(slot0_1._asideContainer, false)
	SetActive(slot0_1._asideContainer2, false)
	setText(slot0_1._asideSignDate, "")
	setActive(slot0_1._subBg, false)
	setActive(slot0_1._curtain, false)

	slot0_1.actorLeft.localPosition = slot0_1.posActorLeft
	slot0_1.actorRight.localPosition = slot0_1.posActorRight
	slot0_1.actorMiddle.localPosition = slot0_1.posActorMiddle
	slot2 = slot1_1.bgSpeed or 0.5

	if slot1_1.bgFade and slot0_1.preBg then
		slot0_1.interactive = false
		slot3_1 = LeanTween.value(go(slot0_1._bg), 1, 0, slot2):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
			slot0_1._bgCG.alpha = slot0
		end))

		slot3_1:setDelay(delay or 0):setOnComplete(System.Action(function ()
			slot0_1.interactive = true
			slot0_1.preBg = nil

			setActive(slot0_1._bg, false)
		end))
	else
		setActive(slot0_1._bg, false)
	end

	if slot1_1.bgName then
		slot0_1._bgCG.alpha = 1

		setActive(slot0_1._bg2, false)
		setActive(slot0_1._bg1, false)

		slot3_1 = slot1_1.useBg2 and slot0_1._bg2
		slot3_1 = slot3_1 or slot0_1._bg1
		slot3_1:GetComponent(typeof(Image)).color = Color.New(1, 1, 1)

		setActive(slot0_1._bg, true)
		setActive(slot3_1, true)
		setImageSprite(slot3_1, LoadSprite("bg/" .. slot1_1.bgName))
	end

	slot3_1 = slot1_1.side
	slot3_1 = slot3_1 or 0
	slot4_1, slot5 = slot0_1:getTagetActorTF(slot3_1)

	_.each(slot0_1.actors, function (slot0)
		if LeanTween.isTweening(slot0.gameObject) then
			LeanTween.cancel(go(slot0), true)
		end

		setActive(slot0, slot0 == slot4_1)
	end)
	setActive(slot0_1.actorLeft, slot4_1 == slot0_1.actorLeft and slot1_1.actor)
	setActive(slot0_1.actorRight, slot4_1 == slot0_1.actorRight and slot1_1.actor)
	setActive(slot0_1.actorMiddle, slot4_1 == slot0_1.actorMiddle and slot1_1.actor)
	setActive(slot0_1.nameLeft, slot5 == slot0_1.nameLeft and (slot1_1.actor or slot1_1.actorName) and not slot1_1.withoutActorName)
	setActive(slot0_1.nameRight, slot5 == slot0_1.nameRight and (slot1_1.actor or slot1_1.actorName) and not slot1_1.withoutActorName)

	if slot1_1.actorPosition then
		slot4_1.localPosition = Vector3(slot4_1.localPosition.x + (slot1_1.actorPosition.x or 0), slot4_1.localPosition.y + (slot1_1.actorPosition.y or 0), 0)
	end

	slot4_1:SetAsLastSibling()

	if slot1_1.actor then
		local slot7_1, slot8_1
		slot6, slot7_1 = slot0_1:getNameAndPainting(slot1_1)
		slot8_1 = slot1_1.painting
		slot8_1 = slot8_1 or {}

		setText(slot5:Find("Text"), HXSet.hxLan(slot1_1.nameColor and setColorStr(slot6, slot1_1.nameColor) or setColorStr(slot6, COLOR_WHITE)))

		if not slot1_1.withoutPainting then
			if slot0_1.preStep and slot1_1.paintingFadeOut then
				slot0_1.interactive = false

				setActive(slot4_1, false)
				setActive(slot0_1._main, false)
				slot0_1:paintingFadeOut(slot0_1.preStep, slot1_1, function ()
					setActive(slot4_1, true)
					setActive(slot0_1._main, true)

					slot0_1.interactive = true
				end)
			end

			setPaintingPrefab(slot4_1, slot7_1 .. (slot1_1.hidePaintObj and "_n" or ""), "duihua")
			slot0_1:setSubActors(slot4_1, slot1_1.subActors);
			(function (slot0)
				local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot9
				slot1 = findTF(slot0, "face")
				slot2 = ShipExpressionHelper.SetExpression(slot0, slot7_1, "default")

				if slot1_1.expression then
					slot3 = GetSpriteFromAtlas("paintingface/" .. slot7_1, slot1_1.expression)

					setActive(slot1, slot2 or slot1_1.expression)
					setImageSprite(slot1, slot3)
				end

				slot3 = findTF(slot0, "shadow")

				if slot3 then
					setActive(slot3, slot1_1.actorShadow)
				end

				slot4 = defaultValue(slot1_1.recordPaint, true) and slot3_1 ~= slot12_0.CENTER
				slot5 = slot1_1.actorScale
				slot5 = slot5 or 1
				slot4_1.transform.localScale = Vector3((slot1_1.dir and slot1_1.dir < 0 and -1 or 1) * slot5, slot5, slot5)

				if slot0_1.preStep and slot0_1.preStep.side == slot1_1.side and slot1_1.side ~= slot12_0.CENTER then
					slot7, slot8, slot9 = slot0_1:getTagetActorTF(slot1_1.side)

					setActive(slot9, true)

					return
				end

				slot0_1:updatePainting(slot4_1, slot1_1.paintingNoise)

				if slot1_1.paingtingGray then
					setGray(slot0, true)
				else
					setGray(slot0, false)
				end

				if slot0_1.targetActorTF and slot12_0.CENTER ~= slot1_1.side and not slot1_1.hideOther then
					setActive(slot0_1.targetActorTF, true)
					slot0_1:setFade(slot0_1.targetActorTF, 1, slot8_1.alpha or slot13_0, slot8_1.time or slot14_0)
				end

				if slot0_1.targetActorTF ~= slot4_1 then
					slot0_1:setFade(slot4_1, slot8_1.alpha or slot13_0, 1, slot8_1.time or slot14_0)

					slot0_1.targetActorTF = slot4_1
				end
			end)(findTF(slot4_1, "fitter"):GetChild(0))

			if slot1_1.shake then
				slot12 = tf(slot4_1).localPosition

				LeanTween.move(rtf(slot4_1), Vector3(slot12.x + (slot1_1.shake.x or 0), slot12.y + (slot1_1.shake.y or 10), 0), 1 / (slot1_1.shake.speed or 1)):setLoopPingPong(slot1_1.shake.number or 1):setUseEstimatedTime(true)
			end

			if slot1_1.action then
				slot10 = findTF(slot4_1, "fitter"):GetChild(0)
				slot11 = 0

				for slot15, slot16 in ipairs(slot1_1.action) do
					if slot16.type == "shake" then
						LeanTween.move(rtf(slot4_1), Vector3(tf(slot4_1).localPosition.x + (slot16.x or 0), tf(slot4_1).localPosition.y + (slot16.y or 10), 0), slot16.dur or 1):setLoopPingPong(slot16.number or 1):setUseEstimatedTime(true):setDelay(slot16.delay or 0)

						slot11 = (slot16.delay or 0) + (slot16.dur or 1) * slot16.number
					elseif slot16.type == "zoom" then
						slot17 = slot16.from or {
							0,
							0,
							0
						}
						slot18 = slot16.to
						slot18 = slot18 or {
							1,
							1,
							1
						}

						LeanTween.scale(rtf(slot4_1), Vector3(slot18[1], slot18[2], slot18[3]), slot16.dur):setDelay(slot16.delay or 0)

						slot11 = (slot16.delay or 0) + (slot16.dur or 0)
					elseif slot16.type == "rotate" then
						LeanTween.rotate(rtf(slot4_1), slot16.value, slot16.dur or 1):setLoopPingPong(slot16.number or 1):setUseEstimatedTime(true):setDelay(slot16.delay or 0)

						slot11 = (slot16.delay or 0) + (slot16.dur or 1) * slot16.number
					elseif slot16.type == "move" then
						LeanTween.move(rtf(slot4_1), Vector3(tf(slot4_1).localPosition.x + (slot16.x or 0), tf(slot4_1).localPosition.y + (slot16.y or 0), 0), slot16.dur or 1):setDelay(slot16.delay or 0)

						slot11 = (slot16.delay or 0) + (slot16.dur or 1)
					end
				end

				slot0_1.inAction = true

				LeanTween.delayedCall(slot11, System.Action(function ()
					slot0_1.inAction = nil
				end))
			end
		else
			removeAllChildren(slot4_1:Find("fitter"))
			removeAllChildren(slot4_1:Find("actor_sub"))
		end
	else
		removeAllChildren(slot4_1:Find("fitter"))
		removeAllChildren(slot4_1:Find("actor_sub"))

		if slot1_1.actorName then
			setText(slot5:Find("Text"), HXSet.hxLan(HXSet.hxLan(slot1_1.nameColor and setColorStr(slot1_1.actorName, slot1_1.nameColor) or setColorStr(slot1_1.actorName, COLOR_WHITE))))
		end
	end

	slot6_1 = function()
		setText(slot0_1.content, slot1_1.say or "...")

		if slot1_1.typewriter then
			slot0_1:TypeWriter(slot1_1)
		end
	end

	if slot1_1.flashin then
		slot0_1.flashin(slot0_1, slot1_1, function ()
			slot6_1()
		end)
	else
		slot6_1()
	end

	slot0_1.preStep = slot1_1

	if slot1_1.blackBg then
		setActive(slot0_1._curtain, true)

		slot0_1._curtainCG.alpha = 1
	end
end

slot0.flashin = function(slot0_1, slot1, slot2_1)
	slot0_1.inflashin = true

	setText(slot0_1.content, "")

	slot0_1._flash:GetComponent(typeof(Image)).color = slot1.flashin.black and Color(0, 0, 0) or Color(1, 1, 1)
	slot0_1._flashCG.alpha = slot1.flashin.alpha[1]

	setActive(slot0_1._flash, true)
	LeanTween.value(go(slot0_1._flash), slot1.flashin.alpha[1], slot1.flashin.alpha[2], slot1.flashin.dur):setDelay(slot1.flashin.delay):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
		slot0_1._flashCG.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		if slot2_1 then
			slot2_1()
		end

		slot0_1.inflashin = nil
	end))
end

slot0.flashout = function(slot0_1, slot1, slot2_1)
	slot0_1.inflashout = true
	slot0_1._flash:GetComponent(typeof(Image)).color = slot1.flashout.black and Color(0, 0, 0) or Color(1, 1, 1)
	slot0_1._flashCG.alpha = slot1.flashout.alpha[1]

	setActive(slot0_1._flash, true)
	LeanTween.value(go(slot0_1._flash), slot1.flashout.alpha[1], slot1.flashout.alpha[2], slot1.flashout.dur):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
		slot0_1._flashCG.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		if slot2_1 then
			slot2_1()
		end

		slot0_1.inflashout = nil
	end))
end

slot0.TypeWriter = function(slot0_1, slot1, slot2)
	local slot3, slot4
	slot3 = slot1.typewriter
	slot4 = (slot3.speed or 0.1) * Time.timeScale
	slot0_1.inTypeWritter = true
	slot0_1.typeWritterSpeedUp = slot3.speedUp or slot4

	slot0_1.typeWriter:setSpeed(slot4)
	slot0_1.typeWriter:Play()

	slot0_1.typeWriter.endFunc = function()
		local slot0
		slot0_1.inTypeWritter = false
		slot0_1.typeWritterSpeedUp = nil
		slot0 = slot0_1.typeWriteCallback

		if slot0 then
			slot0()
		end
	end
end

slot0.getTagetActorTF = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2, slot3, slot4 = nil

	if slot1 == slot12_0.LEFT then
		slot2 = slot0.actorLeft
		slot3 = slot0.nameLeft
		slot4 = slot0.actorRight
	elseif slot1 == slot12_0.RIGHT then
		slot2 = slot0.actorRight
		slot3 = slot0.nameRight
		slot4 = slot0.actorLeft
	elseif slot1 == slot12_0.CENTER then
		slot2 = slot0.actorMiddle
		slot3 = slot0.nameLeft
	end

	return slot2, slot3, slot4
end

slot0.paintingFadeOut = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot7, slot8, slot9, slot12, slot5_1, slot10_1, slot11_1
	slot4 = slot2.painting
	slot4 = slot4 or {}

	if slot1.side == slot2.side then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot5_1 = slot0:getTagetActorTF(slot1.side)
	slot7 = slot2.paintingFadeOut.time
	slot8, slot9 = slot0:getNameAndPainting(slot1)

	setActive(slot5_1, true)

	slot10_1 = slot5_1.anchoredPosition
	slot11_1 = slot0:getTagetActorTF(slot2.paintingFadeOut.side)

	setPaintingPrefab(slot11_1, slot9, "duihua")

	slot12 = slot1.actorScale
	slot12 = slot12 or 1
	slot11_1.transform.localScale = Vector3((slot1.dir and slot1.dir < 0 and -1 or 1) * slot12, slot12, slot12)

	slot0:setSubActors(slot11_1, slot1.subActors)
	slot0:setFade(slot11_1, 1, slot4.alpha or slot13_0, 0)
	LeanTween.moveX(rtf(slot5_1), slot11_1.localPosition.x, slot7):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
		if slot3_1 then
			slot3_1()
		end

		setActive(slot5_1, false)
		setActive(slot11_1, true)

		slot5_1.anchoredPosition = slot10_1
	end))
	slot0:setFade(slot5_1, 1, slot4.alpha or slot13_0, slot7)
end

slot0.setScale = function(slot0, slot1, slot2, slot3, slot4)
	LeanTween.scale(rtf(slot1), slot3, slot4):setUseEstimatedTime(true):setFrom(slot2)
end

slot0.setCurtainFade = function(slot0_1, slot1)
	local slot2
	if slot0_1.inFadeOut then
		return
	end

	slot2 = LeanTween.value(go(target), 1, 0, slot1)
	slot2 = slot2:setUseEstimatedTime(true)

	slot2:setOnUpdate(System.Action_float(function (slot0)
		slot0_1._curtainCG.alpha = slot0
	end))
end

slot0.setFade = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot7, slot8, slot9, slot10, slot5_1, slot6_1
	slot5_1 = {}
	slot6_1 = {}

	slot7 = function(slot0)
		local slot1, slot2, slot4, slot5, slot6, slot10, slot11, slot12
		slot1 = slot0.GetComponent(slot0, typeof(Image))

		if IsNil(slot1) then
			return
		end

		if slot1.material.shader.name == "UI/GrayScale" then
			slot2 = {
				name = "_GrayScale",
				color = Color.New(0.21176470588235294, 0.7137254901960784, 0.07058823529411765)
			}

			if not slot2 then
				slot2 = slot1.material.shader.name == "UI/Line_Add_Blue" and {
					name = "_GrayScale",
					color = Color.New(1, 1, 1, 0.5882352941176471)
				}
				slot2 = slot2 or {
					name = "_Color",
					color = Color.white
				}
			end
		end

		table.insert(slot6_1, slot2)

		if slot1.material == slot1.defaultGraphicMaterial then
			slot1.material = Material.Instantiate(slot1.defaultGraphicMaterial)
			findTF(slot0, "face"):GetComponent(typeof(Image)).material = slot1.material
			slot4 = findTF(slot0, "shadow")

			if slot4 then
				slot4:GetComponent(typeof(Image)):GetComponent(typeof(Image)).material = slot1.material
			end

			slot5 = findTF(slot0, "layers")

			if slot5 then
				for slot9 = 0, slot5.childCount - 1 do
					slot10 = slot5.GetChild(slot5, slot9)

					if slot10 then
						slot11 = slot10.GetComponent(slot10, typeof(Image))

						if slot11 then
							slot11.GetComponent(slot11, typeof(Image)).material = slot1.material
						end
					end
				end
			end

			slot6 = findTF(slot0, "hx")

			if slot6 then
				for slot10 = 0, slot6.childCount - 1 do
					slot11 = slot6.GetChild(slot6, slot10)

					if slot11 then
						slot12 = slot11.GetComponent(slot11, typeof(Image))

						if slot12 then
							slot12.GetComponent(slot12, typeof(Image)).material = slot1.material
						end
					end
				end
			end
		end

		table.insert(slot5_1, slot1.material)
	end

	slot8 = findTF(slot1, "fitter")

	if slot8.childCount > 0 then
		slot7(slot8.GetChild(slot8, 0))
	end

	slot9 = findTF(slot1, "actor_sub")

	if slot9 and slot9.childCount > 0 then
		for slot13 = 1, slot9.childCount do
			slot7(findTF(slot9:GetChild(slot13 - 1), "fitter"):GetChild(0))
		end
	end

	slot0_1.interactive = false
	slot10 = LeanTween.value(go(slot1), slot2, slot3, slot4)
	slot10 = slot10:setOnUpdate(System.Action_float(function (slot0)
		for slot4, slot5 in ipairs(slot5_1) do
			if not IsNil(slot5) then
				slot5:SetColor(slot6_1[slot4].name, slot6_1[slot4].color * Color.New(slot0, slot0, slot0))
			end
		end
	end))

	slot10:setOnComplete(System.Action(function ()
		slot0_1.interactive = true
	end))
end

slot0.initBg = function(slot0_1, slot1_1)
	local slot2, slot5, slot6, slot7, slot8, slot3_1, slot4_1
	slot4_0("enter bg mode............")
	setActive(slot0_1._bg, true)
	SetActive(slot0_1._asideContainer, false)
	SetActive(slot0_1._asideContainer2, false)
	setActive(slot0_1.actorLeft, false)
	setActive(slot0_1.actorRight, false)
	setActive(slot0_1.actorMiddle, false)
	setActive(slot0_1._curtain, false)
	setActive(slot0_1._dialogue, true)

	if slot1_1.blackBg then
		setActive(slot0_1._curtain, true)

		slot0_1._curtainCG.alpha = 1
	end

	if slot1_1.flashin then
		slot0_1.flashin(slot0_1, slot1_1)
	end

	slot2 = slot1_1.side or 0

	setActive(slot0_1.nameRight, slot1_1.side == 1)
	setActive(slot0_1.nameLeft, slot1_1.side == 0)

	slot3_1 = function(slot0, slot1, slot2, slot3, slot4_2)
		LeanTween.value(go(slot0_1._bg), slot0, slot1, slot2):setUseEstimatedTime(true):setOnUpdate(System.Action_float(function (slot0)
			slot0_1._bgCG.alpha = slot0
		end)):setDelay(slot3 or 0):setOnComplete(System.Action(function ()
			if slot4_2 then
				slot4_2()
			end
		end))
	end

	slot4_1 = slot1_1.bgSpeed
	slot4_1 = slot4_1 or 0.5

	if slot1_1.bgName then
		local slot5_1, slot6_1
		slot0_1._bgCG.alpha = 1

		setActive(slot0_1._subBg, false)
		setActive(slot0_1._bg2, false)
		setActive(slot0_1._bg1, false)

		if slot1_1.useBg2 then
			slot5_1 = slot0_1._bg2

			if not slot5_1 then
				slot5_1 = slot0_1._bg1
			end
		end

		slot5_1:GetComponent(typeof(Image)).color = Color.New(1, 1, 1)

		setActive(slot0_1._bg, true)
		setActive(slot5_1, true)

		slot6_1 = LoadSprite("bg/" .. slot1_1.bgName)

		if slot0_1.preBg and slot0_1.preBg ~= slot1_1.bgName then
			slot0_1.interactive = false

			slot3_1(1, 0, slot4_1, 0, function ()
				setImageSprite(slot5_1, slot6_1)
				slot3_1(0, 1, slot4_1, 0, function ()
					slot0_1.interactive = true
				end)
			end)
		elseif not slot0_1.preBg or slot0_1.preBg ~= slot1_1.bgName then
			slot0_1._bgCG.alpha = 0

			setImageSprite(slot5_1, slot6_1)
			slot3_1(0, 1, slot4_1, 0)
		end

		slot0_1.preBg = slot1_1.bgName
	end

	if slot1_1.bgFade then
		slot0_1.interactive = false

		slot3_1(1, 0, slot4_1, 0, function ()
			slot0_1.interactive = true

			if slot1_1.blankScreen then
				slot0_1.blankScreen = true

				SetActive(slot0_1._curtain, true)

				slot0_1.blankScreenTimer = Timer.New(function ()
					SetActive(slot0_1._curtain, false)

					slot0_1.blankScreen = nil

					triggerButton(slot0_1._go)
				end, slot1_1.blankScreen, 1)

				slot0_1.blankScreenTimer:Start()
			end
		end)
		SetActive(slot0_1._dialogue, false)
	end

	if slot1_1.subBgName then
		setActive(slot0_1._subBg, true)
		setImageSprite(slot0_1._subBg, LoadSprite("bg/" .. slot1_1.subBgName.name), true)

		slot6 = slot1_1.subBgName.anchors
		slot6 = slot6 or {
			0.5,
			0.5,
			0.5,
			0.5
		}
		slot0_1._subBg.anchorMin = Vector2(slot6[1], slot6[2])
		slot0_1._subBg.anchorMax = Vector2(slot6[3], slot6[4])
		slot7 = slot1_1.subBgName.pivot
		slot7 = slot7 or {
			0.5,
			0.5
		}
		slot0_1._subBg.pivot = Vector2(slot7[1], slot7[2])
		slot8 = slot1_1.subBgName.pos
		slot8 = slot8 or {
			0,
			0
		}
		slot0_1._subBg.anchoredPosition = Vector2(slot8[1], slot8[2])
	end

	setText(slot0_1.content, slot1_1.say or "...")
	setActive(slot0_1._dialogue, slot1_1.say)

	if slot1_1.typewriter then
		slot0_1.TypeWriter(slot0_1, slot1_1)
	end

	slot5 = slot0_1.getNameAndPainting(slot0_1, slot1_1)

	if slot2 == 0 then
		setText(slot0_1.nameLeft:Find("Text"), slot5)
	else
		setText(slot0_1.nameRight:Find("Text"), slot5)
	end
end

slot0.getNameAndPainting = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = ""
	slot3 = ""
	slot4 = slot1.actor

	if not slot4 then
		-- Nothing
	elseif slot4 > 0 then
		print(slot4)
		assert(slot5_0[slot4], "warning!!! actor is not skinId")

		slot6 = ShipGroup.getDefaultShipConfig(slot5_0[slot4].ship_group)
		slot2 = (slot6 or slot5_0[slot4].name) and Ship.getShipName(slot6.id)
		slot3 = slot5_0[slot4].painting
	elseif slot4 == 0 then
		slot5 = getProxy(PlayerProxy)

		assert(slot5, "玩家还未创建 检查剧情配置 actor == 0")

		slot2 = slot5:getData().name
		slot3 = "unknown"
	elseif slot4 == -1 then
		slot5 = getProxy(PlayerProxy)

		if slot5 then
			slot7 = getProxy(BayProxy):getShipById(slot5:getData().character)
			slot2 = slot7.name
			slot3 = slot7:getPainting()
		end
	end

	if slot1.actorName then
		slot2 = HXSet.hxLan(slot1.actorName)
	end

	slot5 = slot1.painting or {}

	return slot1.nameColor and setColorStr(slot2, slot1.nameColor) or setColorStr(slot2, COLOR_WHITE), slot3
end

slot0.initOptions = function(slot0_1, slot1, slot2_1)
	local slot8, slot9
	slot4_0("enter bg Options............")

	if not slot0_1.optionItems then
		slot0_1.optionItems = {}
	end

	slot0_1.removeOptBtns(slot0_1)

	for slot6_1, slot7_1 in ipairs(slot1.options) do
		slot8 = slot0_1.optionItems[slot6_1]

		if not slot8 then
			slot8 = cloneTplTo(slot0_1._option_tpl, slot0_1.optionsContainer)
			slot0_1.optionItems[slot6_1] = slot8
		end

		slot9 = findTF(slot8, "option")
		slot9.transform.localPosition = Vector2(421, 0)

		setActive(slot8, true)
		setButtonText(slot9, HXSet.hxLan(slot7_1.content))
		onButton(slot0_1, slot9, function ()
			local slot0
			slot0 = slot0_1

			slot0:hideOptions(slot6_1, function ()
				slot0_1.optionFlag = slot7_1.flag

				table.insert(slot0_1.selectedOptions, slot0_1.optionFlag)

				if slot2_1() then
					slot2_1()
				end
			end)
		end)
	end

	slot0_1.showOptions(slot0_1)
end

slot0.showOptions = function(slot0_1)
	local slot1, slot2, slot5
	setActive(slot0_1.options, true)

	slot1 = 0

	LeanTween.cancel(go(slot0_1.optionsBg))
	LeanTween.moveX(slot0_1.optionsBg, 0, 0.5)

	slot5 = 5

	LeanTween.rotate(rtf(slot0_1.optionsBg), 360, slot5):setLoopClamp()

	for slot5, slot6 in ipairs(slot0_1.optionItems) do
		if isActive(slot6) then
			LeanTween.moveX(findTF(slot6, "option"), 0, 0.4):setDelay(slot1 * 0.1)

			slot1 = slot1 + 1
		end
	end

	slot0_1.optionsCg.interactable = false
	slot2 = LeanTween.value(go(slot0_1.options), 0, 1, 0.2)

	slot2:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.optionsCg.alpha = slot0
	end))
	LeanTween.delayedCall(slot1 * 0.1, System.Action(function ()
		slot0_1.optionsCg.interactable = true
	end))
end

slot0.hideOptions = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot7
	slot3 = 0

	LeanTween.cancel(go(slot0_1.optionsBg))
	LeanTween.moveX(slot0_1.optionsBg, 525, 0.5)

	slot7 = 5

	LeanTween.rotate(rtf(slot0_1.optionsBg), -360, slot7)

	for slot7, slot8 in ipairs(slot0_1.optionItems) do
		if isActive(slot8) and slot7 ~= slot1 then
			LeanTween.moveX(findTF(slot8, "option"), 632, 0.4):setDelay(slot3 * 0.1)

			slot3 = slot3 + 1
		end
	end

	slot0_1.optionsCg.interactable = false
	slot4 = LeanTween.value(go(slot0_1.options), 1, 0, 0.2)
	slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.optionsCg.alpha = slot0
	end))

	slot4:setDelay(slot3 * 0.1 + 0.8)
	LeanTween.delayedCall(slot3 * 0.1 + 1, System.Action(function ()
		slot0_1.skipBtn:GetComponent(typeof(Button)).interactable = true
		slot0_1.optionsCg.interactable = true

		setActive(slot0_1.options, false)
		LeanTween.cancel(go(slot0_1.optionsBg))

		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0.removeOptBtns = function(slot0)
	if not slot0.optionItems then
		return
	end

	for slot4, slot5 in ipairs(slot0.optionItems) do
		setActive(slot5, false)
	end
end

slot0.setEffects = function(slot0_1, slot1)
	for slot5, slot6_1 in pairs(slot1) do
		if slot6_1.name then
			LeanTween.delayedCall(slot6_1.delay or 0, System.Action(function ()
				local slot0, slot1
				slot0 = findTF(slot0_1._effectPanel, slot6_1.name)

				if not slot0 then
					slot1 = slot0_1.effectObjs[slot6_1.name]

					if slot0_1.isLoadingEffect then
						-- Nothing
					elseif not slot1 then
						slot0_1.isLoadingEffect = true

						LoadAndInstantiateAsync("ui", slot6_1.name, function (slot0)
							slot0_1.isLoadingEffect = nil
							slot0.name = slot6_1.name

							setParent(slot0, slot0_1._effectPanel.transform)
							setActive(slot0, slot6_1.active)

							slot0_1.effectObjs[slot6_1.name] = {
								slot6_1.name,
								slot0
							}
						end)
					else
						setActive(slot1[2], slot6_1.active)
					end
				else
					SetActive(slot0, slot6_1.active)

					if not slot6_1.active and slot6_1.destory and slot0_1.effectObjs[slot6_1.name] then
						Object.Destroy(slot0_1.effectObjs[slot6_1.name][2])

						slot0_1.effectObjs[slot6_1.name] = nil
					end
				end
			end))
		end
	end
end

slot0.EndStory = function(slot0, slot1)
	local slot2
	pg.DelegateInfo.Dispose(slot0)
	slot0:removeOptBtns()

	slot0.preStep = nil
	slot0.targetActorTF = nil
	slot0.inTypeWritter = nil
	slot0.interactive = nil
	slot0.blankScreen = nil
	slot0.inFadeOut = nil

	slot0:hideEffects()

	slot0.preBg = nil
	slot0.stopBGM = nil
	slot0.blackSkip = nil
	slot0.bgm = nil

	setActive(slot0.actorRight, false)
	setActive(slot0.actorLeft, false)
	setActive(slot0.actorMiddle, false)

	slot2 = slot0.storyId

	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot2
	})

	slot0.storyId = nil

	SetActive(slot0._go, false)
	LeanTween.alpha(rtf(slot0._go), 0.6823529411764706, 0):setUseEstimatedTime(true)

	slot6 = slot2

	pg.m02:sendNotification(GAME.STORY_END, slot6)

	for slot6, slot7 in pairs(slot0.effectObjs) do
		PoolMgr.GetInstance():ReturnUI(slot7[1], slot7[2])
	end

	slot0.effectObjs = {}

	if slot1 then
		slot1()
	end

	slot0.popQuery(slot0)
end

slot0.setSubActors = function(slot0, slot1, slot2)
	local slot3, slot12, slot14, slot16
	slot3 = findTF(slot1, "actor_sub")

	if not slot3 then
		return
	end

	removeAllChildren(slot3)

	if not slot2 then
		return
	end

	slot4 = findTF(slot1, "tpl")

	for slot8, slot9 in ipairs(slot2) do
		slot10, slot11 = slot0:getNameAndPainting({
			actor = slot9.actor
		})
		slot12 = cloneTplTo(slot4, slot3)

		setPaintingPrefab(slot12, slot11, "duihua")

		slot13 = findTF(slot12, "fitter"):GetChild(0)
		slot14 = findTF(slot13, "face")
		slot15 = ShipExpressionHelper.SetExpression(slot13, slot11, "default")

		if slot9.expression then
			slot16 = GetSpriteFromAtlas("paintingface/" .. slot11, slot9.expression)

			setActive(slot14, slot15 or slot9.expression)
			setImageSprite(slot14, slot16)
		end

		if slot9.pos then
			setAnchoredPosition(slot12, slot9.pos)
		end

		if slot9.dir then
			slot16 = slot2.scale
			slot16 = slot16 or 1
			slot12.transform.localScale = Vector3(slot9.dir * slot16, slot16, slot16)
		end

		slot0.updatePainting(slot0, slot12, slot9.paintingNoise)
	end
end

slot0.popQuery = function(slot0)
	local slot1
	if table.getCount(slot8_0) > 0 then
		slot1 = slot8_0[1]

		table.remove(slot8_0, 1)

		if slot1 then
			slot0.Play(slot0, slot1[1], slot1[2])
		end
	end
end

slot0.addQuery = function(slot0, slot1, slot2)
	table.insert(slot8_0, {
		slot1,
		slot2
	})
end

slot0.isActive = function(slot0)
	return isActive(slot0._go)
end

slot0.updatePainting = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot13
	if not slot0_1.tweenObjs then
		slot0_1.tweenObjs = {}
	end

	slot3 = function(slot0_2)
		slot0_2.material:SetFloat("_LineGray", 0.3)
		slot0_2.material:SetFloat("_TearDistance", 0)
		LeanTween.cancel(slot0_2.gameObject)

		slot0_1.tweenObjs[slot0_2.gameObject] = slot0_2.gameObject

		LeanTween.value(slot0_2.gameObject, 0, 2, 2):setLoopClamp():setOnUpdate(System.Action_float(function (slot0)
			if slot0 >= 1.2 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 1.1 then
				slot0_2.material:SetFloat("_LineGray", 0.45)
			elseif slot0 >= 1.03 then
				slot0_2.material:SetFloat("_TearDistance", 0)
			elseif slot0 >= 1 then
				slot0_2.material:SetFloat("_TearDistance", 0.3)
			elseif slot0 >= 0.35 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 0.3 then
				slot0_2.material:SetFloat("_LineGray", 0.4)
			elseif slot0 >= 0.25 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 0.2 then
				slot0_2.material:SetFloat("_LineGray", 0.4)
			end
		end))
	end

	slot4 = findTF(slot1, "fitter"):GetChild(0)

	if slot4 then
		slot5 = GetComponent(slot4, "MeshImage")

		if not slot5 then
			return
		end

		if slot2 then
			slot5.material = slot0_1.material1

			slot5.material:SetFloat("_LineDensity", 7)
			slot3(slot5)
		else
			LeanTween.cancel(slot5.gameObject)

			slot5.material = nil
		end

		slot6 = findTF(slot4, "face")

		if slot6 and isActive(slot6) then
			slot7 = GetComponent(slot6, "Image")

			if slot2 then
				slot7.material = slot0_1.material1

				slot7.material:SetFloat("_LineDensity", 7)
				slot3(slot7)
			else
				LeanTween.cancel(slot7.gameObject)

				slot7.material = nil
			end
		end

		slot7 = findTF(slot4, "layers")

		if slot7 and isActive(slot7) then
			for slot11 = 0, slot7.childCount - 1 do
				slot13 = GetComponent(slot7.GetChild(slot7, slot11), "Image")

				if slot2 then
					slot13.material = slot0_1.material1

					slot13.material:SetFloat("_LineDensity", 7)
					slot3(slot13)
				else
					LeanTween.cancel(slot13.gameObject)

					slot13.material = nil
				end
			end
		end

		slot8 = findTF(slot4, "hx")

		if slot8 and isActive(slot8) then
			if slot2 then
				setActive(slot8, false)
			else
				setActive(slot8, true)
			end
		end
	end
end

local slot0_0
slot0_0 = class("SculptureGratitudePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculptureGratitudeUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("back")
	slot0.roleImg = slot0._tf:Find("char/Image")
	slot0.container = slot0._tf:Find("frame/gift")
	slot0.awards = slot0._tf:Find("frame/awards")
	slot0.giftBg = slot0._tf:Find("frame/Image")
	slot0.wordTxtScr = slot0._tf:Find("frame/scrollrect")
	slot0.wordTxt = slot0._tf:Find("frame/scrollrect/content/Text"):GetComponent(typeof(Text))
	slot0.typer = slot0._tf:Find("frame/scrollrect/content/Text"):GetComponent(typeof(Typewriter))
	slot0.uilist = UIItemList.New(slot0._tf:Find("frame/awards"), slot0._tf:Find("frame/awards/tpl"))
	slot0.arrLeft = slot0._tf:Find("frame/arr")
	slot0.arrRight = slot0._tf:Find("frame/arr (1)")
end

slot0_0.OnInit = function(slot0)
end

slot0_0.Show = function(slot0_1, slot1, slot2, slot3)
	slot0_1:Clear()
	setText(slot0_1._tf:Find("tip"), i18n("sculpture_gratitude_tip"))
	slot0_0.super.Show(slot0_1)
	setActive(slot0_1.giftBg, true)
	setAnchoredPosition(slot0_1.arrLeft, {
		x = 338
	})
	setAnchoredPosition(slot0_1.arrRight, {
		x = 675
	})

	if slot3 then
		slot3()
	end

	slot0_1.id = slot1
	slot0_1.activity = slot2

	slot0_1:SetScrollTxt(slot2:getDataConfig(slot0_1.id, "words"))
	seriesAsync({
		function (slot0)
			slot0_1:LoadChar(slot0)
		end,
		function (slot0)
			slot0_1:LoadSculpture(slot0)
		end
	}, function ()
		slot0_1:RegisterEvent()
	end)
	pg.BgmMgr.GetInstance():Push(slot0_1.__cname, "story-richang-8")
end

slot0_0.Flush = function(slot0, slot1)
	local slot2
	slot0.activity = slot1
	slot2 = slot0.activity:GetSculptureState(slot0.id)

	if slot2 == SculptureActivity.STATE_FINSIH then
		slot0:Clear()

		slot3, slot4, slot5 = slot0:State2CharNameAndActionName(slot2)

		slot0:UpdateRole(slot3, slot4, slot5)
		setActive(slot0.container, false)
		setActive(slot0.awards, true)
		slot0:InitAwards()
		slot0:SetScrollTxt(slot1:getDataConfig(slot0.id, "thankwords"))
		setText(slot0._tf:Find("tip"), "")
		setActive(slot0.giftBg, false)
		setAnchoredPosition(slot0.arrLeft, {
			x = 260
		})
		setAnchoredPosition(slot0.arrRight, {
			x = 745
		})
	end
end

slot0_0.SetScrollTxt = function(slot0_1, slot1)
	slot0_1.typer:setSpeed(99999)

	slot0_1.wordTxt.text = HXSet.hxLan(slot1)

	slot0_1.typer:setSpeed(0.06)

	slot0_1.typer.endFunc = function()
		slot0_1:RemoveTimer()
	end

	slot0_1.typer:Play()
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		scrollToBottom(slot0_1.wordTxtScr)
	end, 0.1, -1)

	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.InitAwards = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.activity:getDataConfig(slot0_1.id, "reward_display")

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot1_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uilist:align(#slot1_1)
end

slot0_0.LoadChar = function(slot0, slot1)
	slot3, slot4, slot5 = slot0:State2CharNameAndActionName(slot0.activity:GetSculptureState(slot0.id))

	slot0:UpdateRole(slot3, slot4, slot5, slot1)
end

slot0_0.State2CharNameAndActionName = function(slot0, slot1)
	local slot2
	slot2 = slot0.activity:GetResorceName(slot0.id)

	if slot1 == SculptureActivity.STATE_FINSIH then
		return slot2, "gift_get_", "take_wait_"
	else
		return slot2, "gift_wait_"
	end
end

slot0_0.LoadSculpture = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = slot0_1.activity
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("ui/" .. slot2:GetResorceName(slot0_1.id) .. "_puzzle_whole", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = Object.Instantiate(slot0, slot0_1.container)
		slot1.transform.localScale = slot0_1.activity:GetScale(slot0_1.id)

		slot0_1:InitSculpture(slot1.transform)

		slot0_1.puzzle = slot1

		slot1_1()
	end), true, true)
end

slot0_0.InitSculpture = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = GetOrAddComponent(slot1_1, typeof(EventTriggerListener))
	slot3_1 = nil

	slot2:AddBeginDragFunc(function ()
		slot1_1:SetAsLastSibling()

		slot3_1 = slot1_1.localPosition
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		slot1_1.localPosition = Screen2Local(slot1_1.parent, slot1.position)
	end)
	slot2:AddDragEndFunc(function (slot0, slot1)
		local slot2
		slot2 = slot0_1.roleImg.gameObject.transform

		if getBounds(slot2):Intersects(getBounds(slot1_1)) then
			slot1_1.localPosition = TrPosition2LocalPos(slot2.parent, slot1_1.parent, slot2.localPosition)

			slot0_1:emit(SculptureMediator.ON_FINSIH_SCULPTURE, slot0_1.id)
		else
			slot1_1.localPosition = slot3_1
		end
	end)
end

slot0_0.UpdateRole = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	if slot0_1.charName == slot1_1 then
		return
	end

	slot0_1:ClearChar()

	slot5 = PoolMgr.GetInstance()

	slot5:GetSpineChar("takegift_" .. slot1_1, true, function (slot0)
		local slot1_2
		slot0.transform:SetParent(slot0_1.roleImg.gameObject.transform.parent)

		slot0.transform.localScale = Vector3(1, 1, 0)
		slot0.transform.localPosition = Vector3(0, 0, 0)
		slot1_2 = slot0:GetComponent(typeof(SpineAnimUI))

		slot1_2:SetAction(slot2_1 .. slot1_1, 0)

		if slot3_1 then
			slot1_2:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot1_2:SetActionCallBack(nil)
					slot1_2:SetAction(slot3_1 .. slot1_1, 0)
				end
			end)
		end

		slot0_1.spineAnimUI = slot1_2
		slot0_1.charGo = slot0

		if slot4_1 then
			slot4_1()
		end
	end)

	slot0_1.charName = slot1_1
end

slot0_0.ClearChar = function(slot0)
	if slot0.charName and slot0.charGo then
		if slot0.spineAnimUI then
			slot0.spineAnimUI:SetActionCallBack(nil)

			slot0.spineAnimUI = nil
		end

		PoolMgr.GetInstance():ReturnSpineChar(slot0.charName, slot0.charGo)

		slot0.charName = nil
		slot0.charGo = nil
	end
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Clear = function(slot0)
	if slot0.puzzle then
		ClearEventTrigger(slot0.puzzle:GetComponent(typeof(EventTriggerListener)))
		Object.Destroy(slot0.puzzle.gameObject)

		slot0.puzzle = nil
	end

	slot0:ClearChar()
	setActive(slot0.container, true)
	setActive(slot0.awards, false)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.BgmMgr.GetInstance():Pop(slot0.__cname)
	slot0:RemoveTimer()
end

slot0_0.OnDestroy = function(slot0)
	slot0:Clear()
end

return slot0_0

local slot0_0
slot0_0 = class("SculptureDrawLinePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculptureDrawLineUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.cg = GetOrAddComponent(slot0._parentTf, typeof(CanvasGroup))
	slot0.backBtn = slot0._tf:Find("back")
	slot0.helpBtn = slot0._tf:Find("help")
	slot0.frame = slot0._tf:Find("frame")
	slot0.eventTrigger = slot0._tf:Find("frame"):GetComponent(typeof(EventTriggerListener))
	slot0.uiCam = pg.UIMgr.GetInstance().uiCamera:GetComponent("Camera")
	slot0.oneKeyBtn = slot0.frame:Find("onekey")
	slot0.penTpl = slot0.frame:Find("pen")

	setText(slot0._tf:Find("tip"), i18n("sculpture_drawline_tip"))
end

slot0_0.OnInit = function(slot0)
	slot0.points = {}
	slot0.index = 0
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	slot0_0.super.Show(slot0_1)

	slot0_1.id = slot1
	slot0_1.activity = slot2

	seriesAsync({
		function (slot0)
			slot0_1:Clear()
			slot0_1:InitLine(slot0)
		end,
		function (slot0)
			slot0_1:InitOneKey(slot0)
		end,
		function (slot0)
			slot0_1:InitLineRendering()
			slot0_1:RegisterEvent(slot0)
		end
	})
	pg.BgmMgr.GetInstance():Push(slot0_1.__cname, "bar-soft")
end

slot0_0.InitLine = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = slot0_1.activity
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("ui/" .. slot2:GetResorceName(slot0_1.id) .. "_line", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot0_1.tracker = Object.Instantiate(slot0, slot0_1.frame).transform
		slot0_1.trackerCollider = slot0_1.tracker:GetComponent("EdgeCollider2D")

		slot1_1()
	end), true, true)
end

slot0_0.InitOneKey = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = slot0_1.activity
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("ui/" .. slot2:GetResorceName(slot0_1.id) .. "_onekey", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot0_1.onekeyTrack = Object.Instantiate(slot0, slot0_1.frame).transform:GetComponent("EdgeCollider2D")

		slot1_1()
	end), true, true)
end

slot0_0.InitLineRendering = function(slot0_1)
	local slot1
	slot1 = slot0_1.eventTrigger

	slot1:AddPointDownFunc(function (slot0, slot1)
		slot0_1:OnPointDown(slot1)
	end)

	slot1 = slot0_1.eventTrigger

	slot1:AddPointUpFunc(function (slot0, slot1)
		slot0_1:OnPointUp()
	end)

	slot1 = slot0_1.eventTrigger

	slot1:AddDragFunc(function (slot0, slot1)
		slot0_1.index = slot0_1.index + 1

		if slot0_1.index % 5 ~= 0 then
			return
		end

		slot0_1:OnDrag(slot1)
	end)
end

slot0_0.OnPointDown = function(slot0, slot1)
	slot0.points = {}

	slot0:AddPoint(slot1.position)

	slot0.pen = Object.Instantiate(slot0.penTpl, slot0.points[#slot0.points], Quaternion.New(0, 0, 0, 0), slot0.frame)

	setActive(slot0.pen, true)
end

slot0_0.OnPointUp = function(slot0)
	if not slot0.pen then
		return
	end

	if #slot0.points <= 2 then
		slot0.points = {}

		return
	end

	slot1 = true

	for slot5, slot6 in ipairs(slot0.points) do
		if not slot0.trackerCollider:OverlapPoint(slot6) then
			slot1 = false

			break
		end
	end

	if slot1 and (#slot0.points < 20 or Vector2.Distance(slot0.points[1], slot0.points[#slot0.points]) > 2) then
		slot1 = false
	end

	if not slot1 then
		slot0.contextData.tipPage:ExecuteAction("Show")
	else
		slot0:OnPass()
	end

	Object.Destroy(slot0.pen.gameObject)

	slot0.pen = nil
end

slot0_0.OnPass = function(slot0_1)
	slot0_1.contextData.miniMsgBox:ExecuteAction("Show", {
		model = true,
		effect = true,
		yes_text = "btn_next",
		content = i18n("sculpture_drawline_done"),
		onYes = function ()
			slot0_1:emit(SculptureMediator.ON_DRAW_SCULPTURE, slot0_1.id)
		end
	})
end

slot0_0.OnDrag = function(slot0, slot1)
	if not slot0.pen then
		return
	end

	slot0:AddPoint(slot1.position)

	slot0.pen.position = slot0.points[#slot0.points]
end

slot0_0.AddPoint = function(slot0, slot1)
	slot2 = slot0.uiCam:ScreenToWorldPoint(slot1)

	table.insert(slot0.points, Vector3(slot2.x, slot2.y, -1))
end

slot0_0.RegisterEvent = function(slot0_1, slot1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1.contextData.miniMsgBox:ExecuteAction("Show", {
			showNo = true,
			content = i18n("sculpture_drawline_exit"),
			onYes = function ()
				slot0_1:Hide()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.oneKeyBtn, function ()
		slot0_1:OnOneKey()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.gift_act_help.tip
		})
	end, SFX_PANEL)
end

slot0_0.OnOneKey = function(slot0_1)
	local slot2, slot1_1
	slot0_1.points = {}

	for slot4, slot5 in ipairs(slot0_1.onekeyTrack.points:ToTable()) do
		local slot6_1
		slot6_1 = slot0_1.tracker:TransformPoint(slot5)

		table.insert(slot0_1.points, Vector3(slot6_1.x, slot6_1.y, -1))
	end

	slot1_1 = function(slot0)
		if not slot0_1.pen then
			slot0_1.pen = Object.Instantiate(slot0_1.penTpl, slot0, Quaternion.New(0, 0, 0, 0), slot0_1.frame)
		else
			slot0_1.pen.position = slot0
		end
	end

	slot2 = {}

	for slot6_1 = 1, #slot0_1.points do
		table.insert(slot2, function (slot0)
			slot1_1(slot0_1.points[slot6_1])
			onNextTick(slot0)
		end)
	end

	slot0_1.cg.blocksRaycasts = false

	seriesAsync(slot2, function ()
		slot0_1:OnPass()

		slot0_1.cg.blocksRaycasts = true

		if slot0_1.pen then
			Object.Destroy(slot0_1.pen.gameObject)

			slot0_1.pen = nil
		end
	end)
end

slot0_0.Clear = function(slot0)
	if not IsNil(slot0.tracker) then
		Object.Destroy(slot0.tracker.gameObject)
	end

	slot0.points = {}
	slot0.tracker = nil

	removeOnButton(slot0.oneKeyBtn)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.BgmMgr.GetInstance():Pop(slot0.__cname)
	slot0:Clear()
end

slot0_0.OnDestroy = function(slot0)
	slot0.exited = true
end

return slot0_0

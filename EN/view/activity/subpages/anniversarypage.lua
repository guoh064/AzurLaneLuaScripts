slot0 = class("AnniversaryPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.btnShop = slot0:findTF("BtnShop")
	slot0.charListTF = slot0:findTF("list")
	slot0.charTF = slot0:findTF("Image", slot0.charListTF)

	slot0:scrollAnim()
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.btnShop, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
end

slot0.scrollAnim = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetTriggerEvent(function (slot0)
		local slot1_2
		slot0_1.charListTF:GetChild(0):SetAsLastSibling()

		slot1_2 = 0

		eachChild(slot0_1.charListTF, function (slot0)
			setActive(slot0_1.charListTF:GetChild(slot1_2), slot1_2 ~= 6)

			slot1_2 = slot1_2 + 1
		end)
		slot0_1.charTF:SetSiblingIndex(6)
	end)
end

slot0.OnDestroy = function(slot0)
end

return slot0

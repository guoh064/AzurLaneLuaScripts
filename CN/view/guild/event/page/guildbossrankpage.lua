local slot0_0, slot1_0
slot0_0 = class("GuildBossRankPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GuildBossRankPage"
end

slot1_0 = function(slot0)
	slot2 = slot0.transform
	slot2 = slot2:Find("numer")
	slot2 = slot0.transform
	slot2 = slot2:Find("name")
	slot2 = slot0.transform
	slot2 = slot2:Find("damage")

	return {
		numer = slot2:GetComponent(typeof(Text)),
		name = slot2:GetComponent(typeof(Text)),
		damage = slot2:GetComponent(typeof(Text)),
		Update = function (slot0, slot1, slot2)
			slot0.numer.text = slot1
			slot0.name.text = slot2.name
			slot0.damage.text = slot2.damage
		end
	}
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("frame/scrollrect"):GetComponent("LScrollRect")
	slot0.closeBtn = slot0._tf:Find("frame/close")

	setText(slot0._tf:Find("frame/titles/num"), i18n("guild_damage_ranking"))
	setText(slot0._tf:Find("frame/titles/member"), i18n("guild_word_member"))
	setText(slot0._tf:Find("frame/titles/damage"), i18n("guild_total_damage"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.cards = {}
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = slot1_0(slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	slot0.cards[slot2]:Update(slot1 + 1, slot0.ranks[slot1 + 1])
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.ranks = slot1

	slot0.scrollrect:SetTotalCount(#slot1)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0

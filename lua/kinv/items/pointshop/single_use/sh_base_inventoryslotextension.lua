/*
	Instances of this type are created through the points factory.
	No persistence is available as it does not make sense (buy points for points?)
*/

ITEM.PrintName = "Inventory Slot"
ITEM.baseClass = "base_single_use"
ITEM.category = "Misc"

ITEM.material = "pointshop2/box11.png"
ITEM.currencyType = "points"
ITEM.amount = 1
ITEM.stackCount = 8

function ITEM:initialize( id )
	KInventory.Items.base_pointshop_item.initialize( self, id )

	--Fields that are JSON saved for each item
	self.saveFields = self.saveFields or {}
	table.insert(self.saveFields, "amount" )
end

function ITEM:GetPrintName( )
	self.PrintName = self.amount .. " Slot(s)"
	return self.PrintName
end

function ITEM:GetDescription( )
	self.Description = "Gives you " .. self.amount .. " inventory slot(s) when used."
	return self.Description
end

function ITEM:GetSellPrice( ply )
	return 0, "points"
end

-- Can always redeem
function ITEM:CanBeUsed( )
	return true
end

--Give points on use
function ITEM:OnUse( )
	local inv = self:GetOwner( ).PS2_Inventory
	inv.numSlots = inv.numSlots + self.amount
	inv:save( )
	self:ClientRPC("OnSlotsUpdated", inv.numSlots)
end

function ITEM:OnSlotsUpdated( numSlots )
	local inv = self:GetOwner( ).PS2_Inventory
	inv.numSlots = numSlots
	hook.Run("PS2_InvUpdate")
end

/*
	Inventory icon
*/
function ITEM:getIcon( )
    self.material = "pointshop2/box11.png"

	self.icon = vgui.Create( "DPointshopMaterialInvIcon" )
	self.icon:SetItem( self )
	self.icon:SetSize( 64, 64 )
	return self.icon
end

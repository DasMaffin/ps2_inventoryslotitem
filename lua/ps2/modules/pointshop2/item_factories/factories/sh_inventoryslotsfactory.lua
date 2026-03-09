Pointshop2.InventorySlotFactory = class( "Pointshop2.InventorySlotFactory", Pointshop2.ItemFactory )
local InventorySlotFactory = Pointshop2.InventorySlotFactory

InventorySlotFactory.Name = "Inventory Slots"
InventorySlotFactory.Icon = "pointshop2/box11.png"
InventorySlotFactory.Description = "Creates an item that can be redeemed for a certain amount of inventory slots."

InventorySlotFactory.Settings = {
	BasicSettings = {
		info = {
			label = "Inventory Slots Settings",
		},
		Amount = {
			label = "Amount Given",
			tooltip = "Inventory Slots that the item given holds",
			value = 1
		}
	}
}

/*
	Creates an item as needed
*/
function InventorySlotFactory:CreateItem( temporaryInstance )
	local item = Pointshop2.GetItemClassByName( "base_inventoryslotextension" ):new( )
	item.amount = self.settings["BasicSettings.Amount"]
	return temporaryInstance and item or item:save( )
end

function InventorySlotFactory:GetChanceTable( )
	local infoTable = {
		isInfoTable = true,
		item = Pointshop2.GetItemClassByName( "base_inventoryslotextension" ),
		printName = self:GetShortDesc( ),
		getIcon = function() 
			local control = vgui.Create("DCsgoItemIcon")
			local material = "pointshop2/box11.png"
			function control:Paint(w, h)
				surface.SetMaterial(Pointshop2.RenderMaterialIcon(material))
				surface.DrawTexturedRect(0, 0, w, h)
			end
			control.Label:SetText(self:GetShortDesc( ))
			return control
		end,
		createItem = function(temporaryInstance)
			return self:CreateItem(temporaryInstance)
		end
	}

	return {
		{ chance = 1, itemOrInfo = infoTable }
	}
end

/*
	Name of the control used to configurate this factory
*/
function InventorySlotFactory:GetConfiguratorControl( )
	return "DInventorySlotFactoryConfigurator"
end

function InventorySlotFactory:GetShortDesc( )	
	return "Inventory Slots: " .. self.settings["BasicSettings.Amount"]
end

Pointshop2.ItemFactory.RegisterFactory( InventorySlotFactory )

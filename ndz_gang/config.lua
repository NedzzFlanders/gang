Config = {}

Config.FactionZones = {
	
	-- Ballas	
    ballas = {
		FactionBlip = {
			coords = vector3(107.616, -1940.67, 20.74),
			sprite = 378, 
			color = 27,
			scale = 0.6,
			name = "Quartier Ballas"
		},
			FactionZoneBlip = {
			coords = vector3(107.616, -1940.67, 20.74),
			Radius = 800.0,
			ZoneBlipSprite = 1, 
			ZoneBlipColour = 27,
			ZoneBlipAlpha = 100
		},
			Webhook = {
			webhookURL = 'https://discord.com/api/webhooks/1292325709892550656/tPH-_LllM_7flnBcXVfUYynTqEhz6yoOVhWdv-aVgiWoa8MFDVZ6obNVcZgAerwygL7v',
			NameGang = "Ballas 🔪",
			Color = 16773123
		},
		Label = "Ballas", -- Nom de la société
		societyName = "society_ballas", -- Nom du compte de la société
        recolte = { 
            coords = vector3(-1728.118652, -2913.705566, 13.92968), -- Récolte de Cadre métallique
            item = "pistolframe", -- l'item récolté : Cadre métallique
            blip = {sprite = 378, color = 27, scale = 0.4, label = "Récolte de Cadre métallique"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(2.5, 2.5, 0.5), color = {100, 0, 128, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte2 = { 
            coords = vector3(-1717.345092, -2890.259278, 13.92968), -- Récolte de Glissière courte
            item = "slide", -- l'item récolté : Glissière courte
            blip = {sprite = 378, color = 27, scale = 0.4, label = "Récolte de Glissière courte"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(2.5, 2.5, 0.5), color = {100, 0, 128, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte3 = { 
            coords = vector3(-1742.400024, -2878.747314, 13.92968), -- Récolte de Percuteur
            item = "spring", -- l'item récolté : Percuteur
            blip = {sprite = 378, color = 27, scale = 0.4, label = "Récolte de Percuteur"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(2.5, 2.5, 0.5), color = {100, 0, 128, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte4 = { 
            coords = vector3(-1759.252686, -2933.630860, 13.86230), -- Récolte de Chargeur 9mm
            item = "clip9mm", -- l'item récolté : Chargeur 9mm
            blip = {sprite = 378, color = 27, scale = 0.4, label = "Récolte de Chargeur 9mm"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(2.5, 2.5, 0.5), color = {100, 0, 128, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
 
        headerColor = {128, 0, 80}, -- Couleur du Meuu F6, vestiaire, garage et boss
		
		-- Vestiaire
		cloackroom = {
			coords = vector3(118.0409, -1962.9425, 22.3276), -- position du vestiaire
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true}, -- Type, taille, couleur, et animation du marker
			
			uniforms = {

			["Tenue Capo"] = {  -- Nom de la tenue
			    grade = "recrue", -- Grade requis pour cette tenue
				male = {
					tshirt_1 = 22,  tshirt_2 = 2,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
			
			["Tenue Soldat"] = {  
				grade = "experimente", 
				male = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},

			["Tenue Patron"] = {  
		        grade = "boss",
				male = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
		}

		},		
		
		-- Menu Boss
		BossMenu = {
			coords = vector3(122.452752, -1975.054932, 22.326782), -- position du Menu Boss
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true}, -- Type, taille, couleur, et animation du marker
		},
		-- Coffre Entreprise
		vault = {
			coords = vector3(109.2976, -1976.3694, 21.9626), -- position du Coffre Entreprise
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true},
			export = "ballaslcoker"
		},
		-- Coffre Perso
		vaultPerso = {
			coords = vector3(104.967034, -1977.876954, 21.972900), -- position du Coffre Perso
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true},
			export = "ballaslcokerperso"
		},
		-- Crafting item
        craft = {
            coords = vector3(108.501098, -1980.026368, 21.956054), -- position du de la table de craft
            blip = {sprite = 378, color = 27, scale = 0.4, label = "Table de fabrication Ballas"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true},
			export = "ballas_crafting" -- Nom de la table de craft définis dans /ox_inventory/data/crafting.lua ( le name = )
        },
		
		-- 🚗 Garage
		garage = {
			coords = vector3(84.76, -1966.90,  21.74), -- position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true},
			
			delete = {
				coords = vector3(102.98, -1956.83, 21.50), -- position suppression véhicule
				marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {100, 0, 128, 200}, bobUp = true, rotate = true}
			},

			spawn = {
				coords = vector3(91.06, -1964.45, 21.14), -- spawn du véhicule
				heading = 322.36
			}
		},

		
			cars = {
				["soldato"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["capo"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["boss"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},

				-- 🔧 Modifs appliquées à TOUS les véhicules de la faction
				vehicleMods = {
					modEngine       = 2,
					modBrakes       = 2,
					modTransmission = 2,
					modSuspension   = 3,
					modTurbo        = true,
					colorPrimary    = { 148, 0, 211 }, -- Violet
					colorSecondary  = { 148, 0, 211 }  -- Violet
				}
			}

    },
	
    -- Vagos
    vagos = {
	
		FactionBlip = {
			coords = vector3(361.136, -2064.707, 21.50),
			sprite = 378, 
			color = 46,
			scale = 0.6,
			name = "Quartier Vagos"
		},
			FactionZoneBlip = {
			coords = vector3(361.136, -2064.707, 21.50),
			Radius = 800.0,
			ZoneBlipSprite = 1, 
			ZoneBlipColour = 46,
			ZoneBlipAlpha = 100
		},
			Webhook = {
			webhookURL = 'https://discord.com/api/webhooks/1292325709892550656/tPH-_LllM_7flnBcXVfUYynTqEhz6yoOVhWdv-aVgiWoa8MFDVZ6obNVcZgAerwygL7v',
			NameGang = "Vagos 🔪",
			Color = 16773123
		},
		Label = "Vagos",
		societyName = "society_vagos",
        recolte = { 
            coords = vector3(343.200012, -2053.938476, 21.34362), -- Récolte de Cadre métallique
            item = "pistolframe", -- l'item récolté : Cadre métallique
            blip = {sprite = 378, color = 46, scale = 0.8, label = "Récolte de Cadre métallique"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 150, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte2 = { 
            coords = vector3(349.529664, -2049.243896, 21.76489), -- Récolte de Glissière courte
            item = "slide", -- l'item récolté : Glissière courte
            blip = {sprite = 378, color = 46, scale = 0.8, label = "Récolte de Glissière courte"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 150, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte3 = { 
            coords = vector3(356.465942, -2052.145020, 21.832276), -- Récolte de Percuteur
            item = "spring", -- l'item récolté : Percuteur
            blip = {sprite = 378, color = 46, scale = 0.8, label = "Récolte de Percuteur"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 150, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte4 = { 
            coords = vector3(357.191224, -2059.542968, 21.61316), -- Récolte de Chargeur 9mm
            item = "clip9mm", -- l'item récolté : Chargeur 9mm
            blip = {sprite = 378, color = 46, scale = 0.8, label = "Récolte de Chargeur 9mm"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 150, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        headerColor = {255, 150, 0},
		
		-- Vestiaire
		cloackroom = {
			coords = vector3(334.11, -2057.32, 21.93), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true},
			
			uniforms = {

			["Tenue Capo"] = {  
			    grade = "recrue",
				male = {
					tshirt_1 = 22,  tshirt_2 = 2,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
			
			["Tenue Soldat"] = {  
				grade = "experimente", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},

			["Tenue Patron"] = {  
		        grade = "boss", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
		}

		},		
		
		-- Coffre Entreprise
		BossMenu = {
			coords = vector3(344.10, -2065.62, 21.75), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true},
		},
		
		-- Coffre Entreprise
		vault = {
			coords = vector3(329.934052, -2014.298950, 23.388306), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true},
			export = "vagoslcoker"
		},
		-- Coffre Perso
		vaultPerso = {
			coords = vector3(332.874726, -2012.558228, 23.38830), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true},
			export = "vagoslcokerperso"
		},	
		-- Crafting item
        craft = {
            coords = vector3(335.53, -2018.41, 23.39),
            blip = {sprite = 85, color = 85, scale = 0.8, label = "Table de fabrication Vagos"},
            marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true},
			export = "vagos_crafting"
        },
		
		-- 🚗 Garage
		garage = {
			coords = vector3(313.78, -2040.34, 21.78), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true},
			
			delete = {
				coords = vector3(311.07, -2026.84, 21.50), -- 📌 position suppression véhicule
				marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 150, 0, 200}, bobUp = true, rotate = true}
			},

			spawn = {
				coords = vector3(300.62, -2011.85, 20.39), -- 📌 spawn du véhicule
				heading = 48.36
			}
		},
		
		
			cars = {
				["soldato"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["capo"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["boss"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},

				-- 🔧 Modifs appliquées à TOUS les véhicules de la faction
				vehicleMods = {
					modEngine       = 2,
					modBrakes       = 2,
					modTransmission = 2,
					modSuspension   = 3,
					modTurbo        = true,
					colorPrimary    = { 255, 255, 51 }, -- Violet
					colorSecondary  = { 255, 255, 51 }  -- Violet
				}
			}
    },
	
    -- Madrazo
    madrazo = {
			FactionBlip = {
			coords = vector3(1388.44, 1154.97, 114.34),
			sprite = 378, 
			color = 55,
			scale = 0.6,
			name = "Cartel Madrazo"
		},
			FactionZoneBlip = {
			coords = vector3(1388.44, 1154.97, 114.34),
			Radius = 800.0,
			ZoneBlipSprite = 1, 
			ZoneBlipColour = 55,
			ZoneBlipAlpha = 100
		},
			Webhook = {
			webhookURL = 'https://discord.com/api/webhooks/1292325709892550656/tPH-_LllM_7flnBcXVfUYynTqEhz6yoOVhWdv-aVgiWoa8MFDVZ6obNVcZgAerwygL7v',
			NameGang = "Madrazo 🔪",
			Color = 16773123
		},
		Label = "Madrazo",
		societyName = "society_madrazo",
        recolte = { 
            coords = vector3(1446.487916, 1118.953858, 114.320922), -- Récolte de Cadre métallique
            item = "pistolframe", -- l'item récolté : Cadre métallique
            blip = {sprite = 378, color = 55, scale = 0.8, label = "Récolte de Cadre métallique"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 0, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte2 = { 
            coords = vector3(1453.898926, 1118.452758, 114.320922), -- Récolte de Glissière courte
            item = "slide", -- l'item récolté : Glissière courte
            blip = {sprite = 378, color = 55, scale = 0.8, label = "Récolte de Glissière courte"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 0, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte3 = { 
            coords = vector3(1451.670288, 1109.986816, 114.32092), -- Récolte de Percuteur
            item = "spring", -- l'item récolté : Percuteur
            blip = {sprite = 378, color = 55, scale = 0.8, label = "Récolte de Percuteur"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 0, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte4 = { 
            coords = vector3(1446.013184, 1105.160400, 114.33776), -- Récolte de Chargeur 9mm
            item = "clip9mm", -- l'item récolté : Chargeur 9mm
            blip = {sprite = 378, color = 55, scale = 0.8, label = "Récolte de Chargeur 9mm"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {255, 0, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        headerColor = {255, 0, 0},
		
		-- Vestiaire
		cloackroom = {
			coords = vector3(1406.99, 1164.40, 115.33), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true},
			
			uniforms = {

			["Tenue Capo"] = {  
			    grade = "recrue",
				male = {
					tshirt_1 = 22,  tshirt_2 = 2,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
			
			["Tenue Soldat"] = {  
				grade = "experimente", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},

			["Tenue Patron"] = {  
		        grade = "boss", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
		}

		},		
		
		-- Coffre Entreprise
		BossMenu = {
			coords = vector3(1395.03, 1160.11, 115.33), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true},
		},
		
		-- Coffre Entreprise
		vault = {
			coords = vector3(1404.145020, 1153.608764, 115.320922), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true},
			export = "madrazolcoker"
		},
		-- Coffre Perso
		vaultPerso = {
			coords = vector3(1403.670288, 1144.615356, 115.320922), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true},
			export = "madrazolcokerperso"
		},
		-- Crafting item
        craft = {
            coords = vector3(1402.470336, 1139.868164, 110.73767),
            blip = {sprite = 378, color = 55, scale = 0.8, label = "Table de fabrication Madrazo"},
            marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true},
			export = "madrazo_crafting"
        },
		
		-- 🚗 Garage
		garage = {
			coords = vector3(1413.45, 1116.35, 115.83), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true},
			
			delete = {
				coords = vector3(1401.87, 1117.28, 115.83), -- 📌 position suppression véhicule
				marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {255, 0, 0, 200}, bobUp = true, rotate = true}
			},

			spawn = {
				coords = vector3(1407.35, 1118.43, 114.02), -- 📌 spawn du véhicule
				heading = 96.32
			}
		},

		
			cars = {
				["soldato"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["capo"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["boss"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},

				-- 🔧 Modifs appliquées à TOUS les véhicules de la faction
				vehicleMods = {
					modEngine       = 2,
					modBrakes       = 2,
					modTransmission = 2,
					modSuspension   = 3,
					modTurbo        = true,
					colorPrimary    = { 58, 58, 58 }, -- Violet
					colorSecondary  = { 58, 58, 58 }  -- Violet
				}
			}
    },
	
    -- Marabunta
    marabunta = {
			FactionBlip = {
			coords = vector3(1431.6196, -1496.4890, 63.2231),
			sprite = 378, 
			color = 3,
			scale = 0.6,
			name = "Quartier Marabunta"
		},
			FactionZoneBlip = {
			coords = vector3(1431.6196, -1496.4890, 63.2231),
			Radius = 800.0,
			ZoneBlipSprite = 1, 
			ZoneBlipColour = 3,
			ZoneBlipAlpha = 100
		},
			Webhook = {
			webhookURL = 'https://discord.com/api/webhooks/1292325709892550656/tPH-_LllM_7flnBcXVfUYynTqEhz6yoOVhWdv-aVgiWoa8MFDVZ6obNVcZgAerwygL7v',
			NameGang = "Marabunta 🔪",
			Color = 16773123
		},
		Label = "Marabunta",
		societyName = "society_marabunta",
        recolte = { 
            coords = vector3(1444.074708, -1505.090088, 63.19848), -- Récolte de Cadre métallique
            item = "pistolframe", -- l'item récolté : Cadre métallique
            blip = {sprite = 378, color = 3, scale = 0.8, label = "Récolte de Cadre métallique"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 0, 96, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte2 = { 
            coords = vector3(1432.958252, -1503.665894, 62.558228), -- Récolte de Glissière courte
            item = "slide", -- l'item récolté : Glissière courte
            blip = {sprite = 378, color = 3, scale = 0.8, label = "Récolte de Glissière courte"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 0, 96, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte3 = { 
            coords = vector3(1428.580200, -1503.784668, 61.968506), -- Récolte de Percuteur
            item = "spring", -- l'item récolté : Percuteur
            blip = {sprite = 378, color = 3, scale = 0.8, label = "Récolte de Percuteur"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 0, 96, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte4 = { 
            coords = vector3(1431.665894, -1494.883544, 63.21533), -- Récolte de Chargeur 9mm
            item = "clip9mm", -- l'item récolté : Chargeur 9mm
            blip = {sprite = 378, color = 3, scale = 0.8, label = "Récolte de Chargeur 9mm"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 0, 96, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        headerColor = {0, 0, 96},
		
		-- Vestiaire
		cloackroom = {
			coords = vector3(1441.85, -1496.11, 64.7), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true},
			
			uniforms = {

			["Tenue Capo"] = {  
			    grade = "recrue",
				male = {
					tshirt_1 = 22,  tshirt_2 = 2,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
			
			["Tenue Soldat"] = {  
				grade = "experimente", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},

			["Tenue Patron"] = {  
		        grade = "boss", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
		}

		},		
		
		-- Coffre Entreprise
		BossMenu = {
			coords = vector3(1444.92, -1485.40, 67.61), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true},
		},
		
		-- Coffre Entreprise
		vault = {
			coords = vector3(1438.905518, -1490.083496, 67.61901), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true},
			export = "marabuntalcoker"
		},
		-- Coffre Perso
		vaultPerso = {
			coords = vector3(1444.1902, -1491.1339, 67.6216), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true},
			export = "marabuntalcokerperso"
		},
		-- Crafting item
        craft = {
            coords = vector3(1436.017578, -1489.252686, 67.61901),
            blip = {sprite = 378, color = 3, scale = 0.8, label = "Table de fabrication Marabunta"},
            marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true},
			export = "marabunta_crafting"
        },
		
		-- 🚗 Garage
		garage = {
			coords = vector3(1435.147216, -1498.747192, 64.21533), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true},
			
			delete = {
				coords = vector3(1422.26, -1505.05, 61.6), -- 📌 position suppression véhicule
				marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 0, 96, 200}, bobUp = true, rotate = true}
			},

			spawn = {
				coords = vector3(1428.92, -1511.58, 61.1), -- 📌 spawn du véhicule
				heading = 112.5
			}
		},

		
			cars = {
				["soldato"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["capo"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["boss"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},

				-- 🔧 Modifs appliquées à TOUS les véhicules de la faction
				vehicleMods = {
					modEngine       = 2,
					modBrakes       = 2,
					modTransmission = 2,
					modSuspension   = 3,
					modTurbo        = true,
					colorPrimary    = { 0, 0, 96 }, -- Violet
					colorSecondary  = { 0, 0, 96 }  -- Violet
				}
			}
    },
	
    -- Famillies
    famillies = {
			FactionBlip = {
			coords = vector3(-182.691, -1543.828, 34.352),
			sprite = 378, 
			color = 2,
			scale = 0.6,
			name = "Quartier Famillies"
		},
			FactionZoneBlip = {
			coords = vector3(-182.691, -1543.828, 34.352),
			Radius = 800.0,
			ZoneBlipSprite = 1, 
			ZoneBlipColour = 2,
			ZoneBlipAlpha = 100
		},
			Webhook = {
			webhookURL = 'https://discord.com/api/webhooks/1292325709892550656/tPH-_LllM_7flnBcXVfUYynTqEhz6yoOVhWdv-aVgiWoa8MFDVZ6obNVcZgAerwygL7v',
			NameGang = "Famillies 🔪",
			Color = 16773123
		},
		Label = "Famillies",
		societyName = "society_famillies",
        recolte = { 
            coords = vector3(-132.527466, -1583.446166, 34.199952), -- Récolte de Cadre métallique
            item = "pistolframe", -- l'item récolté : Cadre métallique
            blip = {sprite = 378, color = 2, scale = 0.4, label = "Récolte de Cadre métallique"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 204, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte2 = { 
            coords = vector3(-137.789016, -1589.551636, 34.21679), -- Récolte de Glissière courte
            item = "slide", -- l'item récolté : Glissière courte
            blip = {sprite = 378, color = 2, scale = 0.4, label = "Récolte de Glissière courte"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 204, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte3 = { 
            coords = vector3(-125.050552, -1587.534058, 34.21679), -- Récolte de Percuteur
            item = "spring", -- l'item récolté : Percuteur
            blip = {sprite = 378, color = 2, scale = 0.4, label = "Récolte de Percuteur"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 204, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        recolte4 = { 
            coords = vector3(-118.892304, -1580.716430, 34.19995), -- Récolte de Chargeur 9mm
            item = "clip9mm", -- l'item récolté : Chargeur 9mm
            blip = {sprite = 378, color = 2, scale = 0.4, label = "Récolte de Chargeur 9mm"}, -- Couleur, forme, taille et nom du Blip
            marker = {type = 1, size = vector3(4.0, 4.0, 0.5), color = {0, 204, 0, 200}, bobUp = true, rotate = true} -- Type, taille, couleur, et animation du marker
        },
        headerColor = {0, 204, 0},
		
		-- Vestiaire
		cloackroom = {
			coords = vector3(-156.67, -1602.34, 36.04), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true},
			
			uniforms = {

			["Tenue Capo"] = {  
			    grade = "recrue",
				male = {
					tshirt_1 = 22,  tshirt_2 = 2,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
			
			["Tenue Soldat"] = {  
				grade = "experimente", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 22,  tshirt_2 = 0,
					torso_1 = 11,   torso_2 = 0,
					decals_1 = 0,   decals_2 = 0,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 10,   shoes_2 = 0,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},

			["Tenue Patron"] = {  
		        grade = "boss", -- 👈 requis pour cette tenue
				male = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				},
				female = {
					tshirt_1 = 28,  tshirt_2 = 7,
					torso_1 = 23,   torso_2 = 3,
					arms = 1,
					pants_1 = 10,   pants_2 = 0,
					shoes_1 = 11,   shoes_2 = 5,
					helmet_1 = -1,  helmet_2 = 0,
					glasses_1 = -1,  glasses_2 = 0

				}
			},
		}

		},		
		
		-- Coffre Entreprise
		BossMenu = {
			coords = vector3(-150.02, -1594.35, 36.02), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true},
		},
		
		-- Coffre Entreprise
		vault = {
			coords = vector3(-131.5505, -1605.9204, 36.0302), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true},
			export = "famillieslcoker"
		},
		-- Coffre Perso
		vaultPerso = {
			coords = vector3(-137.129670, -1608.606568, 36.02563), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true},
			export = "famillieslcokerperso"
		},
		-- Crafting item
        craft = {
            coords = vector3(-134.676926, -1609.846192, 36.025634),
            blip = {sprite = 378, color = 2, scale = 0.4, label = "Table de fabrication Famillies"},
            marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true},
			export = "famillies_crafting"
        },
		
		-- 🚗 Garage
		garage = {
			coords = vector3(-116.36, -1590.46, 34.6), -- 📌 position du menu garage
			marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true},
			
			delete = {
				coords = vector3(-93.63, -1589.83, 32.57), -- 📌 position suppression véhicule
				marker = {type = 21, size = vector3(1.0, 1.0, 0.8), color = {0, 204, 0, 200}, bobUp = true, rotate = true}
			},

			spawn = {
				coords = vector3(-108.1895, -1591.9874, 32.4213), -- 📌 spawn du véhicule
				heading = 230.5373
			}
		},

		
			cars = {
				["soldato"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["capo"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},
				["boss"] = {
					{ name = "bmx", label = "BMX" }, 
					{ name = "blazer", label = "Quad" },
					{ name = "manchez", label = "Moto" },
					{ name = "buccaneer", label = "Voiture" }
				},

				-- 🔧 Modifs appliquées à TOUS les véhicules de la faction
				vehicleMods = {
					modEngine       = 2,
					modBrakes       = 2,
					modTransmission = 2,
					modSuspension   = 3,
					modTurbo        = true,
					colorPrimary    = { 0, 204, 0 }, -- Violet
					colorSecondary  = { 0, 204, 0 }  -- Violet
				}
			}
    }
}

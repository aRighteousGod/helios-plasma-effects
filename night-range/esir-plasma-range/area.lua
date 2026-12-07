local plasma_splash_radius = 13.5
return {
                            action_delivery = {
                                target_effects = {
                                    {
                                        damage = {amount = 1250,type = "ei-plasma"},
                                        force = "not-same",
                                        type = "damage"
                                    },
                                },
                                type = "instant"
                            },
                            radius = plasma_splash_radius,
                            type = "area"
                        }

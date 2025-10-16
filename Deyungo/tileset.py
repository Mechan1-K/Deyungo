import pygame

spritesheet = [] #2D list of spritesheet split in to pieces

tileset = [
    {
        "name": "air",
        "surface": pygame.Surface((100, 100), pygame.SRCALPHA), # empty transparent surface, size is placeholder
        "collidable": False # by default True if not specified
    },
    
    { # example tile configuration
        "name": "crate",
        "surface": spritesheet[0][0]
    }
]

layouts = [ # 3D list, or actually list of 2D lists
    
]
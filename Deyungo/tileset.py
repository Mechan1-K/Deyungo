import pygame

spritesheet = [] #2D list of spritesheet split in to pieces

tileset = [
    {
        "name": "air",
        "icon": '.',
        "surface": pygame.Surface((100, 100), pygame.SRCALPHA), # empty transparent surface, size is placeholder
        "collidable": False # by default True if not specified
    },
    
    { # example tile configuration
        "name": "crate",
        "icon": '#',
        "surface": spritesheet[0][0]
    }
]

layouts = [ # it is going to be a 2D list of strings, each list containing the layout in tiles
    [
        ".........",
        ".##...##.",
        ".........",
        ".##...##.",
        "........."
    ]
    
]
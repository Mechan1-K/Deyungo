import pygame

class Room:
    def __init__(self, type):
        self.type = type
        self.tiles = [] # 2D list of tiles in the room, by id
        self.surface = pygame.Surface((800, 500))
    
    def draw(self, screen: pygame.Surface):
        self.surface.fill("#FFFF00")
        screen.blit(self.surface, (screen.get_width()//2-self.surface.get_width()//2,screen.get_height()//2-self.surface.get_height()//2))
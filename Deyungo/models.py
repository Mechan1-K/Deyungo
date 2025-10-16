import pygame

class Room:
    def __init__(self, type):
        self.type = type
        self.tiles = [] # 2D list of tiles in the room, by id
        self.surface = pygame.Surface((800, 480))
    
    def draw(self, screen: pygame.Surface):
        self.surface.fill("#FFFF00")
        for i in range(10):
            for j in range(480//80):
                pygame.draw.rect(self.surface, "#773300", (i*80 + 1, j*80 + 1, 78, 78))
        screen.blit(self.surface, (screen.get_width()//2-self.surface.get_width()//2,screen.get_height()//2-self.surface.get_height()//2))
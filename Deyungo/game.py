import pygame, random
from functions import *
from map_generator import *
from models import *

FPS = 60

pygame.init()

class Game:
    def __init__(self):
        self.FPS = FPS

        self.window = pygame.display.set_mode((1000, 600), pygame.RESIZABLE)
        self.screen = pygame.Surface((1000, 600))
        self.clock = pygame.time.Clock()

        random.seed()
        self.seed = random.randint(100000, 999999)
        random.seed(self.seed)

        self.map = []

        self.room = Room("")
    
    def events(self):
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                exit()
            
            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_SPACE:
                    random.seed()
                    self.seed = random.randint(100000, 999999)
                    random.seed(self.seed)
                    self.map = generate_map(self.seed, 10, 15, (20, 20))

    def draw(self):
        self.screen.fill("#000000")

        self.room.draw(self.screen)

        # ======================================================================
        # MAP DISPLAY
        # ======================================================================
        for i in range(len(self.map)):
            for j in range(len(self.map[i])):
                match self.map[i][j]:
                    case 0:
                        color = "#000000"
                    case 1:
                        color = "#FFFFFF"
                    case 2:
                        color = "#FF00FF"
                    case 3:
                        color = "#FFFF00"
                    case 4:
                        color = "#0000FF"
                    case 5:
                        color = "#FF0000"

                pygame.draw.rect(self.screen, color, (i * 10, j * 10, 10, 10))

        self.window.blit(scale_nostretch(self.screen, self.window.get_size()), (0, 0))
        pygame.display.update()


    def play(self):
        while True:
            self.events()
            self.draw()

if __name__ == "__main__":
    game = Game()
    game.play()
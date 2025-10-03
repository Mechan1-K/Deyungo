import pygame
from functions import *

pygame.init()

class Game:
    def __init__(self):
        self.window = pygame.display.set_mode((1000, 600), pygame.RESIZABLE)
        self.screen = pygame.Surface((1000, 600))
    
    def events(self):
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                exit()

    def draw(self):
        self.screen.fill("#FF0000")

        self.window.blit(scale_nostretch(self.screen, self.window.get_size()), (0, 0))
        pygame.display.update()


    def play(self):
        while True:
            self.events()
            self.draw()

game = Game()
game.play()
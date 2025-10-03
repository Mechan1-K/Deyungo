import pygame
from typing import overload

def scale_nostretch(surface: pygame.Surface, target_size: tuple[int, int]):
    """
    scale a surface to target size maintaining aspect ratio, adding black bars to vertical or horizontal edges
    """
    target_width, target_height = target_size
    original_width, original_height = surface.get_size()

    original_aspect = original_width / original_height
    target_aspect = target_width / target_height

    if original_aspect > target_aspect:
        new_width = target_width
        new_height = int(target_width / original_aspect)
    else:
        new_height = target_height
        new_width = int(target_height * original_aspect)
    
    scaled_surface = pygame.transform.smoothscale(surface, (new_width, new_height))

    result_surface = pygame.Surface((target_width, target_height), pygame.SRCALPHA)
    result_surface.blit(scaled_surface, ((target_width - new_width) // 2, (target_height - new_height) // 2))

    return result_surface

@overload
def load_image(path: str):
    ...

@overload
def load_image(path: str, scale: float = None):
    ...

@overload
def load_image(path: str, size: tuple = None):
    ...
# endregion
def load_image(path: str, size: tuple = None):
    if isinstance(size, tuple):
        return pygame.transform.scale(pygame.image.load(path), size)
    elif isinstance(size, float) or isinstance(size, int):
        return pygame.transform.scale_by(pygame.image.load(path), size)
    elif size == None:
        return pygame.image.load(path)
    else:
        raise TypeError("image size/scale must be a tuple/float/int")
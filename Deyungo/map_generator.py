# ==============================================================================
# WYGENEROWANE PROSTO Z CHAT GPT BEZ ŻADNYCH ZMIAN, KOMU BY SIĘ CHCIAŁO, PÓŹNIEJ SAMI ZROBIMY
# ==============================================================================

import random

def generate_map(seed, min_rooms, max_rooms, map_size):
    random.seed(seed)

    num_rooms = random.randint(min_rooms, max_rooms)
    width, height = map_size

    start = (width // 2, height // 2)
    rooms = {start}
    frontier = [start]

    directions = [(1,0), (-1,0), (0,1), (0,-1)]

    # Neighbor count helper
    def neighbor_count(pos, room_set):
        x, y = pos
        return sum(((x+dx, y+dy) in room_set) for dx, dy in directions)

    # Generate map
    while len(rooms) < num_rooms and frontier:
        current = random.choice(frontier)
        candidates = []
        for dx, dy in directions:
            new_room = (current[0]+dx, current[1]+dy)
            if 0 <= new_room[0] < width and 0 <= new_room[1] < height and new_room not in rooms:
                candidates.append(new_room)

        if candidates:
            candidates.sort(key=lambda r: neighbor_count(r, rooms))
            best = candidates[0] if random.random() < 0.7 else candidates[-1]
            rooms.add(best)
            frontier.append(best)

        if random.random() < 0.2 and current in frontier:
            frontier.remove(current)

    # Convert to 2D grid
    grid = [[0 for _ in range(width)] for _ in range(height)]
    for x, y in rooms:
        grid[y][x] = 1

    # Starter room
    sx, sy = start
    grid[sy][sx] = 2

    # Helper: find all rooms with exactly 1 neighbor
    single_neighbors = [r for r in rooms if neighbor_count(r, rooms) == 1 and r != start]
    if len(single_neighbors) < 3:
        # Not enough corridor ends, try adding temporary corridors
        # We'll just fudge by picking rooms with minimal neighbors instead
        single_neighbors = sorted([r for r in rooms if r != start],
                                  key=lambda r: neighbor_count(r, rooms))

    used = set()
    # Boss: farthest from start among single_neighbors
    boss = max(single_neighbors, key=lambda r: abs(r[0]-sx)+abs(r[1]-sy))
    bx, by = boss
    grid[by][bx] = 5
    used.add(boss)
    single_neighbors.remove(boss)

    # Treasure
    treasure = random.choice(single_neighbors)
    tx, ty = treasure
    grid[ty][tx] = 3
    used.add(treasure)
    single_neighbors.remove(treasure)

    # Shop
    shop = random.choice(single_neighbors)
    shx, shy = shop
    grid[shy][shx] = 4
    used.add(shop)

    return grid


# Example usage
if __name__ == "__main__":
    seed = 42
    dungeon = generate_map(seed, min_rooms=15, max_rooms=30, map_size=(20, 15))

    symbols = {0: ".", 1: "#", 2: "S", 3: "T", 4: "$", 5: "B"}
    for row in dungeon:
        print("".join(symbols[cell] for cell in row))

import pygame
screen=pygame.display.set_mode((600, 600))
black=0, 0, 0
white=255, 255, 255
red=255, 0, 0
green=0, 255, 0
blue=0, 0, 255
screen.fill(white)
pygame.display.update()

#creating a rectangle class

class circle:
    def __init__(self, color, pos, radius, width):
        self.circle_surf=screen
        self.circle_color=color
        self.circle_pos=pos
        self.circle_radius=radius
        self.circle_width=width

    def draw(self):
        self.Draw_circle=pygame.draw.circle(self.circle_surf,
                                self.circle_color, 
                                self.circle_pos,
                                self.circle_radius,
                                self.circle_width)


# creating objects

greencircle=circle(green, (50, 50), 100, 0)
redcircle=circle(red, (150, 150), 100, 0)
bluecircle=circle(blue,  (250, 250), 100, 0)


running=True
while running:
    greencircle.draw()
    redcircle.draw()
    bluecircle.draw()
    pygame.display.update()

    for event in pygame.event.get(): # load events of pygame
        if event.type==pygame.QUIT:
            running=False

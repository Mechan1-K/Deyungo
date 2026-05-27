from django.db import models

class Item(models.Model):
    name = models.CharField(max_length=100, verbose_name="Nazwa")
    description = models.TextField(verbose_name="Opis")
    image = models.ImageField(upload_to='items/', blank=True, null=True, verbose_name="Ikonka/Obrazek")

    def __str__(self):
        return self.name

    class Meta:
        verbose_name = "Przedmiot"
        verbose_name_plural = "Przedmioty"

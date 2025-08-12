from django.db import models

# Example model
class SensorConfig(models.Model):
    register = models.IntegerField()
    value = models.IntegerField()

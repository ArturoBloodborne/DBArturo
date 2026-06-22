from django.urls import path, include
from .routers import router


urlpatterns = [
    path("api-art-v1/", include(router.urls)),
    path("api-auth/", include("rest_framework.urls"))
]
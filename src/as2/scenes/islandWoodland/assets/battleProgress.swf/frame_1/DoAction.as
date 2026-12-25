scene = _root.camera.scene;
_alpha = 50;
onEnterFrame = function()
{
   truck._x = lineLength._x + lineLength._width * (scene.vehicle3._x / scene.rightLimit);
   player._x = lineLength._x + lineLength._width * (scene.char._x / scene.rightLimit);
};

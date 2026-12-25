stop();
baseGround = 60;
gravity = 1.5;
createEmptyMovieClip("model", 0);
model._y = baseGround;
model._alpha = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", model);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(model.loadingFinished)
   {
      _parent.createModel();
      model.avatar.nextFrame();
      model._xscale *= -1;
      model._alpha = 100;
      delete this.onEnterFrame;
      delete model.onRollOver;
      delete model.onPress;
      delete model.onRelease;
      nextFrame();
   }
};

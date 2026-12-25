stop();
this.onEnterFrame = function()
{
   if(this.hitTest(_parent.char.hit))
   {
      _parent.char.flying = false;
      _parent.char.avatar.packFrame = 1;
      _parent.char.avatar.setParts();
      _parent.char.hurting = true;
      _global.mouseFollow = false;
      _parent.char.spin = 10;
      _parent.char.avatar.gotoAndPlay("hurt");
      _parent.char.speed = -20;
      _parent.char.vSpeed = 5;
      delete this.onEnterFrame;
      play();
   }
};

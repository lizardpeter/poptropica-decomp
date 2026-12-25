function checkHit()
{
   if(this.hitTest(_parent.char.coordinates.x, _parent.char.coordinates.y, true) || caught)
   {
      if(!caught)
      {
         delete _parent.char.onEnterFrame;
         _parent.char.avatar.stop();
         caught = true;
         _parent.char.avatar.FunBrain_so.data.timeWarp = true;
         _root.takeClick._visible = true;
      }
      if(_parent.char.glow.strength < 2)
      {
         _parent.char.glow.strength += 0.1;
         _parent.char.filters = _parent.char.filtersArray;
      }
      else
      {
         _parent.char._alpha -= 10;
         if(_parent.char._alpha <= 0)
         {
            _parent.char.exitRoom(this);
            delete this.onEnterFrame;
         }
      }
   }
}
desc = ["Freezer", 350, 910];

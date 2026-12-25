function loadNotes()
{
   if(!_root.camera.scene.char.avatar.FunBrain_so.data["spyNotes" + _currentframe])
   {
      fldNotes.text = "";
   }
   else
   {
      fldNotes.text = _root.camera.scene.char.avatar.FunBrain_so.data["spyNotes" + _currentframe];
   }
   if(_currentframe == 1)
   {
      btnUp._visible = false;
   }
   else
   {
      btnUp._visible = true;
   }
   btnDown._visible = false;
   if(_currentframe != _totalframes)
   {
      i = _currentframe + 1;
      while(i <= _totalframes)
      {
         checkedEvent = "gotClue" + i;
         if(_root.camera.scene.char.avatar.checkEvent(checkedEvent))
         {
            btnDown._visible = true;
         }
         i++;
      }
   }
   overlay._alpha = 170;
   overlay.onEnterFrame = function()
   {
      if(this._alpha > 0)
      {
         this._alpha -= 10;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   checkedEvent = "gotClue" + _currentframe;
   if(!_root.camera.scene.char.avatar.checkEvent(checkedEvent) && _currentframe != 1)
   {
      if(goingUp)
      {
         prevFrame();
      }
      else
      {
         nextFrame();
      }
   }
}
function fadeIn(clip)
{
   clip._alpha = -50;
   clip.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
stop();
loadNotes();

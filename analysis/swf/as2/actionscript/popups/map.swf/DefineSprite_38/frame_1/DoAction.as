stop();
_visible = false;
var sPath = "popups/maps/" + _root.island + ".swf";
var mapLoader = new MovieClipLoader();
var mapListener = new Object();
var visited = _root.camera.scene.char.avatar.loadVisited().split(",");
mapListener.onLoadError = function()
{
   _visible = true;
   LabelClip._visible = false;
};
mapListener.onLoadInit = function(targMC)
{
   blimpText = "Go to the blimp on Main Street\nto travel to another island.";
   targMC.blimp.onRollOver = function()
   {
      LabelClip.Activated = true;
      LabelClip.panelName.text = blimpText;
      LabelClip.balloon._width = LabelClip.panelName.textWidth + 20;
      LabelClip.balloon._x = (- LabelClip.balloon._width) / 2 + 1;
   };
   targMC.blimp.onRollOut = function()
   {
      LabelClip.Activated = false;
   };
   LabelClip._alpha = 0;
   LabelClip.Activated = false;
   LabelClip.onEnterFrame = function()
   {
      this._x += (_xmouse - this._x) / 4;
      this._y += (_ymouse - 20 - this._y) / 4;
      if(this._x < -320 + this.balloon._width / 2)
      {
         this._x = -320 + this.balloon._width / 2;
      }
      else if(this._x > 320 - this.balloon._width / 2)
      {
         this._x = 320 - this.balloon._width / 2;
      }
      if(this.Activated)
      {
         if(this._alpha < 100)
         {
            this._alpha += 10;
         }
      }
      else if(this._alpha > 0)
      {
         this._alpha += -20;
      }
   };
   for(var prop in targMC)
   {
      if(prop.indexOf("panel") != -1)
      {
         targMC[prop]._visible = false;
         iPanelIndex = int(prop.substring(5,prop.length));
         if(iPanelIndex == _root.camera.scene.roomNo)
         {
            targMC[prop].nextFrame();
         }
         if(visited[iPanelIndex] == 1)
         {
            targMC[prop]._visible = true;
            targMC[prop].onRollOver = function()
            {
               trace("over " + prop + " roomName = " + this.RoomName);
               LabelClip.Activated = true;
               LabelClip.panelName.text = this.RoomName;
               LabelClip.balloon._width = LabelClip.panelName.textWidth + 20;
               LabelClip.balloon._x = (- LabelClip.balloon._width) / 2 + 1;
            };
            targMC[prop].onRollOut = function()
            {
               LabelClip.Activated = false;
            };
         }
      }
   }
   gotoAndStop(2);
   _visible = true;
};
mapLoader.addListener(mapListener);
mapLoader.loadClip(sPath,mapHolderMC);

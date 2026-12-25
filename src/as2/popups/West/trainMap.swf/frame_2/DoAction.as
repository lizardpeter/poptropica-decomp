function clickStar()
{
   _root.takeClick._visible = true;
   trainMover = scene.createEmptyMovieClip("trainMover", scene.getNextHighestDepth());
   trainMover.desc = this._name;
   trainMover.posX = this.posX;
   trainMover.posY = this.posY;
   scene.char._visible = false;
   delete scene.char.onEnterFrame;
   scene.train.vx = 0;
   scene.trainStartX = scene.char._x;
   scene.trainStartY = scene.char._y;
   trainMover.onEnterFrame = function()
   {
      this._parent.train.vx += -0.1;
      this._parent.train._x += this._parent.train.vx;
      this._parent.char._x += this._parent.train.vx;
      if(this._parent.train.vx < -10)
      {
         delete this.onEnterFrame;
         if(!this._parent.char.avatar.checkEvent("west_bankRobbed") && this._parent.char.avatar.checkItem(this._parent.spudGunNum))
         {
            this._parent.loseRobbery = function()
            {
               _root.char.loadScene(_root.desc, _root.camera.scene.trainStartX, _root.camera.scene.trainStartY, _root.island);
            };
            this._parent.winRobbery = function()
            {
               _root.camera.scene.char.avatar.completeEvent("west_bankRobbed");
               _root.popupClip.onRollOver = _root.popupClose.onRollOver = function()
               {
                  _root.pointer.gotoAndStop("loading");
               };
               _root.camera.scene.wait = 0;
               _root.camera.scene.onEnterFrame = function()
               {
                  this.wait++;
                  if(this.wait > 30)
                  {
                     delete this.onEnterFrame;
                     this.char.loadScene(this.trainMover.desc, this.trainMover.posX, this.trainMover.posY, "West");
                  }
               };
            };
            _root.popup("West/trainRobbery.swf", true, true, true);
         }
         else
         {
            _root.char.loadScene(this.desc, this.posX, this.posY, "West");
         }
      }
   };
   _root.popupClose.btnClose.onRelease();
}
scene = _root.camera.scene;
DiamondPlains02.posX = 3880;
DiamondPlains02.posY = 1020;
DosCactos.posX = 5485;
DosCactos.posY = 2230;
RockRidge.posX = 3132;
RockRidge.posY = 1060;
DiamondPlains02.onRelease = DosCactos.onRelease = RockRidge.onRelease = clickStar;
youAreHere._x = this[_root.desc]._x;
youAreHere._y = this[_root.desc]._y;
this[_root.desc]._visible = false;

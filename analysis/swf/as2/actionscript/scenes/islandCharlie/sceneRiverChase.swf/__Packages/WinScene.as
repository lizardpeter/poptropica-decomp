class WinScene
{
   var char;
   var charDest;
   var charlie;
   var scene;
   var t;
   function WinScene(mc, player, charles, dMgr)
   {
      this.scene = mc;
      this.char = player;
      this.charlie = charles;
      var _loc3_ = this.scene.endClip;
      mc = this.scene.createEmptyMovieClip("charDest",dMgr.getBackDepth());
      mc._x = _loc3_._x + 594;
      mc._y = _loc3_._y - 132;
      this.charDest = mc;
      mc = this.scene.attachMovie("PlatformHit","climbHit",dMgr.getBackDepth());
      mc._alpha = 0;
      mc._height = 200;
      mc._width = 50;
      mc._x = this.charDest._x;
      mc._y = this.charDest._y + 100;
   }
   function showCharlie(x, y)
   {
      this.charlie._x = this.charlie.targetX = x;
      this.charlie._y = this.charlie.ground = this.charlie.baseGround = y;
      this.charlie.checkHits = true;
      this.charlie._visible = true;
      this.charlie.action("grief");
      this.scene.climbHit.onEnterFrame = mx.utils.Delegate.create(this,this.charlieGrief);
   }
   function doStart()
   {
      this.showCharlie(this.charDest._x,this.scene.riverFg._y + this.charlie._height / 2);
      this.scene.climbHit.funcName = "climbHit";
      this.char.avatar.loadPart("item","wkwonka");
      this.charDest.targetFunction = mx.utils.Delegate.create(this,this.playerAtEnd);
      this.char.clickClipTarget(this.scene.charDest);
   }
   function playerAtEnd()
   {
      this.char.avatar.completeEvent("charlie_savedCharlie");
      this.char.sayFunction = mx.utils.Delegate.create(this,this.doCrouch);
      _root.manualSay(this.char,"Hang on, Charlie!");
   }
   function doCrouch()
   {
      delete this.char.sayFunction;
      this.char.targetX = this.char._x;
      this.char.targetY = this.char._y;
      this.char.speed = 0;
      _root.camera.scene.placeFunction = mx.utils.Delegate.create(this,this.playerCrouched);
      this.char.action("place");
   }
   function playerCrouched()
   {
      this.char.charState = "stand";
      this.char.sayFunction = mx.utils.Delegate.create(this,this.charlieJump);
      _root.manualSay(this.char,"Jump Charlie!");
      delete this.char.onEnterFrame;
      this.char.avatar.stop();
   }
   function charlieJump()
   {
      delete this.char.sayFunction;
      delete this.scene.climbHit.onEnterFrame;
      this.charlie.clickClipTarget(this.scene.climbHit);
      this.charlie.reachedTargetFunction = mx.utils.Delegate.create(this,this.charlieOnCane);
   }
   function charlieOnCane()
   {
      this.t = 0;
      this.scene.climbHit.onEnterFrame = mx.utils.Delegate.create(this,this.waitEnd);
   }
   function waitEnd()
   {
      if(++this.t >= 25)
      {
         delete this.scene.climbHit.onEnterFrame;
         this.char.loadScene("ChocolateRoom");
      }
   }
   function charlieGrief()
   {
      if(this.charlie.charState == null)
      {
         this.charlie.action("grief");
      }
   }
}

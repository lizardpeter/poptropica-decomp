class ExternalSoundstage2 extends BacklotScene
{
   var _player;
   var lastX;
   function ExternalSoundstage2(container, base)
   {
      super(container,base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.panBoundingBox;
      super.baseGround = 1137;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "External Soundstage 2";
      super.roomNo = 792;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._player.clip.avatar.FunBrain_so.data.backlot_prevScene = _root.desc;
      this.lastX = this._player.clip._x;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
      if(super.avatar.checkEvent("backlot_completeSoundstage2"))
      {
         super.sceneContainer.flashingLight._visible = false;
      }
   }
   function update()
   {
      var _loc3_ = 0;
      while(_loc3_ < 5)
      {
         if(this._player.clip.avatar.hit.hitTest(super.sceneContainer.swing_mc["b" + _loc3_].hit) && this.lastX != this._player.clip._x)
         {
            if(this._player.clip._x < this.lastX && super.sceneContainer.swing_mc["b" + _loc3_]._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(super.sceneContainer.swing_mc["b" + _loc3_],{time:0.5,_rotation:25,delay:0,transition:"easeOutQuad"});
               caurina.transitions.Tweener.addTween(super.sceneContainer.swing_mc["b" + _loc3_],{time:0.5,_rotation:0,delay:0.5,transition:"easeOutQuad"});
            }
            else if(this._player.clip._x > this.lastX && super.sceneContainer.swing_mc["b" + _loc3_]._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(super.sceneContainer.swing_mc["b" + _loc3_],{time:0.5,_rotation:-25,delay:0,transition:"easeOutQuad"});
               caurina.transitions.Tweener.addTween(super.sceneContainer.swing_mc["b" + _loc3_],{time:0.5,_rotation:0,delay:0.5,transition:"easeOutQuad"});
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      this.lastX = this._player.clip._x;
   }
}

class ExternalSoundstage2 extends BacklotScene
{
   function ExternalSoundstage2(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(1137);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("External Soundstage 2");
      super.__set__roomNo(792);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._player.__get__clip().avatar.FunBrain_so.data.backlot_prevScene = _root.desc;
      this.lastX = this._player.__get__clip()._x;
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      if(super.__get__avatar().checkEvent("backlot_completeSoundstage2"))
      {
         super.__get__sceneContainer().flashingLight._visible = false;
      }
   }
   function update() /*: 8 */
   {
      for(var _loc3_ = 0; _loc3_ < 5; _loc3_++)
      {
         if(this._player.__get__clip().avatar.hit.hitTest(super.__get__sceneContainer().swing_mc["b" + _loc3_].hit) && this.lastX != this._player.__get__clip()._x)
         {
            if(this._player.__get__clip()._x < this.lastX && super.__get__sceneContainer().swing_mc["b" + _loc3_]._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(super.__get__sceneContainer().swing_mc["b" + _loc3_], {time: 0.5, _rotation: 25, delay: 0, transition: "easeOutQuad"});
               caurina.transitions.Tweener.addTween(super.__get__sceneContainer().swing_mc["b" + _loc3_], {time: 0.5, _rotation: 0, delay: 0.5, transition: "easeOutQuad"});
            }
            else if(this._player.__get__clip()._x > this.lastX && super.__get__sceneContainer().swing_mc["b" + _loc3_]._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(super.__get__sceneContainer().swing_mc["b" + _loc3_], {time: 0.5, _rotation: -25, delay: 0, transition: "easeOutQuad"});
               caurina.transitions.Tweener.addTween(super.__get__sceneContainer().swing_mc["b" + _loc3_], {time: 0.5, _rotation: 0, delay: 0.5, transition: "easeOutQuad"});
            }
         }
      }
      this.lastX = this._player.__get__clip()._x;
   }
}

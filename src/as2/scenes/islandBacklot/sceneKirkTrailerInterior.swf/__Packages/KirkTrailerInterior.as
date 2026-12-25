class KirkTrailerInterior extends BacklotScene
{
   function KirkTrailerInterior(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(500);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Kirk Trailer Interior");
      super.__set__roomNo(791);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16639926, 4536617, "mannequin", 442, 1, "bl_indiana", "bartenderpub", "nim2", "egyptarch", 1, 1, "skullmainhaylady", "nim2"), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16441545, 1969927, "mannequin", 15, "sideburns", 1, "z_disco2", "z_disco2", "wwannouncer", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._npc1.__get__clip()._xscale = -100;
      this._npc2.__get__clip()._xscale = -100;
      super.__get__base().nextFrame();
   }
   function init()
   {
      for(var _loc4_ = 1; _loc4_ < 3; _loc4_++)
      {
         super.__get__sceneContainer()["char" + _loc4_].onPress = super.__get__sceneContainer()["char" + _loc4_].accessCharOutfit;
      }
      super.__get__sceneContainer().sprayhit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().sprayhit.onRelease = Delegate.create(this, this.sprayhitOnRelease);
      var _loc6_ = super.__get__sceneContainer().mirrorMask;
      var _loc5_ = super.__get__sceneContainer().createEmptyMovieClip("mirrorClip", super.__get__sceneContainer().getNextHighestDepth());
      _loc5_.swapDepths(this.__get__char());
      _loc5_._x = _loc6_._x;
      _loc5_._y = _loc6_._y;
      _loc5_.mirror = super.__get__sceneContainer().mirror;
      _loc5_.charMatrix = new flash.geom.Matrix();
      _loc5_.charBitmap = new flash.display.BitmapData(_loc6_._width + 20, _loc6_._height + 20, true, 16777215);
      _loc5_.charMatrix.translate(-_loc5_._x + 20, -_loc5_._y - 30);
      _loc5_.attachBitmap(_loc5_.charBitmap, 1);
      _loc5_._alpha = 15;
      _loc5_.setMask(_loc6_);
      _loc5_.onEnterFrame = function()
      {
         this.mirror._visible = false;
         this._visible = false;
         this.charBitmap.draw(this._parent, this.charMatrix);
         this.mirror._visible = true;
         this._visible = true;
      };
   }
   function sprayhitOnRelease()
   {
      this.doSpray();
   }
   function doSpray() /*: 5 */
   {
      var cnt = 0;
      super.__get__sceneContainer().spray_mc.onEnterFrame = function()
      {
         cnt++;
         var _loc3_ = this.getNextHighestDepth();
         var _loc2_ = this.attachMovie("sPuff", "sPuff" + _loc3_, _loc3_);
         _loc2_._xscale = _loc2_._yscale = Math.random() * 50;
         _loc2_._y = Math.random() * 20;
         _loc2_._x = 0 - Math.random() * 10;
         _loc2_._alpha = 40 + Math.random() * 60;
         _loc2_.onEnterFrame = function()
         {
            this._xscale = this._yscale = this._yscale + Math.random() * 20 + 20;
            this._alpha -= 5;
            this._y = this._y - Math.floor(Math.random() * 5 - 1) - Math.random() * 5;
            this._x -= 10;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
         if(cnt >= 30)
         {
            delete this.onEnterFrame;
         }
      };
   }
}

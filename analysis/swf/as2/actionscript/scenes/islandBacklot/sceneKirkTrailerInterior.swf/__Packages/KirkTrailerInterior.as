class KirkTrailerInterior extends BacklotScene
{
   var _alpha;
   var _npc1;
   var _npc2;
   var _parent;
   var _player;
   var _visible;
   var _x;
   var _xscale;
   var _y;
   var _yscale;
   var attachMovie;
   var char;
   var charBitmap;
   var charMatrix;
   var getNextHighestDepth;
   var mirror;
   var onEnterFrame;
   var removeMovieClip;
   function KirkTrailerInterior(container, base)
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
      super.baseGround = 500;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Kirk Trailer Interior";
      super.roomNo = 791;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16639926,4536617,"mannequin",442,1,"bl_indiana","bartenderpub","nim2","egyptarch",1,1,"skullmainhaylady","nim2"),[0,0,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,1969927,"mannequin",15,"sideburns",1,"z_disco2","z_disco2","wwannouncer",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._npc1.clip._xscale = -100;
      this._npc2.clip._xscale = -100;
      super.base.nextFrame();
   }
   function init()
   {
      var _loc4_ = 1;
      while(_loc4_ < 3)
      {
         super.sceneContainer["char" + _loc4_].onPress = super.sceneContainer["char" + _loc4_].accessCharOutfit;
         _loc4_ = _loc4_ + 1;
      }
      super.sceneContainer.sprayhit.onRollOver = _root.useArrow;
      super.sceneContainer.sprayhit.onRelease = Delegate.create(this,this.sprayhitOnRelease);
      var _loc6_ = super.sceneContainer.mirrorMask;
      var _loc5_ = super.sceneContainer.createEmptyMovieClip("mirrorClip",super.sceneContainer.getNextHighestDepth());
      _loc5_.swapDepths(this.char);
      _loc5_._x = _loc6_._x;
      _loc5_._y = _loc6_._y;
      _loc5_.mirror = super.sceneContainer.mirror;
      _loc5_.charMatrix = new flash.geom.Matrix();
      _loc5_.charBitmap = new flash.display.BitmapData(_loc6_._width + 20,_loc6_._height + 20,true,16777215);
      _loc5_.charMatrix.translate(- _loc5_._x + 20,- _loc5_._y - 30);
      _loc5_.attachBitmap(_loc5_.charBitmap,1);
      _loc5_._alpha = 15;
      _loc5_.setMask(_loc6_);
      _loc5_.onEnterFrame = function()
      {
         this.mirror._visible = false;
         this._visible = false;
         this.charBitmap.draw(this._parent,this.charMatrix);
         this.mirror._visible = true;
         this._visible = true;
      };
   }
   function sprayhitOnRelease()
   {
      this.doSpray();
   }
   function doSpray()
   {
      var cnt = 0;
      super.sceneContainer.spray_mc.onEnterFrame = function()
      {
         cnt++;
         var _loc3_ = this.getNextHighestDepth();
         var _loc2_ = this.attachMovie("sPuff","sPuff" + _loc3_,_loc3_);
         _loc2_._xscale = _loc2_._yscale = Math.random() * 50;
         _loc2_._y = Math.random() * 20;
         _loc2_._x = - Math.random() * 10;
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

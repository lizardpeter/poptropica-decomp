class CluePane2 extends MovieClip
{
   var clueClips;
   var onPress;
   static var CLUE_HEIGHT;
   static var CLUE_WIDTH;
   static var X_SPACE = 15;
   static var Y_SPACE = 10;
   static var X_PAD = 40;
   static var Y_PAD = 60;
   var animateCount = 0;
   function CluePane2()
   {
      super();
   }
   function showClues(sayList)
   {
      var _loc8_ = TextWriter2.ClueChar;
      var _loc5_;
      var _loc3_;
      var _loc7_;
      var _loc4_ = 1;
      var _loc6_ = sayList.length;
      this.clueClips = [];
      var _loc2_;
      _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         _loc5_ = sayList[_loc2_];
         _loc7_ = _loc5_.getText().indexOf(_loc8_);
         if(_loc7_++ != -1)
         {
            _loc3_ = this.attachMovie("ClueClip2","clue" + _loc4_,_loc4_);
            _loc3_.init(_loc5_,_loc4_);
            this.clueClips.push(_loc3_);
            _loc4_ = _loc4_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc6_ = _loc3_._totalframes;
      _loc2_ = _loc4_;
      while(_loc2_ <= _loc6_)
      {
         _loc3_ = this.attachMovie("ClueClip2","clue" + _loc2_,_loc2_);
         _loc3_.init(null,_loc2_);
         this.clueClips.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      CLUE_WIDTH = _loc3_.clueFrame._width;
      CLUE_HEIGHT = _loc3_.clueFrame._height;
      this.randomizeClues();
      this.positionClues();
   }
   function positionClues()
   {
      var _loc7_ = Math.floor(640 - X_PAD);
      var _loc4_;
      var _loc3_ = X_PAD;
      var _loc5_ = Y_PAD;
      var _loc6_ = this.clueClips.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = this.clueClips[_loc2_];
         _loc4_._x = _loc3_;
         _loc4_._y = _loc5_;
         _loc3_ += CLUE_WIDTH + X_SPACE;
         if(_loc3_ + CLUE_WIDTH > _loc7_)
         {
            _loc3_ = X_PAD;
            _loc5_ += CLUE_HEIGHT + Y_SPACE;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeClue(clue)
   {
      var _loc7_ = clue.getName();
      var _loc3_;
      _loc3_ = this.clueClips.length - 1;
      while(_loc3_ >= 0)
      {
         if(this.clueClips[_loc3_]._name == _loc7_)
         {
            break;
         }
         _loc3_ = _loc3_ - 1;
      }
      if(_loc3_ < 0)
      {
         return undefined;
      }
      var _loc6_ = this.clueClips.length - 1;
      var _loc4_ = this.clueClips[_loc6_];
      var _loc5_;
      var _loc2_ = _loc6_ - 1;
      while(_loc2_ >= _loc3_)
      {
         _loc5_ = this.clueClips[_loc2_];
         this.clueClips[_loc2_] = _loc4_;
         _loc4_ = _loc5_;
         _loc2_ = _loc2_ - 1;
      }
      _loc4_.doRemove();
      this.clueClips.length = _loc6_;
   }
   function doEnable()
   {
      if(--this.animateCount == 0)
      {
         delete this.onPress;
      }
   }
   function doDisable()
   {
      this.animateCount++;
      this.onPress = this.empty;
   }
   function randomizeClues()
   {
      var _loc3_ = this.clueClips.length;
      var _loc4_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         _loc4_ = (_loc2_ + Math.floor(Math.random() * (_loc3_ - 1) + 1)) % _loc3_;
         _loc5_ = this.clueClips[_loc2_];
         this.clueClips[_loc2_] = this.clueClips[_loc4_];
         this.clueClips[_loc4_] = _loc5_;
         _loc2_ = _loc2_ + 1;
      }
   }
   function empty()
   {
   }
}

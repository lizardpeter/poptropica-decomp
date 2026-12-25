class CluePane extends MovieClip
{
   var clueClips;
   var clueDepth;
   var onPress;
   var toolTip;
   static var CLUE_HEIGHT;
   static var CLUE_WIDTH;
   static var X_SPACE = 15;
   static var Y_SPACE = 10;
   static var X_PAD = 60;
   static var Y_PAD = 95;
   var animateCount = 0;
   function CluePane()
   {
      super();
      this.toolTip = this.attachMovie("ToolTip","toolTip",99999);
      ClueClip.TipClip = this.toolTip;
      this.clueDepth = 1;
   }
   function showClues(clueList)
   {
      var _loc4_;
      var _loc3_;
      var _loc5_ = clueList.length;
      this.clueClips = new Array(_loc5_);
      var _loc7_ = this.toolTip;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         _loc4_ = clueList[_loc2_];
         _loc3_ = this.attachMovie("ClueClip",_loc4_.getName(),this.clueDepth + _loc2_);
         _loc3_.init(_loc4_);
         this.clueClips[_loc2_] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      this.clueDepth += _loc5_;
      CLUE_WIDTH = _loc3_.clueFrame._width;
      CLUE_HEIGHT = _loc3_.clueFrame._height;
      this.positionClues();
   }
   function positionClues()
   {
      var _loc7_ = Math.floor(this._width - X_PAD);
      var _loc4_;
      var _loc3_ = X_PAD + CLUE_WIDTH / 2;
      var _loc5_ = Y_PAD;
      var _loc6_ = this.clueClips.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = this.clueClips[_loc2_];
         _loc4_._x = _loc3_;
         _loc4_._y = _loc5_;
         _loc3_ += CLUE_WIDTH + X_SPACE;
         if(_loc3_ + CLUE_WIDTH / 2 > _loc7_)
         {
            _loc3_ = X_PAD + CLUE_WIDTH / 2;
            _loc5_ += CLUE_HEIGHT + Y_SPACE;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addClue(clue)
   {
      var _loc4_ = clue.getName();
      var _loc2_ = this.attachMovie("ClueClip",_loc4_,this.clueDepth++);
      _loc2_.init(clue);
      var _loc3_ = this.clueClips[this.clueClips.length - 1];
      _loc2_._y = _loc3_._y;
      _loc2_._x = _loc3_._x + CLUE_WIDTH + X_SPACE;
      if(_loc2_._x + 0.5 * CLUE_WIDTH > Math.floor(this._width - X_PAD))
      {
         _loc2_._x = X_PAD + CLUE_WIDTH / 2;
         _loc2_._y = _loc3_._y + CLUE_HEIGHT + Y_SPACE;
      }
      _loc2_.doAdd();
      this.clueClips.push(_loc2_);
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
   function empty()
   {
   }
   function animateDone()
   {
      this.doEnable();
   }
}

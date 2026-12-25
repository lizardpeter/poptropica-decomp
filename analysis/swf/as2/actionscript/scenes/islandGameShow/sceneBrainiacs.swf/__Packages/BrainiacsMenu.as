class BrainiacsMenu extends MovieClip
{
   var menuCount;
   var menuList;
   var onEnterFrame;
   var onPress;
   var user;
   var BASE_DEPTH = 10000;
   var RADIUS = 200;
   function BrainiacsMenu()
   {
      super();
   }
   function init(client)
   {
      CategoryMenu.MainMenu = this;
      this.user = client;
   }
   function initMenus(categories)
   {
      var _loc3_;
      var _loc5_ = 6.283185307179586 / categories.length;
      this.menuCount = categories.length;
      this.menuList = new Array(this.menuCount);
      var _loc2_ = 0;
      while(_loc2_ < this.menuCount)
      {
         _loc3_ = this.attachMovie("CategoryMenu","menu" + _loc2_,_loc2_);
         _loc3_.theta = _loc2_ * _loc5_;
         _loc3_.init(categories[_loc2_]);
         this.setPosition(_loc3_,_loc2_);
         this.menuList[_loc2_] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      this.doEnable();
   }
   function doQuestion(q)
   {
      this.user.doQuestion(q);
   }
   function getRandSelection()
   {
      var _loc4_ = Math.floor(Math.random() * this.menuCount);
      var _loc2_ = _loc4_;
      var _loc3_;
      do
      {
         _loc3_ = this.menuList[_loc2_];
         if(_loc3_.hasQuestions())
         {
            break;
         }
         _loc2_ = (_loc2_ + 1) % this.menuCount;
      }
      while(_loc2_ != _loc4_);
      return _loc3_.getRandSelection();
   }
   function setCategories(catList)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.menuCount)
      {
         this.menuList[_loc2_].setCategory(catList[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function setPosition(mc, index)
   {
      var _loc4_ = Math.sin(mc.theta);
      var _loc3_ = Math.cos(mc.theta);
      mc._x = this.RADIUS * _loc4_;
      mc._alpha = 20 + 80 * _loc3_;
      mc._xscale = mc._yscale = 80 + 20 * _loc3_;
      mc.swapDepths(this.BASE_DEPTH + this.menuCount * Math.round(100 * _loc3_) + index);
      if(Math.abs(mc._x) < mc._width && _loc3_ > 0)
      {
         mc.doEnable();
      }
      else
      {
         mc.doDisable();
      }
   }
   function scrollMenus()
   {
      var _loc5_ = this._ymouse;
      var _loc6_ = this._xmouse;
      if(_loc5_ < 0 || _loc5_ > this._height || Math.abs(_loc6_) > this._width / 2)
      {
         return undefined;
      }
      var _loc4_ = (- _loc6_) / 2000;
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.menuCount)
      {
         _loc3_ = this.menuList[_loc2_];
         _loc3_.theta += _loc4_;
         this.setPosition(_loc3_,_loc2_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function hasQuestions()
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.menuCount)
      {
         _loc3_ = this.menuList[_loc2_];
         if(_loc3_.hasQuestions())
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function doEnable()
   {
      this.onEnterFrame = this.scrollMenus;
      delete this.onPress;
   }
   function doDisable()
   {
      delete this.onEnterFrame;
      this.onPress = this.empty;
   }
   function empty()
   {
   }
}

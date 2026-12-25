class CategoryMenu extends MovieClip
{
   var btns;
   var category;
   var fldTitle;
   var onPress;
   var onRelease;
   var usedCount;
   static var MainMenu;
   static var USED_QUESTION_ALPHA = 20;
   function CategoryMenu()
   {
      super();
   }
   function init(cat)
   {
      this.usedCount = 0;
      this.initButtons();
      this.setCategory(cat);
   }
   function initButtons()
   {
      function doClick()
      {
         me.selectQuestion(this);
      }
      this.btns = [];
      var _loc4_ = 0;
      var _loc3_ = this["btn" + _loc4_];
      while(_loc3_ != null)
      {
         this.btns[_loc4_] = _loc3_;
         _loc3_.onRollOver = _root.useArrow;
         _loc3_.onRelease = doClick;
         _loc3_.id = _loc4_;
         _loc4_ = _loc4_ + 1;
         _loc3_ = this["btn" + _loc4_];
      }
      var me = this;
   }
   function selectQuestion(mc)
   {
      this.usedCount++;
      mc.enabled = false;
      mc._alpha = USED_QUESTION_ALPHA;
      MainMenu.doQuestion(this.category.getQuestion(mc.id));
   }
   function getRandSelection()
   {
      var _loc3_;
      var _loc4_ = Math.floor(Math.random() * this.btns.length);
      var _loc2_ = _loc4_;
      do
      {
         _loc3_ = this.btns[_loc2_];
         if(_loc3_.enabled == true)
         {
            break;
         }
         _loc2_ = (_loc2_ + 1) % this.btns.length;
      }
      while(_loc2_ != _loc4_);
      this.usedCount++;
      _loc3_.enabled = false;
      _loc3_._alpha = USED_QUESTION_ALPHA;
      return {category:this.category,question:this.category.getQuestion(_loc3_.id)};
   }
   function hasQuestions()
   {
      return this.usedCount < this.btns.length;
   }
   function setCategory(cat)
   {
      this.category = cat;
      this.fldTitle.text = cat.getTitle();
   }
   function doEnable()
   {
      delete this.onPress;
      delete this.onRelease;
   }
   function doDisable()
   {
      this.onPress = this.onRelease = this.empty;
   }
   function empty()
   {
   }
}

class ItemViewer
{
   var mX = 640;
   var mY = 110;
   var ITEM_X_OFFSET = 70;
   var mShowingItem = false;
   function ItemViewer(container)
   {
      this.mContainer = container;
      this.mItemContainer = this.mContainer.createEmptyMovieClip("itemViewerContainer", this.mItemContainer.getNextHighestDepth());
      this.mItemContainer._x = this.mX;
      this.mItemContainer._y = this.mY;
      this.mQueue = new Array();
   }
   function add(item)
   {
      this.queue("items/item" + item + ".swf");
      if(!this.mShowingItem)
      {
         this.showNextItem();
      }
   }
   function addPath(path)
   {
      this.queue(path);
      if(!this.mShowingItem)
      {
         this.showNextItem();
      }
   }
   function showNextItem()
   {
      var _loc5_ = undefined;
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      var _loc3_ = undefined;
      if(this.mQueue.length > 0)
      {
         this.mShowingItem = true;
         _loc5_ = this.mQueue.pop();
         _loc3_ = this.mItemContainer.getNextHighestDepth();
         _loc6_ = this.mItemContainer.createEmptyMovieClip("item" + _loc3_, _loc3_);
         _loc4_ = new MovieClipLoader();
         _loc2_ = new Object();
         _loc2_.onLoadInit = Delegate.create(this, this.itemLoaded);
         _loc2_.onLoadError = Delegate.create(this, this.itemLoadError);
         _loc4_.addListener(_loc2_);
         _loc4_.loadClip(_loc5_, _loc6_);
      }
   }
   function removeItem(clip)
   {
      clip.removeMovieClip();
      this.mShowingItem = false;
      this.showNextItem();
   }
   function queue(path)
   {
      this.mQueue.push(path);
   }
   function itemLoadError(target)
   {
      trace("ItemViewer :: Load Error : " + target);
   }
   function itemLoaded(target) /*: 12 2 */
   {
      trace("ItemViewer :: Item Loaded : " + target);
      target._alpha = 0;
      target._xscale = 40;
      target._yscale = 40;
      var _loc3_ = target.createTextField("itemText", target.getNextHighestDepth(), -150, -245, 300, 80);
      _loc3_.text = "Got Item!";
      _loc3_.selectable = false;
      _loc3_.wordWrap = true;
      _loc3_.multiline = true;
      _loc3_.antiAliasType = "advanced";
      var _loc4_ = new TextFormat();
      _loc4_.size = 42;
      _loc4_.color = 16777215;
      _loc4_.font = "CreativeBlock BB";
      _loc4_.align = "center";
      _loc3_.setTextFormat(_loc4_);
      var _loc5_ = new flash.filters.GlowFilter(955366, 100, 4, 4, 600, 1, false, false);
      _loc3_.filters = [_loc5_];
      caurina.transitions.Tweener.addTween(target, {_x: -this.ITEM_X_OFFSET, _alpha: 100, time: 0.5, transition: "easeInSine"});
      caurina.transitions.Tweener.addTween(target, {delay: 2.25, _x: 0, _alpha: 0, time: 0.5, transition: "easeOutSine", onComplete: Delegate.create(this, this.removeItem, target)});
   }
}

class fx.Bubbles
{
   var mGroup;
   var ASSET = "bubble";
   function Bubbles()
   {
      this.mGroup = new GroupManager();
   }
   function add(container)
   {
      var _loc2_ = new fx.BubbleEmitter(container,this.ASSET);
      var _loc3_ = this.mGroup.addElement(_loc2_);
      return _loc2_;
   }
   function update()
   {
      this.mGroup.groupApply(0,"update");
   }
   function destroy()
   {
      this.mGroup.groupApply(0,"destroy");
   }
   function set asset(asset)
   {
      this.ASSET = asset;
   }
}

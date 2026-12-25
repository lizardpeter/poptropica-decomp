class entity.Bomb extends entity.Item
{
   var type;
   function Bomb(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "bomb";
   }
   function init()
   {
      super.init();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      var _loc3_ = [100,100,125,150];
      return _loc2_;
   }
   function update()
   {
      super.update();
   }
}

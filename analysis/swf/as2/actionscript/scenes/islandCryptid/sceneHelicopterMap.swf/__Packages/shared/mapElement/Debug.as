class shared.mapElement.Debug extends shared.mapElement.MapElement
{
   var mHeight;
   var mWidth;
   var setDimensions;
   function Debug(scope, position, nodeWidth, nodeHeight)
   {
      super(scope,position,"debugNode");
      super.setPathCost(1);
      this.setDimensions(nodeWidth,nodeHeight);
   }
   function display(scope)
   {
      var _loc3_ = super.display(scope);
      var _loc4_ = super.getPosition();
      _loc3_._width = this.mWidth;
      _loc3_._height = this.mHeight;
      _loc3_.label.text = _loc4_.x / this.mWidth + ", " + _loc4_.y / this.mHeight;
      return _loc3_;
   }
}

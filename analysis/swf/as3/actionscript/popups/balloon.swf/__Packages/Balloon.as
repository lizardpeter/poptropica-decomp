class Balloon
{
   var _container;
   var _balloonColors = [16727614,16750848,16512004,6749952,889330,10778321];
   var _colorIndex = 0;
   function Balloon(container)
   {
      this._container = container;
      this.init();
   }
   function init()
   {
      caurina.transitions.properties.ColorShortcuts.init();
      this.setColor();
      this.nextColor();
   }
   function setColor(color)
   {
      var _loc2_;
      if(color == undefined)
      {
         _loc2_ = this._balloonColors[0];
         this._colorIndex = this._colorIndex + 1;
      }
      else
      {
         _loc2_ = color;
      }
      utils.ColorUtils.setClipColor(this._container.colorTarget,_loc2_);
   }
   function nextColor()
   {
      var _loc2_ = this._balloonColors[this._colorIndex];
      caurina.transitions.Tweener.addTween(this._container.colorTarget,{_color:_loc2_,time:2,transition:"linear",onComplete:mx.utils.Delegate.create(this,this.nextColor)});
      this._colorIndex = this._colorIndex + 1;
      if(this._colorIndex == this._balloonColors.length)
      {
         this._colorIndex = 0;
      }
   }
}

class entity.character.dialog.Question extends entity.character.dialog.Dialog
{
   var _clip;
   var _id;
   var _scale;
   var dispatchEvent;
   var text;
   var index = 0;
   function Question(container, text, x, y, flipped, scale)
   {
      super(container,text,x,y,flipped,scale);
      super.asset = "externalAssets/chat.swf";
   }
   function setup()
   {
      var _loc3_ = 10;
      this._clip._x = super.x;
      this._clip._y = super.y;
      this._clip._xscale = this._clip._yscale = this._scale;
      this._clip.label.text = this.text;
      this._clip.label.autoSize = "center";
      this._clip.back._x = this._clip.label._x + this._clip.label._width / 2;
      this._clip.back._y = this._clip.label._y + this._clip.label._height / 2;
      this._clip.back._width = this._clip.label._width + _loc3_ * 2;
      this._clip.back._height = this._clip.label._height + _loc3_ * 2;
      this._clip.onPress = Delegate.create(this,this.selectedEvent);
      this._clip.onRollOver = this._clip.onDragOver = Delegate.create(this,this.rolloverEvent);
      this._clip.onRollOut = this._clip.onDragOut = Delegate.create(this,this.rolloutEvent);
      this._clip._alpha = 0;
      this.show();
   }
   function show()
   {
      com.greensock.TweenLite.to(this._clip,0.25,{_xscale:this._scale,_yscale:this._scale,_alpha:100,onComplete:Delegate.create(this,super.ready)});
   }
   function selectedEvent()
   {
      this.dispatchEvent({type:"Selected",id:this._id,index:this.index});
   }
   function rolloverEvent()
   {
      this.dispatchEvent({type:"RollOver",id:this._id,index:this.index});
      this._clip.back.gotoAndStop("on");
   }
   function rolloutEvent()
   {
      this._clip.back.gotoAndStop("off");
   }
   function loaded()
   {
      this.dispatchEvent({type:"Loaded",id:this._id,index:this.index});
   }
}

function init()
{
   wand.startx = wand._x;
   wand.starty = wand._y;
   painting.startx = painting._x;
   wandwindow.onPress = wand.onPress = dragWand;
   wandwindow.onRelease = wandwindow.onReleaseOutside = wand.onRelease = wand.onReleaseOutside = stopDragWand;
   realPainting = Math.ceil(Math.random() * 4) + 1;
   setCurPainting(1);
   initThumbs();
   trace(realPainting);
}
function initThumbs()
{
   var _loc1_ = 1;
   while(_loc1_ <= 5)
   {
      scene["thumb" + _loc1_].id = _loc1_;
      scene["thumb" + _loc1_].stop();
      scene["thumb" + _loc1_]._alpha = 60;
      scene["thumb" + curPainting].examined = false;
      scene["thumb" + _loc1_].onRelease = thumbClick;
      scene["thumbText" + _loc1_].id.text = _loc1_;
      scene["thumbText" + _loc1_]._alpha = 60;
      _loc1_ = _loc1_ + 1;
   }
}
function thumbClick()
{
   var _loc3_ = true;
   var _loc2_ = 1;
   while(_loc2_ <= 5)
   {
      if(!scene["thumb" + _loc2_].examined)
      {
         _loc3_ = false;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(_loc3_)
   {
      if(this.id == realPainting)
      {
         this.gotoAndStop("right");
         par.showMessage("That\'s Right!","The X-Ray wand reveals that this painting is painted over the top of another one.","Next",testCompleted);
      }
      else
      {
         this.gotoAndStop("wrong");
         par.showMessage("Keep Looking","The X-Ray wand doesn\'t show anything special under this painting. This must not be the real one.","OK");
      }
   }
   else
   {
      par.showMessage("Keep Looking","You should look at all the paintings before you decide.","OK");
   }
}
function dragWand()
{
   scene["thumb" + curPainting].examined = true;
   scene["thumb" + curPainting]._alpha = 100;
   xOffset = _xmouse - wand._x;
   yOffset = _ymouse - wand._y;
   wand.onEnterFrame = function()
   {
      this._x += (_xmouse - xOffset - this._x) / 4;
      this._y += (_ymouse - yOffset - this._y) / 4;
      this._rotation = (_xmouse - xOffset - this._x) / 10;
   };
}
function stopDragWand()
{
   wand.stopDrag();
   wand._x = wand.startx;
   wand._y = wand.starty;
   wand._rotation = 0;
   delete wand.onEnterFrame;
}
function sceneEnterFrame()
{
   windowFollow();
}
function windowFollow()
{
   wandwindow._x = wand._x;
   wandwindow._y = wand._y;
   wandwindow._rotation = wand._rotation;
}
function setCurPainting(num)
{
   if(curPainting > num)
   {
      painting.direction = "left";
      painting.onEnterFrame = slidePainting;
   }
   else if(curPainting < num)
   {
      painting.direction = "right";
      painting.onEnterFrame = slidePainting;
   }
   curPainting = num;
   if(curPainting == 1)
   {
      left_btn.enabled = false;
      left_btn._alpha = 60;
   }
   else if(curPainting == 5)
   {
      right_btn.enabled = false;
      right_btn._alpha = 60;
   }
   else
   {
      left_btn.enabled = true;
      left_btn._alpha = 100;
      right_btn.enabled = true;
      right_btn._alpha = 100;
   }
   paintingText.text = "Painting " + curPainting;
   if(curPainting == realPainting)
   {
      revealed._visible = true;
   }
   else
   {
      revealed._visible = false;
   }
}
function slidePainting()
{
   if(this.direction == "left")
   {
      if(this._x >= this.startx)
      {
         this._x += (this.startx + this._width + 200 - this._x) / 4;
         if(this._x > this.startx + this._width)
         {
            this._x = this.startx - this._width - 10;
         }
      }
      else
      {
         this._x += (this.startx - this._x) / 4;
         if(this._x > this.startx - 3)
         {
            delete this.onEnterFrame;
            this._x = this.startx;
         }
      }
   }
   else if(this.direction == "right")
   {
      if(this._x <= this.startx)
      {
         this._x += (this.startx - this._width - 20 + this._x) / 4;
         if(this._x < this.startx - this._width)
         {
            this._x = this.startx + this._width + 10;
         }
      }
      else
      {
         this._x += (this.startx - this._x) / 4;
         if(this._x < this.startx + 3)
         {
            delete this.onEnterFrame;
            this._x = this.startx;
         }
      }
   }
}
function testCompleted()
{
   par.nextFrame();
}
var realPainting;
var curPainting;
var scene = this;
var par = this._parent;
init();
onEnterFrame = sceneEnterFrame;
left_btn.onRelease = function()
{
   setCurPainting(curPainting - 1);
};
right_btn.onRelease = function()
{
   setCurPainting(curPainting + 1);
};

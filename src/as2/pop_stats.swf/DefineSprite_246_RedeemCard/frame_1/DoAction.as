function doLoad()
{
   var _loc3_ = "items/item" + this.id + ".swf";
   cardClip.removeMovieClip();
   var _loc2_ = new MovieClipLoader();
   _loc2_.onLoadInit = cardReady;
   _loc2_.onLoadError = cardLoadError;
   _loc2_.loadClip(_loc3_, container);
}
function cardLoadError()
{
   trace("Stats :: Card load error on id : " + this.id);
}
function cardReady()
{
   var _loc1_ = undefined;
   for(var _loc2_ in container.card)
   {
      if(_loc2_.indexOf("btn") > -1 && (_loc2_.indexOf("Color") == -1 || _loc2_.indexOf("Colorize") > -1))
      {
         _loc1_ = container.card[_loc2_];
         _loc1_.enabled = false;
         delete _loc1_.onRelease;
         delete _loc1_.onPress;
      }
      else if(_loc2_.indexOf("Color") > -1)
      {
         _loc1_ = container.card[_loc2_];
         gColorButtonsPending = true;
         gColorButtonCommand = new Object();
         gColorButtonCommand.onRelease = _loc1_.onRelease;
         gColorButtonCommand.onPress = _loc1_.onPress;
         gColorButtonCommand.clip = _loc1_;
         gColorButtonCommands.push(gColorButtonCommand);
         _loc1_.enabled = false;
      }
   }
   nextFrame();
}
function mkBitmap()
{
   var _loc2_ = new flash.geom.Matrix();
   var _loc3_ = new flash.display.BitmapData(SCALER * 280, SCALER * 400, false, 16777215);
   this.createEmptyMovieClip("cardClip", 5);
   _loc2_.scale(SCALER, SCALER);
   _loc2_.translate(SCALER * 140, SCALER * 200);
   _loc3_.draw(container, _loc2_);
   cardClip.attachBitmap(_loc3_, 1);
   cardClip._x -= SCALER * 140;
   cardClip._y -= SCALER * 200;
}
function enableButtons()
{
   var _loc3_ = undefined;
   var _loc1_ = undefined;
   for(var _loc2_ = 0; _loc2_ < gColorButtonCommands.length; _loc2_++)
   {
      _loc3_ = gColorButtonCommands[_loc2_];
      _loc1_ = _loc3_.clip;
      trace("enable button : " + _loc1_);
      _loc1_.onRelease = _loc3_.onRelease;
      _loc1_.onPress = _loc3_.onPress;
      _loc1_.enabled = true;
   }
   gColorButtonCommands = new Array();
}
stop();
var SCALER = 0.75;
doLoad();
var gColorButtonsPending = false;
var gColorButtonCommands = new Array();
var gColorButtonCommand;

function updateShirt(clip)
{
   if(clip._x + clip.vX > gMaxWidth || clip._x + clip.vX < - gMaxWidth || clip._y + clip.vY > gMaxHeight || clip._y + clip.vY < - gMaxHeight)
   {
      pickVector(clip);
   }
   else
   {
      clip._x += clip.vX;
      clip._y += clip.vY;
      clip._rotation += clip.rot;
   }
}
function updateShirts()
{
   var _loc1_ = 0;
   while(_loc1_ < TOTAL_BLOBS)
   {
      updateShirt(gShirtParticles[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
}
function initShirt()
{
   caurina.transitions.properties.ColorShortcuts.init();
   gShirtParticles = new Array();
   var _loc1_;
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ < TOTAL_BLOBS)
   {
      _loc3_ = shirtMask.getNextHighestDepth();
      _loc1_ = shirtMask.attachMovie("blob" + (_loc2_ + 1),"blob" + _loc3_,_loc3_);
      _loc1_.vX = 0;
      _loc1_.vY = 0;
      _loc1_.rot = 0;
      pickVector(_loc1_);
      gShirtParticles.push(_loc1_);
      _loc2_ = _loc2_ + 1;
   }
   shirtMask.onEnterFrame = updateShirts;
   nextShirtColor();
}
function pickVector(clip)
{
   var _loc3_ = Math.random() * 0.5 + 0.01;
   var _loc2_ = Math.random() * 0.5 + 0.01;
   if(clip.vX > 0)
   {
      clip.vX = - _loc3_;
   }
   else
   {
      clip.vX = _loc3_;
   }
   if(clip.vY > 0)
   {
      clip.vY = - _loc2_;
   }
   else
   {
      clip.vY = _loc2_;
   }
   clip.rot = Math.random() * 10 - 5;
   clip._alpha = Math.random() * 50 + 50;
   clip._xscale = clip._yscale = Math.random() * 50 + 100;
}
function nextShirtColor()
{
   var _loc2_ = gShirtColors[gColorIndex];
   caurina.transitions.Tweener.addTween(dynamicShirt,{_color:_loc2_,time:3,transition:"linear",onComplete:Delegate.create(this,nextShirtColor)});
   gColorIndex++;
   if(gColorIndex == gShirtColors.length)
   {
      gColorIndex = 0;
   }
}
questOnly = true;
var gShirtParticles = new Array();
var gClip;
var gMaxWidth = shirtMask._width;
var gMaxHeight = shirtMask._height;
var TOTAL_BLOBS = 5;
var gShirtColors = [153,10027008];
var gColorIndex = 0;
initShirt();

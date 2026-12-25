function initPartsArray()
{
   var _loc1_ = 0;
   while(_loc1_ <= PARTKINDS)
   {
      partsArray[_loc1_].isSelected = false;
      partsArray[_loc1_].startFrame = style_vals[3 * _loc1_];
      partsArray[_loc1_].colorNum = style_vals[3 * _loc1_ + 1];
      partsArray[_loc1_].ypos = style_vals[3 * _loc1_ + 2];
      _loc1_ = _loc1_ + 1;
   }
}
function initShip()
{
   initPartsArray();
   var _loc1_;
   var _loc2_;
   if(style_vals != undefined)
   {
      _loc1_ = 0;
      while(_loc1_ < partsArray.length)
      {
         partsArray[_loc1_].mc.gotoAndStop(partsArray[_loc1_].startFrame);
         _loc2_ = new Color(partsArray[_loc1_].mc.mc.color);
         _loc2_.setRGB(colorArray[partsArray[_loc1_].colorNum]);
         partsArray[_loc1_].mc._y = partsArray[_loc1_].ypos;
         _loc1_ = _loc1_ + 1;
      }
   }
   else
   {
      style_vals = new Array();
      _loc1_ = 0;
      while(_loc1_ < partsArray.length)
      {
         partsArray[_loc1_].mc.gotoAndStop(1);
         partsArray[_loc1_].colorNum = 0;
         _loc2_ = new Color(partsArray[_loc1_].mc.mc.color);
         _loc2_.setRGB(colorArray[1]);
         _loc1_ = _loc1_ + 1;
      }
   }
   calculateStats();
}
function colorPart(colorNum)
{
   var _loc1_ = 0;
   var _loc2_;
   while(_loc1_ < partsArray.length)
   {
      if(partsArray[_loc1_].isSelected)
      {
         partsArray[_loc1_].colorNum = colorNum;
         _loc2_ = new Color(partsArray[_loc1_].mc.mc.color);
         _loc2_.setRGB(colorArray[colorNum]);
         recordChanges(partsArray[_loc1_]);
      }
      _loc1_ = _loc1_ + 1;
   }
}
function recordChanges(part)
{
   _root.trc("recordChanges");
   style_vals[3 * part.partNum] = part.mc._currentframe;
   style_vals[3 * part.partNum + 1] = part.colorNum;
   style_vals[3 * part.partNum + 2] = Math.floor(part.mc._y);
   _root.camera.scene.char.avatar.FunBrain_so.data.userData.rocket = style_vals;
}
function calculateStats()
{
   speed = 0;
   shield = 0;
   var _loc1_ = 0;
   while(_loc1_ < partsArray.length)
   {
      switch(partsArray[_loc1_].mc._currentframe)
      {
         case 1:
            speed += 0.9;
            shield += 0.1;
            break;
         case 2:
            speed += 0.75;
            shield += 0.25;
            break;
         case 3:
            speed += 0.4;
            shield += 0.6;
            break;
         case 4:
            speed += 0.6;
            shield += 0.4;
            break;
         case 5:
            speed += 0.25;
            shield += 0.75;
            break;
         case 6:
            speed += 0.1;
            shield += 0.9;
            break;
         default:
            trace("too many frames in movie clip");
      }
      _loc1_ = _loc1_ + 1;
   }
   speed = MAXSPEED * (speed / partsArray.length);
   shield = MAXSHIELD * (shield / partsArray.length);
}
function setGlow(glowing)
{
   var _loc1_ = 0;
   while(_loc1_ < partsArray.length)
   {
      if(partsArray[_loc1_].mc != glowing)
      {
         glow.strength = 0;
         partsArray[_loc1_].isSelected = false;
         partsArray[_loc1_].mc.filters = [glow];
      }
      else
      {
         glow.strength = 3;
         partsArray[_loc1_].isSelected = true;
         partsArray[_loc1_].mc.filters = [glow];
      }
      _loc1_ = _loc1_ + 1;
   }
}
stop();
var cookie = _root.camera.scene.char.avatar.FunBrain_so.data;
var ship = this;
var MAXSPEED = 11;
var MAXSHIELD = 9;
var speed;
var shield;
if(cookie.userData)
{
   if(cookie.userData.rocket)
   {
      var style_vals = cookie.userData.rocket;
   }
}
else
{
   cookie.userData = new Object();
}
if(!colorArray)
{
   var colorArray = new Array();
   colorArray[1] = 11874600;
   colorArray[2] = 16761579;
   colorArray[3] = 16724499;
   colorArray[4] = 7767472;
   colorArray[5] = 1724559;
   colorArray[6] = 6339547;
   colorArray[7] = 4639867;
   colorArray[8] = 4226339;
   colorArray[9] = 15441967;
   colorArray[10] = 16777003;
   colorArray[11] = 9200185;
   colorArray[12] = 13940330;
   colorArray[13] = 13754603;
   colorArray[14] = 7835025;
   colorArray[15] = 3027346;
   colorArray[16] = 3224632;
}
if(!partsArray)
{
   var partsArray = new Array();
   var PARTKINDS = 5;
   var GUN = 0;
   var WINGS = 1;
   var BODY = 2;
   var WINDOW = 3;
   var ENGINE = 4;
   var DOOR = 5;
   var i = 0;
   while(i <= PARTKINDS)
   {
      partsArray[i] = new Object();
      partsArray[i].partNum = i;
      i++;
   }
   partsArray[GUN].name = "Gun";
   partsArray[GUN].mc = ship.gun;
   partsArray[WINGS].name = "Wings";
   partsArray[WINGS].mc = ship.wings;
   partsArray[WINGS].guide = ship.wing_guide;
   partsArray[BODY].name = "Body";
   partsArray[BODY].mc = ship.body;
   partsArray[WINDOW].name = "Window";
   partsArray[WINDOW].mc = ship.window;
   partsArray[WINDOW].guide = ship.window_guide;
   partsArray[ENGINE].name = "Engine";
   partsArray[ENGINE].mc = ship.engine;
   partsArray[DOOR].name = "Door";
   partsArray[DOOR].mc = ship.door;
   partsArray[GUN].canColor = true;
   partsArray[WINGS].canColor = true;
   partsArray[BODY].canColor = true;
   partsArray[WINDOW].canColor = true;
   partsArray[DOOR].canColor = true;
   partsArray[ENGINE].canColor = false;
   var i = 0;
   while(i <= 5)
   {
      partsArray[i].mc.parRef = partsArray[i];
      i++;
   }
}
if(!glow)
{
   var glow = new flash.filters.GlowFilter(16763904,0.5,10,10,2,3);
}
initShip();

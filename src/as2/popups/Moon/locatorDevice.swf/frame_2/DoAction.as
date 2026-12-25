function setLocation(x, y) /*: 4 3 2 */
{
   trace("rover set location : " + arguments);
   map.location._x = x;
   map.location._y = y;
}
function doGeigerSignals()
{
   var _loc1_ = map._width / scene.background._width;
   var _loc2_ = map._height / scene.background._height;
   for(i = 1; i <= 4; i++)
   {
      obelisk = scene.collision.locations["obelisk" + i];
      addGeigerSignal(obelisk._x * _loc1_, obelisk._y * _loc2_);
   }
}
function addGeigerSignal(x, y) /*: 3 2 1 */
{
   signal = map.attachMovie("Signal", "signal" + map.getNextHighestDepth(), map.getNextHighestDepth());
   signal._x = x;
   signal._y = y;
   signal._alpha = 150;
   signal._xscale = signal._yscale = 0;
   signal.onEnterFrame = moveGeigerSignal;
}
function moveGeigerSignal()
{
   this._xscale = this._yscale += 10;
   this._alpha += -2;
   if(this._alpha <= 0)
   {
      this._xscale = this._yscale = 0;
      this._alpha = 150;
   }
}
var mapReady = true;
var scene = _root.camera.scene;
if(_root.avatar.checkItem(476))
{
   if(_root.avatar.checkEvent("moon_salernoEscaped"))
   {
      map.salerno._x = 75;
      map.salerno._y = 45;
   }
}
else
{
   map.salerno._visible = false;
}
switch(_root.desc)
{
   case "LandingSite":
      setLocation(246, 196);
      break;
   case "Barracks":
      setLocation(220, 186);
      break;
   case "VehicleBay":
      setLocation(227, 212);
      break;
   case "BioDome":
      setLocation(55, 250);
      break;
   case "BioDome2":
      setLocation(55, 250);
      break;
   case "ResearchLab":
      setLocation(263, 80);
      break;
   case "Infirmary":
      setLocation(284, 74);
      break;
   case "RockLab":
      setLocation(73, 50);
      break;
   case "RLvehicleBay":
      setLocation(67, 31);
      break;
   case "Rover":
      break;
   default:
      map.location._visible = false;
}
if(_root.desc == "Rover" && _root.avatar.checkEvent("moon_gotGeiger"))
{
   doGeigerSignals();
}

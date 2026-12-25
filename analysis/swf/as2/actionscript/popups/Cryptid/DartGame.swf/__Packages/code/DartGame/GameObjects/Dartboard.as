class code.DartGame.GameObjects.Dartboard
{
   var _dartboardClip;
   var _dartboardContainer;
   var _initialLocation;
   var _optimalDistance;
   var _valueLookup;
   static var LOCATION_OFF_BOARD = -1;
   static var BULLSEYE_VALUE = 50;
   var _sections = new Array();
   static var _LIBRARY_ID_DARTBOARD = "Dartboard";
   function Dartboard(parentContainer, dartboardID, dartboardLocation)
   {
      this._dartboardContainer = parentContainer.createEmptyMovieClip("dartboardContainer_INSTANCE_" + dartboardID,parentContainer.getNextHighestDepth());
      this._initialLocation = new flash.geom.Point(dartboardLocation.x,dartboardLocation.y);
      this._dartboardContainer._x = this._initialLocation.x;
      this._dartboardContainer._y = this._initialLocation.y;
      this._dartboardClip = this._dartboardContainer.attachMovie(_LIBRARY_ID_DARTBOARD,"dartboardClip_INSTANCE_" + dartboardID,this._dartboardContainer.getNextHighestDepth());
      this._optimalDistance = this._dartboardContainer._height / 4.415;
      this._valueLookup = new Array(20,1,18,4,13,6,10,15,2,17,3,19,7,16,8,11,14,9,12,5);
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.bullseyeMC,BULLSEYE_VALUE));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice01,this._valueLookup[0]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice02,this._valueLookup[1]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice03,this._valueLookup[2]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice04,this._valueLookup[3]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice05,this._valueLookup[4]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice06,this._valueLookup[5]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice07,this._valueLookup[6]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice08,this._valueLookup[7]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice09,this._valueLookup[8]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice10,this._valueLookup[9]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice11,this._valueLookup[10]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice12,this._valueLookup[11]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice13,this._valueLookup[12]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice14,this._valueLookup[13]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice15,this._valueLookup[14]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice16,this._valueLookup[15]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice17,this._valueLookup[16]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice18,this._valueLookup[17]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice19,this._valueLookup[18]));
      this._sections.push(new code.DartGame.GameObjects.DartboardSection(this._dartboardClip.dartboardSlice20,this._valueLookup[19]));
   }
   function get optimalDistance()
   {
      return this._optimalDistance;
   }
   function getLocation()
   {
      return new flash.geom.Point(this._dartboardContainer._x,this._dartboardContainer._y);
   }
   function getValueAt(testPoint)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._sections.length)
      {
         if(this._sections[_loc2_].sectionContains(testPoint))
         {
            return this._sections[_loc2_].value;
         }
         _loc2_ = _loc2_ + 1;
      }
      return LOCATION_OFF_BOARD;
   }
   function getPointAtValue(targetValue)
   {
      var _loc5_;
      var _loc6_;
      if(targetValue == BULLSEYE_VALUE)
      {
         _loc5_ = code.DartGame.Utils.RandomGenerator.randomInteger(0,359) * 3.141592653589793 / 180;
         _loc6_ = code.DartGame.Utils.RandomGenerator.randomInteger(0,Math.floor(this._dartboardClip.bullseyeMC._height / 2));
         return new flash.geom.Point(_loc6_ * Math.cos(_loc5_),_loc6_ * Math.sin(_loc5_));
      }
      var _loc4_;
      var _loc2_;
      var _loc7_;
      var _loc9_;
      var _loc10_;
      var _loc8_;
      if(targetValue >= 1 && targetValue <= 20)
      {
         _loc2_ = 0;
         while(_loc2_ < this._valueLookup.length)
         {
            if(this._valueLookup[_loc2_] == targetValue)
            {
               _loc4_ = _loc2_;
               _loc2_ = this._valueLookup.length;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc7_ = _loc4_ * 18 + 2;
         _loc9_ = _loc7_ + 18 - 2;
         _loc10_ = this._dartboardClip.bullseyeMC._height / 2;
         _loc8_ = this._dartboardClip.dartboardSlice01._height;
         _loc5_ = (code.DartGame.Utils.RandomGenerator.randomInteger(_loc7_,_loc9_) - 99) * 3.141592653589793 / 180;
         _loc6_ = code.DartGame.Utils.RandomGenerator.randomInteger(_loc10_,_loc8_);
         return new flash.geom.Point(_loc6_ * Math.cos(_loc5_),_loc6_ * Math.sin(_loc5_));
      }
      return new flash.geom.Point(code.DartGame.Utils.RandomGenerator.randomInteger((- this._dartboardContainer._width) / 2,this._dartboardContainer._width / 2),code.DartGame.Utils.RandomGenerator.randomInteger((- this._dartboardContainer._height) / 2,this._dartboardContainer._height / 2));
   }
   function getWidth()
   {
      return this._dartboardContainer._width;
   }
   function getHeight()
   {
      return this._dartboardContainer._height;
   }
   function getBullseyeLocation()
   {
      return this._sections[0].getLocation();
   }
}

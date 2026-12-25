class PipeType
{
   var _asset;
   var _fillrate;
   var _openings;
   var _type;
   static var PIPE_TYPE_BLOCKER = 0;
   static var PIPE_TYPE_CURVE_TOP_LEFT = 1;
   static var PIPE_TYPE_CURVE_TOP_RIGHT = 2;
   static var PIPE_TYPE_CURVE_BOTTOM_LEFT = 3;
   static var PIPE_TYPE_CURVE_BOTTOM_RIGHT = 4;
   static var PIPE_TYPE_STRAIGHT_VERTICAL = 5;
   static var PIPE_TYPE_STRAIGHT_HORIZONTAL = 6;
   static var PIPE_TYPE_STRAIGHT_HORIZONTAL_FAST = 7;
   static var PIPE_TYPE_STRAIGHT_HORIZONTAL_SLOW = 8;
   static var PIPE_TYPE_STRAIGHT_VERTICAL_FAST = 9;
   static var PIPE_TYPE_STRAIGHT_VERTICAL_SLOW = 10;
   static var PIPE_TYPE_START = 11;
   static var PIPE_TYPE_END = 12;
   static var NORTH = 0;
   static var SOUTH = 1;
   static var EAST = 2;
   static var WEST = 3;
   static var mPipeAssets = ["blocker","curveTopLeft","curveTopRight","curveBottomLeft","curveBottomRight","straightVertical","straightHorizontal","straightHorizontalFast","straightHorizontalSlow","straightVerticalFast","straightVerticalSlow","startPipe","endPipe"];
   static var mPipeOpenings = [[],[SOUTH,EAST],[WEST,SOUTH],[NORTH,EAST],[WEST,NORTH],[SOUTH,NORTH],[WEST,EAST],[WEST,EAST],[WEST,EAST],[SOUTH,NORTH],[SOUTH,NORTH],[EAST],[WEST]];
   static var mPipeFillRates = [0,1,1,1,1,1,1,0.5,2,0.5,2,1,1];
   static var BASE_FILL_RATE = 6;
   static var STEAM_ASSET = "steam";
   static var PIPE_TILE = "pipeTile";
   static var mMinPipeType = 1;
   static var mMaxPipeType = 6;
   function PipeType(type)
   {
      this._type = type;
      this._asset = mPipeAssets[this._type];
      this._openings = mPipeOpenings[this._type];
      this._fillrate = BASE_FILL_RATE * mPipeFillRates[this._type];
   }
   static function getRandomType(allowBlocker)
   {
      var _loc2_ = mMaxPipeType;
      var _loc1_ = mMinPipeType;
      if(allowBlocker)
      {
         _loc1_ = 0;
      }
      return utils.Utils.getRandomNumber(mMinPipeType,mMaxPipeType + 1,Math.floor);
   }
   static function setBaseFillRate(rate)
   {
      BASE_FILL_RATE = rate;
   }
   static function getTotalPipeTypes()
   {
      return mMaxPipeType - mMinPipeType + 1;
   }
   static function getMinPipeType()
   {
      return mMinPipeType;
   }
   static function getMaxPipeType()
   {
      return mMaxPipeType;
   }
}

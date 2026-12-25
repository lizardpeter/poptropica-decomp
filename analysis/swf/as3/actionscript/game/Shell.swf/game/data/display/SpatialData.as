package game.data.display
{
   import engine.components.Spatial;
   import game.util.DataUtils;
   
   public class SpatialData
   {
      
      public static const SPATIAL_PROPERTIES:Array = ["x","y","rotation","scaleX","scaleY","scale"];
      
      public var x:Number = 0;
      
      public var y:Number = 0;
      
      public var rotation:Number = 0;
      
      public var scale:Number = 1;
      
      public var scaleX:Number = 1;
      
      public var scaleY:Number = 1;
      
      public function SpatialData(param1:* = null)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         if(param1 is Spatial)
         {
            formDataFromSpatial(param1);
         }
         else if(param1 is XML)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         for each(var _loc2_:String in SPATIAL_PROPERTIES)
         {
            this[_loc2_] = DataUtils.getNumber(param1.child(_loc2_)[0]);
         }
      }
      
      public function toXML() : XML
      {
         var _loc2_:String = null;
         var _loc1_:XML = <spatial/>;
         for each(_loc2_ in SpatialData.SPATIAL_PROPERTIES)
         {
            _loc1_.appendChild(new XML("<" + _loc2_ + ">" + this[_loc2_] + "</" + _loc2_ + ">"));
         }
         return _loc1_;
      }
      
      public function formDataFromSpatial(param1:Spatial) : void
      {
         for each(var _loc2_:String in SPATIAL_PROPERTIES)
         {
            this[_loc2_] = param1[_loc2_];
         }
      }
      
      public function positionSpatial(param1:Spatial) : void
      {
         for each(var _loc2_:String in SPATIAL_PROPERTIES)
         {
            param1[_loc2_] = this[_loc2_];
         }
      }
      
      public function duplicate() : SpatialData
      {
         var _loc1_:SpatialData = new SpatialData();
         for each(var _loc2_:String in SPATIAL_PROPERTIES)
         {
            _loc1_[_loc2_] = this[_loc2_];
         }
         return _loc1_;
      }
   }
}


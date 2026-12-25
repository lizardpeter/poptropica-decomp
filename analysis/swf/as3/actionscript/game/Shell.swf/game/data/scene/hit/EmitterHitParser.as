package game.data.scene.hit
{
   import game.data.ParamList;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class EmitterHitParser
   {
      
      private const CLASS_FOLDER_PREFIX:String = "game.particles.emitter.characterCollisions.";
      
      public function EmitterHitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : EmitterHitData
      {
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc3_:XML = null;
         var _loc5_:* = null;
         var _loc7_:ParamList = null;
         var _loc8_:uint = 0;
         var _loc6_:String = null;
         var _loc4_:EmitterHitData = new EmitterHitData();
         var _loc2_:XMLList = param1.children() as XMLList;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length())
         {
            _loc3_ = _loc2_[_loc8_];
            _loc7_ = null;
            _loc9_ = DataUtils.getString(_loc3_.attribute("class"));
            _loc10_ = DataUtils.getString(_loc3_.attribute("type"));
            if(_loc3_.children().length() > 0)
            {
               _loc7_ = new ParamList(XML(_loc3_.params));
            }
            _loc6_ = _loc9_;
            if(_loc9_.indexOf(".") == -1)
            {
               _loc6_ = "game.particles.emitter.characterCollisions." + _loc9_;
            }
            switch(_loc10_)
            {
               case "step":
                  _loc4_.stepClass = ClassUtils.getClassByName(_loc6_);
                  _loc4_.stepParams = _loc7_;
                  break;
               case "impact":
                  _loc4_.impactClass = ClassUtils.getClassByName(_loc6_);
                  _loc4_.impactParams = _loc7_;
            }
            _loc8_++;
         }
         return _loc4_;
      }
   }
}


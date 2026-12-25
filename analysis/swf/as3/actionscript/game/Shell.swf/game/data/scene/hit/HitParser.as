package game.data.scene.hit
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class HitParser
   {
      
      private var _bounceWireParser:BounceWireParser;
      
      private var _movingHitParser:MovingHitParser;
      
      private var _hazardHitParser:HazardHitParser;
      
      private var _moverHitParser:MoverHitParser;
      
      private var _waterHitParser:WaterHitParser;
      
      private var _looperHitParser:LooperHitParser;
      
      private var _emitterHitParser:EmitterHitParser;
      
      public function HitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc10_:* = null;
         var _loc7_:XMLList = null;
         var _loc3_:XML = null;
         var _loc9_:HitData = null;
         var _loc4_:HitDataComponent = null;
         var _loc6_:int = 0;
         var _loc8_:uint = 0;
         var _loc11_:uint = 0;
         var _loc5_:Dictionary = new Dictionary(true);
         var _loc2_:XMLList = param1.children() as XMLList;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length())
         {
            _loc3_ = _loc2_[_loc8_];
            _loc9_ = new HitData();
            _loc9_.id = DataUtils.getString(_loc3_.attribute("id"));
            _loc9_.color = DataUtils.getUint(_loc3_.attribute("color"));
            _loc9_.platform = DataUtils.getBoolean(_loc3_.attribute("platform"));
            _loc9_.components = new Dictionary();
            _loc9_.wrapX = DataUtils.getUint(_loc3_.attribute("wrapX"));
            _loc7_ = _loc3_.children() as XMLList;
            _loc11_ = 0;
            while(_loc11_ < _loc7_.length())
            {
               _loc4_ = parseHit(_loc7_[_loc11_] as XML,_loc9_.id);
               _loc9_.components[_loc4_.type] = _loc4_;
               _loc11_++;
            }
            _loc5_[_loc9_.id] = _loc9_;
            _loc8_++;
         }
         return _loc5_;
      }
      
      public function parseHit(param1:XML, param2:String) : HitDataComponent
      {
         var _loc3_:HitDataComponent = null;
         var _loc4_:String;
         switch(_loc4_ = DataUtils.getString(param1.attribute("type")))
         {
            case "water":
               if(_waterHitParser == null)
               {
                  _waterHitParser = new WaterHitParser();
               }
               _loc3_ = _waterHitParser.parse(param1);
               break;
            case "platformRebound":
            case "platform":
            case "platformTop":
            case "mover":
            case "bounce":
               if(_moverHitParser == null)
               {
                  _moverHitParser = new MoverHitParser();
               }
               _loc3_ = _moverHitParser.parse(param1);
               break;
            case "movingPlatform":
            case "movingHit":
               if(_movingHitParser == null)
               {
                  _movingHitParser = new MovingHitParser();
               }
               _loc3_ = _movingHitParser.parse(param1);
               break;
            case "hazard":
               if(_hazardHitParser == null)
               {
                  _hazardHitParser = new HazardHitParser();
               }
               _loc3_ = _hazardHitParser.parse(param1);
               break;
            case "radial":
               _loc3_ = new RadialHitData();
               if(param1.hasOwnProperty("rebound"))
               {
                  RadialHitData(_loc3_).rebound = DataUtils.getNumber(param1.rebound);
               }
               break;
            case "wireBounce":
               if(_bounceWireParser == null)
               {
                  _bounceWireParser = new BounceWireParser();
               }
               _loc3_ = _bounceWireParser.parse(param1);
               break;
            case "looper":
               if(_looperHitParser == null)
               {
                  _looperHitParser = new LooperHitParser();
               }
               _loc3_ = _looperHitParser.parse(param1);
               break;
            case "emitter":
               if(_emitterHitParser == null)
               {
                  _emitterHitParser = new EmitterHitParser();
               }
               _loc3_ = _emitterHitParser.parse(param1);
               break;
            default:
               _loc3_ = new HitDataComponent();
         }
         _loc3_.xml = param1;
         _loc3_.visibles = DataUtils.useArray(param1.visibles,null);
         _loc3_.visible = DataUtils.getString(param1.visible);
         _loc3_.followProperties = DataUtils.useArray(param1.visible.attribute("followProperties"),null);
         _loc3_.type = _loc4_;
         return _loc3_;
      }
   }
}


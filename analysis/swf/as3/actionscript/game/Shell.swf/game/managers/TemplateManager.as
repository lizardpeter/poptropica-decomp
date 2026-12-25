package game.managers
{
   import ash.core.Entity;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.data.scene.TemplateGroupParser;
   import game.util.EntityUtils;
   
   public class TemplateManager
   {
      
      private var _templateGroups:Dictionary;
      
      private var _group:DisplayGroup;
      
      public function TemplateManager()
      {
         super();
      }
      
      public function init(param1:DisplayGroup, param2:XML) : void
      {
         _group = param1;
         var _loc3_:TemplateGroupParser = new TemplateGroupParser();
         _templateGroups = _loc3_.parse(param2,_group.groupPrefix);
      }
      
      public function makeFromTemplates(param1:String, param2:DisplayObjectContainer = null, param3:Function = null, param4:Function = null) : Entity
      {
         var _loc5_:Entity = new Entity();
         _group.addEntity(_loc5_);
         applyTemplates(_loc5_,param1,param2,param3,param4);
         return _loc5_;
      }
      
      public function applyTemplates(param1:Entity, param2:String, param3:DisplayObjectContainer = null, param4:Function = null, param5:Function = null) : void
      {
         var _loc12_:String = null;
         var _loc9_:XML = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc8_:Vector.<String> = _templateGroups[param2];
         var _loc6_:Array = [];
         var _loc7_:Array = [];
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc12_ = _loc8_[_loc11_];
            _loc9_ = _group.getData(_loc12_,false,true);
            if(_loc9_ == null)
            {
               _loc6_.push(_loc12_);
            }
            else
            {
               _loc7_.push(_loc9_);
               if(_loc9_.hasOwnProperty("assetUrl"))
               {
                  _loc10_ = _loc9_.assetUrl;
               }
            }
            _loc11_++;
         }
         if(_loc6_.length > 0)
         {
            _group.loadFiles(_loc6_,true,true,templatesLoaded,param1,param2,param3,param4,param5);
         }
         else
         {
            TemplateUtils.addFromTemplate(_loc7_,param1,_group,param5);
            if(param3 != null && _loc10_ != null)
            {
               EntityUtils.loadAndSetToDisplay(param3,_loc10_,param1,_group,param4,false);
            }
            else
            {
               param4(null,param1);
            }
         }
      }
      
      private function templatesLoaded(param1:Entity, param2:String, param3:DisplayObjectContainer = null, param4:Function = null, param5:Function = null) : void
      {
         applyTemplates(param1,param2,param3,param4,param5);
      }
   }
}


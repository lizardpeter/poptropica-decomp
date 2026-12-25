package game.systems.entity
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.character.ColorSet;
   import game.data.character.part.ColorAspectData;
   import game.data.character.part.ColorableData;
   import game.data.character.part.InstanceData;
   import game.nodes.entity.ColorDisplayNode;
   import game.util.ColorUtil;
   import game.util.DataUtils;
   
   public class ColorDisplaySystem extends ListIteratingSystem
   {
      
      public function ColorDisplaySystem()
      {
         super(ColorDisplayNode,updateNode);
         super._defaultPriority = 92;
         super.nodeRemovedFunction = CDSNodeRemovedFunction;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ColorDisplayNode);
         super.removeFromEngine(param1);
      }
      
      private function CDSNodeRemovedFunction(param1:ColorDisplayNode) : void
      {
         param1.colorSet.updateComplete.removeAll();
         param1.colorSet.updateComplete = null;
      }
      
      private function updateNode(param1:ColorDisplayNode, param2:Number) : void
      {
         var _loc3_:ColorSet = param1.colorSet;
         if(_loc3_.invalidate)
         {
            if(param1.colorSet.colorAspects.length > 0)
            {
               if(updateColorAspects(param1))
               {
                  if(param1.display)
                  {
                     if(param1.display.displayObject)
                     {
                        updateColorableClips(param1,param1.display.displayObject);
                     }
                  }
                  _loc3_.invalidate = false;
                  _loc3_.updateComplete.dispatch(param1.entity);
               }
            }
            else
            {
               _loc3_.invalidate = false;
               _loc3_.updateComplete.dispatch(param1.entity);
            }
         }
      }
      
      private function updateColorAspects(param1:ColorDisplayNode) : Boolean
      {
         var _loc6_:ColorAspectData = null;
         var _loc3_:ColorAspectData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Boolean = true;
         _loc4_ = 0;
         for(; _loc4_ < param1.colorSet.colorAspects.length; _loc4_++)
         {
            _loc6_ = param1.colorSet.colorAspects[_loc4_];
            if(_loc6_.invalidate)
            {
               if(_loc6_.parentColor)
               {
                  if(_loc6_.parentColor.invalidate)
                  {
                     _loc2_ = false;
                     continue;
                  }
                  _loc6_.value = _loc6_.parentColor.value;
               }
               if(_loc6_.childrenColors)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc6_.childrenColors.length)
                  {
                     _loc3_ = _loc6_.childrenColors[_loc5_];
                     _loc3_.invalidate = true;
                     _loc5_++;
                  }
               }
               _loc6_.invalidate = false;
            }
         }
         return _loc2_;
      }
      
      private function updateColorableClips(param1:ColorDisplayNode, param2:DisplayObjectContainer) : void
      {
         var _loc3_:ColorableData = null;
         var _loc6_:DisplayObject = null;
         var _loc7_:ColorAspectData = null;
         var _loc8_:InstanceData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.colorSet.colorableClips.length)
         {
            _loc3_ = param1.colorSet.colorableClips[_loc4_];
            if(DataUtils.validString(_loc3_.colorId))
            {
               _loc7_ = param1.colorSet.getColorAspect(_loc3_.colorId);
            }
            else
            {
               _loc7_ = param1.colorSet.getColorAspectLast();
            }
            if(_loc7_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.instances.length)
               {
                  _loc8_ = _loc3_.instances[_loc5_];
                  _loc6_ = _loc8_.getInstanceFrom(param2);
                  if(_loc6_)
                  {
                     ColorUtil.colorize(_loc6_,_loc7_.getAdjustedColor(_loc3_.darken));
                  }
                  _loc5_++;
               }
            }
            _loc4_++;
         }
      }
   }
}


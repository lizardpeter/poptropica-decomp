package game.creators.entity
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.MovieClip;
   import game.components.entity.character.Rig;
   import game.components.entity.character.part.MetaPart;
   import game.components.entity.character.part.Part;
   import game.components.entity.character.part.PartLayer;
   import game.data.animation.entity.PartRigData;
   import game.util.EntityUtils;
   
   public class PartCreator
   {
      
      public function PartCreator()
      {
         super();
      }
      
      public function createParts(param1:Group, param2:Entity, param3:Rig) : void
      {
         var _loc9_:Entity = null;
         var _loc7_:Part = null;
         var _loc5_:PartLayer = null;
         var _loc4_:* = null;
         var _loc6_:PartRigData = null;
         var _loc8_:uint = 0;
         _loc8_ = 0;
         while(_loc8_ < param3.data.partNames.length)
         {
            _loc9_ = new Entity();
            _loc6_ = param3.data.getPartData(param3.data.partNames[_loc8_]);
            _loc7_ = new Part();
            _loc7_.id = _loc6_.id;
            _loc7_.type = _loc6_.partType;
            _loc9_.add(_loc7_);
            _loc5_ = new PartLayer();
            _loc5_.layer = _loc6_.layer;
            _loc5_.invalidate = false;
            _loc9_.add(_loc5_);
            EntityUtils.addParentChild(_loc9_,param2);
            _loc9_.add(param3);
            _loc9_.add(new Id(_loc6_.id));
            _loc9_.add(new MetaPart(_loc7_.id,_loc7_.type));
            _loc9_.add(param3.getJoint(_loc6_.jointId).get(Spatial));
            _loc9_.add(new Display(new MovieClip(),param2.get(Display).displayObject));
            param3.addPart(_loc9_);
            param1.addEntity(_loc9_);
            _loc8_++;
         }
      }
   }
}


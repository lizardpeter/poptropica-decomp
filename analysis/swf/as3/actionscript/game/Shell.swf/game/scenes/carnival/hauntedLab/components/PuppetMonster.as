package game.scenes.carnival.hauntedLab.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   
   public class PuppetMonster extends Component
   {
      
      public var target:Point;
      
      public var cageEntities:Vector.<Entity>;
      
      public function PuppetMonster(target:Point, cageEntities:Vector.<Entity>)
      {
         super();
         this.target = target;
         this.cageEntities = cageEntities;
      }
   }
}


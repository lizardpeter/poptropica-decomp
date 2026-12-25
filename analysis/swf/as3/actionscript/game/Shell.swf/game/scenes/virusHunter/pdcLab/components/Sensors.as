package game.scenes.virusHunter.pdcLab.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class Sensors extends Component
   {
      
      public var sensors:Vector.<Entity>;
      
      public var trackedEntities:Vector.<Entity>;
      
      public function Sensors($sensors:Vector.<Entity>, $trackedEntities:Vector.<Entity>)
      {
         super();
         sensors = $sensors;
         trackedEntities = $trackedEntities;
      }
   }
}


package game.scenes.mocktropica.robotBossBattle.nodes
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.scenes.mocktropica.robotBossBattle.components.HitBox3D;
   import game.scenes.mocktropica.robotBossBattle.components.Life;
   import game.scenes.mocktropica.robotBossBattle.components.Motion3D;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthNumber;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.scenes.virusHunter.shared.components.Enemy;
   
   public class RobotEnemyNode extends Node
   {
      
      public var enemy:Enemy;
      
      public var life:Life;
      
      public var zdepth:ZDepthNumber;
      
      public var spatial:Spatial;
      
      public var hit:HitBox3D;
      
      public var motion:Motion3D;
      
      public var blink:ColorBlink;
      
      public var optional:Array = [ColorBlink];
      
      public function RobotEnemyNode()
      {
         super();
      }
   }
}


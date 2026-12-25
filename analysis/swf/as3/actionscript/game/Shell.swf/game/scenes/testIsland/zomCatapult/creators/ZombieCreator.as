package game.scenes.testIsland.zomCatapult.creators
{
   import ash.core.Entity;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.character.LookData;
   import game.scene.template.CharacterGroup;
   import game.scenes.testIsland.zomCatapult.ZomCatapult;
   import game.scenes.testIsland.zomCatapult.components.Zombie;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   
   public class ZombieCreator
   {
      
      private var _scene:ZomCatapult;
      
      private var _z:int = 0;
      
      public function ZombieCreator(scene:ZomCatapult)
      {
         super();
         _scene = scene;
      }
      
      public function create(number:int = 1) : void
      {
         var c:int = 0;
         var charGroup:CharacterGroup = _scene.getGroupById("characterGroup") as CharacterGroup;
         var lookData:LookData = new LookData();
         for(c = 0; c < number; )
         {
            _z++;
            charGroup.createNpc("zombie" + _z,lookData,4000 + Math.random() * 300,_scene.sceneData.bounds.height - 100,"left","",null,npcLoaded);
            c++;
         }
      }
      
      private function npcLoaded(npc:Entity) : void
      {
         SkinUtils.setRandomSkin(npc);
         SkinUtils.setSkinPart(npc,"eyes","zombie");
         SkinUtils.setSkinPart(npc,"skinColor",6514591);
         Sleep(npc.get(Sleep)).sleeping = false;
         Sleep(npc.get(Sleep)).ignoreOffscreenSleep = true;
         Character(npc.get(Character)).costumizable = false;
         npc.add(new CharacterMotionControl());
         npc.add(new Zombie());
         CharacterMotionControl(npc.get(CharacterMotionControl)).maxVelocityX = 20 + Math.random() * 100;
         var npcBody:Body = new Body(BodyType.DYNAMIC);
         npcBody.shapes.add(new Polygon(Polygon.box(40,80)));
         npcBody.mass = 100;
         npcBody.cbTypes.add(_scene.zombieCollisionType);
         npcBody.userData.entity = npc;
         Zombie(npc.get(Zombie)).body = npcBody;
         _scene._napeGroup.makeNapeCollider(npc,npcBody);
         CharUtils.moveToTarget(npc,-100,_scene.sceneData.bounds.height - 100);
      }
   }
}


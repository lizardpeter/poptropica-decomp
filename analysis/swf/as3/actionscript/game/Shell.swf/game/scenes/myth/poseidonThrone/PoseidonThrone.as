package game.scenes.myth.poseidonThrone
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.WaterHitData;
   import game.scenes.myth.poseidonThrone.systems.PoseidonBeardSystem;
   import game.scenes.myth.shared.Fountain;
   import game.scenes.myth.shared.MythScene;
   import game.systems.ParticleSystem;
   import game.systems.hit.WaterHitSystem;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SkinUtils;
   import org.flintparticles.common.displayObjects.Blob;
   
   public class PoseidonThrone extends MythScene
   {
      
      private const WATER_DENSITY:Number = 1;
      
      private const RANDOM:String = "random";
      
      public function PoseidonThrone()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/poseidonThrone/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         shellApi.eventTriggered.add(eventTriggers);
         addFountains();
         if(super.shellApi.checkEvent("gotItem_" + "poseidonTrident"))
         {
            SkinUtils.setSkinPart(getEntityById("poseidon"),"item","empty");
         }
         addSystem(new PoseidonBeardSystem(),2);
         addSystem(new ParticleSystem(),2);
         var waterHit:WaterHitSystem = super.getSystem(WaterHitSystem) as WaterHitSystem;
         if(!waterHit)
         {
            waterHit = new WaterHitSystem();
            addSystem(waterHit,15);
         }
         var water:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["aqua"]);
         water.add(new Id("water"));
         var waterHitData:WaterHitData = new WaterHitData();
         waterHitData.density = 1;
         waterHitData.splashColor1 = 4306657;
         waterHitData.splashColor2 = 5098462;
         var hitCreator:HitCreator = new HitCreator();
         hitCreator.makeHit(water,"water",waterHitData);
         hitCreator.addHitSoundsToEntity(water,_audioGroup.audioData,shellApi);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "gotItem_" + "poseidonTrident")
         {
            SkinUtils.setSkinPart(getEntityById("poseidon"),"item","empty");
         }
      }
      
      private function addFountains() : void
      {
         var entity:Entity = null;
         var number:int = 0;
         var audio:Audio = null;
         var fountain:Fountain = null;
         var audioRange:AudioRange = null;
         var spawnNumber:int = 35;
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(new Blob(8));
         for(number = 1; number < 4; )
         {
            audioRange = new AudioRange(600,0.01,1);
            fountain = new Fountain();
            if(PerformanceUtils.qualityLevel <= 50)
            {
               spawnNumber = 15;
            }
            fountain.init(bitmapData,spawnNumber,90,180,240);
            entity = EntityUtils.createSpatialEntity(this,_hitContainer["fountain" + number]);
            EmitterCreator.create(this,_hitContainer["fountain" + number],fountain,-2,0,entity);
            entity.add(audioRange).add(new Id("fountain" + number));
            _audioGroup.addAudioToEntity(entity);
            audio = entity.get(Audio);
            audio.playCurrentAction("random");
            number++;
         }
      }
   }
}


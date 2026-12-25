package game.scenes.viking.shared
{
   import ash.core.Entity;
   import engine.group.Scene;
   import game.components.hit.Hazard;
   import game.components.motion.TargetEntity;
   import game.scenes.viking.shared.dodoCluster.DodoCluster;
   import game.scenes.viking.shared.dodoCluster.DodoClusterSystem;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class DodoGroup
   {
      
      public function DodoGroup()
      {
         super();
      }
      
      public function clusterAllDodos(scene:Scene, leader:Entity, offset:Number = 100, offsetChangeTime:Number = 0.5, openMouth:Boolean = false) : void
      {
         var index:int = 0;
         var dodo:Entity = null;
         index = 1;
         while(scene.getEntityById("dodo" + index))
         {
            dodo = scene.getEntityById("dodo" + index);
            this.clusterDodo(scene,dodo,leader,offset,offsetChangeTime,openMouth);
            index++;
         }
      }
      
      public function clusterDodo(scene:Scene, dodo:Entity, leader:Entity, offset:Number = 100, offsetChangeTime:Number = 0.5, openMouth:Boolean = false) : void
      {
         if(!scene.getSystem(DodoClusterSystem))
         {
            scene.addSystem(new DodoClusterSystem());
         }
         CharUtils.followEntity(dodo,leader);
         if(openMouth)
         {
            SkinUtils.setSkinPart(dodo,"facial","comic_dodo2");
         }
         else
         {
            SkinUtils.setSkinPart(dodo,"facial","comic_dodo");
         }
         dodo.remove(Hazard);
         var target:TargetEntity = dodo.get(TargetEntity);
         target.minTargetDelta.setTo(0,25);
         var cluster:DodoCluster = dodo.get(DodoCluster);
         if(!cluster)
         {
            cluster = new DodoCluster();
            dodo.add(cluster);
         }
         cluster.offsetChangeTime = offsetChangeTime;
         cluster.offset = offset;
      }
   }
}


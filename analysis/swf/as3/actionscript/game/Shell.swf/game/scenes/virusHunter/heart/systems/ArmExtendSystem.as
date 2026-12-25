package game.scenes.virusHunter.heart.systems
{
   import engine.components.Display;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.components.entity.Parent;
   import game.scenes.virusHunter.heart.classes.ArmExtendJob;
   import game.scenes.virusHunter.heart.components.ArmSegment;
   import game.scenes.virusHunter.heart.components.RigidArm;
   import game.scenes.virusHunter.heart.components.RigidArmExtend;
   import game.scenes.virusHunter.heart.nodes.ArmExtendNode;
   import game.systems.GameSystem;
   
   public class ArmExtendSystem extends GameSystem
   {
      
      private var jobs:Dictionary;
      
      public function ArmExtendSystem()
      {
         super(ArmExtendNode,nodeUpdate,nodeAdded,nodeRemoved);
         jobs = new Dictionary(true);
      }
      
      public function nodeUpdate(node:ArmExtendNode, time:Number) : void
      {
         if((node.mode.curMode & (2 | 4)) == 0)
         {
            return;
         }
         if(node.mode.curMode & 2)
         {
            doExtend(node,time);
         }
         else if(node.mode.curMode & 4)
         {
            doRetract(node,time);
         }
      }
      
      private function doExtend(node:ArmExtendNode, time:Number) : void
      {
         var segment:* = null;
         var extend:RigidArmExtend = node.extend;
         var arm:RigidArm = node.arm;
         var job:ArmExtendJob = jobs[node];
         if(job == null)
         {
            job = jobs[node] = new ArmExtendJob();
         }
         if(job.loading)
         {
            return;
         }
         if(job.curSegment != null)
         {
            job.timer -= time;
            if(job.timer <= 0)
            {
               job.curSegment.radius = extend.segmentRadius;
               if(extend.targetSegments == arm.segments.length)
               {
                  extend.onExtendComplete.dispatch(node.entity);
               }
               else if(extend.targetSegments > arm.segments.length)
               {
                  loadSegment(node,job);
               }
            }
            else
            {
               job.curSegment.radius = (1 - job.timer / extend.extendTime) * extend.segmentRadius;
            }
         }
         else if(extend.targetSegments > arm.segments.length)
         {
            loadSegment(node,job);
         }
      }
      
      private function doRetract(node:ArmExtendNode, time:Number) : void
      {
         var segment:* = null;
         var extend:RigidArmExtend = node.extend;
         var arm:RigidArm = node.arm;
         var job:ArmExtendJob = jobs[node];
         if(job == null)
         {
            job = jobs[node] = new ArmExtendJob();
         }
         if(job.loading)
         {
            return;
         }
         if(job.curSegment != null)
         {
            job.timer -= time;
            if(job.timer <= 0)
            {
               extend.onSegmentRemoved.dispatch(node.entity,job.curSegment);
               arm.shiftSegment();
               if(node.extend.autoHandleEntities)
               {
                  this.group.removeEntity(job.curSegment.entity);
               }
               if(extend.targetSegments == arm.segments.length)
               {
                  job.curSegment = null;
                  extend.onExtendComplete.dispatch(node.entity);
               }
               else if(extend.targetSegments < arm.segments.length)
               {
                  job.curSegment = arm.segments[0];
                  job.timer = extend.extendTime;
               }
            }
            else
            {
               job.curSegment.radius = job.timer / extend.extendTime * extend.segmentRadius;
            }
         }
         else if(extend.targetSegments < arm.segments.length)
         {
            job.curSegment = arm.segments[0];
            job.timer = extend.extendTime;
         }
      }
      
      private function loadSegment(node:ArmExtendNode, job:ArmExtendJob) : void
      {
         job.loading = true;
         var g:DisplayGroup = this.group as DisplayGroup;
         g.loadFile(node.extend.segmentFile,segmentLoaded,node);
      }
      
      private function segmentLoaded(clip:MovieClip, node:ArmExtendNode) : void
      {
         if(clip == null)
         {
            return;
         }
         var job:ArmExtendJob = jobs[node];
         if(job == null)
         {
            return;
         }
         var display:DisplayObjectContainer = ((node.entity.get(Parent) as Parent).parent.get(Display) as Display).displayObject;
         display.addChildAt(clip,0);
         var curSegment:ArmSegment = job.curSegment = new ArmSegment(clip);
         node.arm.unshiftSegment(curSegment);
         curSegment.radius = 0;
         job.timer = node.extend.extendTime;
         job.loading = false;
         if(node.extend.autoHandleEntities)
         {
            this.group.addEntity(curSegment.entity);
         }
         node.extend.onSegmentAdded.dispatch(node.entity,curSegment);
      }
      
      public function nodeAdded(node:ArmExtendNode) : void
      {
         var job:ArmExtendJob = jobs[node] = new ArmExtendJob();
         var extend:RigidArmExtend = node.extend;
         var arm:RigidArm = node.arm;
         if(node.mode.curMode & 2)
         {
            if(extend.targetSegments > arm.segments.length)
            {
               loadSegment(node,job);
            }
         }
         else if(node.mode.curMode & 4)
         {
            if(extend.targetSegments < arm.segments.length)
            {
               job.curSegment = arm.segments[0];
               job.timer = extend.extendTime;
            }
         }
      }
      
      public function nodeRemoved(n:ArmExtendNode) : void
      {
         n.extend.onSegmentAdded.removeAll();
         n.extend.onSegmentRemoved.removeAll();
         n.extend.onExtendComplete.removeAll();
         delete jobs[n];
      }
   }
}


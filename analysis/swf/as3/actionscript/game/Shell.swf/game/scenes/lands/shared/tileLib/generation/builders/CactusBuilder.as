package game.scenes.lands.shared.tileLib.generation.builders
{
   import flash.geom.Point;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.generation.data.TreeData;
   import game.scenes.lands.shared.tileLib.generation.data.TreeLine;
   
   public class CactusBuilder extends TreeBuilder
   {
      
      private var trunkLen:int = 8;
      
      private var baseHeight:int = 4;
      
      private var trunkWidth:Number = 2.5;
      
      private var minTreeScale:Number = 0.5;
      
      private var maxTreeScale:Number = 2;
      
      private var myScale:Number;
      
      private var armExtent:Number = 3.1;
      
      private var armHeight:Number = 3.25;
      
      public function CactusBuilder(tmap:TileMap)
      {
         super(tmap);
      }
      
      override public function build(r:int, c:int, type:TreeData) : void
      {
         this.trunkTile = type.trunkTile;
         this.myScale = this.minTreeScale + (this.maxTreeScale - this.minTreeScale) * this.randomMap.getRandom();
         var startPt:Point = new Point(c + 0.5,r + 0.5);
         var endPt:Point = new Point(startPt.x,startPt.y - this.myScale * this.trunkLen);
         if(endPt.y < 0)
         {
            endPt.y = 0;
         }
         var branch:TreeLine = new TreeLine();
         branch.setEndPoints(startPt,endPt,this.myScale * this.trunkWidth / 2);
         branch.endThickness = branch.halfThickness * 0.4;
         super.scanLineFillBranch(branch);
         this.makeCactusArms(branch);
      }
      
      private function makeCactusArms(trunkBranch:TreeLine) : void
      {
         var r:int = 0;
         var pct:Number = NaN;
         var side:int = 1;
         if(this.randomMap.getRandom() < 0.5)
         {
            side = -1;
         }
         var branch:TreeLine = new TreeLine();
         var startPt:Point = new Point();
         var endPt:Point = new Point();
         branch.setEndPoints(startPt,endPt,1);
         var curLen:int = this.baseHeight * this.myScale;
         if(curLen < 2)
         {
            curLen = 2;
         }
         else if(curLen > 6)
         {
            curLen = 6;
         }
         var length:Number = trunkBranch.length;
         var nextLeft:int = curLen;
         var nextRight:int = curLen;
         for(; curLen < length - 2; curLen++)
         {
            if(side > 0)
            {
               if(curLen < nextRight)
               {
                  continue;
               }
            }
            else if(curLen < nextLeft)
            {
               continue;
            }
            pct = 1 - curLen / length;
            branch.halfThickness = branch.endThickness = 0.4 * trunkBranch.halfThickness * pct;
            if(branch.halfThickness < 0.1)
            {
               return;
            }
            startPt.x = trunkBranch.startPt.x;
            startPt.y = trunkBranch.startPt.y - curLen;
            endPt.y = branch.startPt.y;
            endPt.x = branch.startPt.x + side * (pct * this.myScale * this.armExtent + 1);
            branch.recompute();
            this.scanLineFillBranch(branch);
            if(side > 0)
            {
               nextRight += 3 * this.myScale;
            }
            else
            {
               nextLeft += 3 * this.myScale;
            }
            if(this.randomMap.getRandom() < 0.5)
            {
               side = -side;
            }
            else
            {
               startPt.x = branch.endPt.x = branch.endPt.x + 0.5 * side;
               startPt.y = branch.endPt.y;
               endPt.y -= this.armHeight * pct * this.myScale;
               branch.recompute();
               this.scanLineFillBranch(branch);
               side = -side;
            }
         }
      }
   }
}


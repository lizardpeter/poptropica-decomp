class GameData
{
   var mArea;
   var mBurnRate;
   var mLevel;
   var mRepairRate;
   function GameData(level)
   {
      this.mLevel = level;
      this.mArea = new Array();
      this.mArea[0] = {width:2000,height:480};
      this.mArea[1] = {width:1000,height:480};
      this.mArea[2] = {width:1500,height:480};
      this.mArea[3] = {width:2000,height:480};
      this.mArea[4] = {width:1450,height:1325};
      this.mRepairRate = new Array();
      this.mRepairRate[0] = 0.85;
      this.mRepairRate[1] = 0.47;
      this.mRepairRate[2] = 0.85;
      this.mRepairRate[3] = 0.8;
      this.mRepairRate[4] = 0.5;
      this.mBurnRate = new Array();
      this.mBurnRate[0] = 3;
      this.mBurnRate[1] = 5.5;
      this.mBurnRate[2] = 5.5;
      this.mBurnRate[3] = 5.5;
      this.mBurnRate[4] = 5.5;
   }
   function get area()
   {
      return this.mArea[this.mLevel];
   }
   function get repairRate()
   {
      return this.mRepairRate[this.mLevel];
   }
   function get burnRate()
   {
      return this.mBurnRate[this.mLevel];
   }
   function get final()
   {
      return this.mLevel == 4;
   }
}

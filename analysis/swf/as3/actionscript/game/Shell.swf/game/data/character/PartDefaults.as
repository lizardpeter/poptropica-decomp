package game.data.character
{
   import game.util.ArrayUtils;
   import game.util.DataUtils;
   
   public class PartDefaults
   {
      
      public const skinColors:Array = [16764057,16108912,14193168,9321734,16768981];
      
      public const hairColors:Array = [16764057,16108912,14193168,9321734,16776960,16763955,16724736,13421772,5382915,3479042];
      
      public const marksBoy:Array = ["empty","empty","empty","empty","freckles","freckles","hairburns","lc_boy","wwphoto"];
      
      public const marksGirl:Array = ["empty","empty","empty","astroprincess","bangs1","bangs2","bangs3","bangs4","beautymark","freckles","ppirategirl1","townie4","wwSaloonGirl"];
      
      public const mouthBoy:Array = [1,2,5,6,14,15,16,17,"fisherman","teethgrin1","fastfood","montgomery","astroguard1","sponsorec2"];
      
      public const mouthGirl:Array = [1,2,5,6,9,10,11,14,15,16,17,18,19,"astroguard1","astroroyal1","astroservant1","athena","curator","fastfood","fisherman","montgomery","mythbeach1","mythbeach2","mythpes1","mythteen1","mythteen2","pcowgirl1","skullnavigator","sponsorec2","teethgrin1","wwsaloongirl"];
      
      public const facialBoy:Array = ["empty","empty","empty","empty","empty","empty","empty","empty","empty",2,"bl_drem","mk_writer","mk_disgruntled_programmer","nateg","realityteen","ss"];
      
      public const facialGirl:Array = ["empty","empty","empty","empty","empty","empty","empty","empty","empty",2,4,"bl_drem","bl_critic02","curator","librarian","mk_cutter","nateg","realityteen","sponsor_LM_Stella","ss"];
      
      public const hairBoy:Array = [1,6,7,9,10,22,26,34,35,36,44,"gasDude","gulliver","lc_slayton","mc_loverboy","nateg","realityteen","referee","SRishmael","tourguide","VCgothBoy","wwprisoner"];
      
      public const hairGirl:Array = [1,23,27,29,32,39,40,43,"astroPrincess","bl_barf","curator","girlhair4","girlhair5","girlhair6","mikesmarket","mtdancer","mthtownie02","mythbeach2","sears1","sears2","sears3","soccer","sponsorAuntOpal","sponsorfarmgirl","SRishmael","srmom","srstubb","srstarbuck","VCgothGirl","z_disco3"];
      
      public const pantsBoy:Array = [1,2,3,6,10,"adams","astroalien1","astroalien3","astrofarmer","astroking","astrogossip3","astroguard1","astrozone","conworker1","eiffel","finvendor","mc_junior"];
      
      public const pantsGirl:Array = [1,2,3,4,8,9,10,12,14,"adams","astroalien1","astroalien2","astroalien4","astroguard1","astrozone","balloonpilate01","bl_cashier","buckyfan","conworker1","directord","girlskirt1","girlskirt2","girlskirt3","girlskirt4","girlskirt5","mc_junior","sponsorMargo"];
      
      public const shirtBoy:Array = [1,4,5,11,13,21,22,26,"balloonpilot02","biker","bl_cashier","bl_dref","bl_drem","bluetie","boyshirt1","counterres1","counterres2","edworker1","gtinfoil","hashimoto","hiker","lc_boy","mikesmarket","mime","nw_burg","nim2","patron1","realityboy","sears4","tourist","wwman"];
      
      public const shirtGirl:Array = [2,3,4,5,7,9,10,11,12,19,23,25,26,"balloonpilot02","biker","bl_mom02","bl_sofia","counterres1","gtinfoil","hiker","mime","momchar1","musicshirt1","musicshirt2","nw_gshirt02","realitygirl","sears1","shirtvest1","shirtvest2","sponsorCityGirl","srgirl","tourist","tt_boy","wwcowgirl"];
      
      public function PartDefaults()
      {
         super();
      }
      
      public function getPlayerLook() : LookData
      {
         return new LookData();
      }
      
      public function randomLookData(param1:LookData = null, param2:String = "") : LookData
      {
         var _loc10_:String = null;
         var _loc4_:String = null;
         var _loc11_:String = null;
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         if(!param1)
         {
            param1 = new LookData();
         }
         if(!DataUtils.validString(param2))
         {
            param2 = ArrayUtils.getRandomElement(["male","female"]);
         }
         var _loc7_:Number = ArrayUtils.getRandomElement(this.skinColors);
         var _loc9_:Number = ArrayUtils.getRandomElement(this.hairColors);
         var _loc8_:String = ArrayUtils.getRandomElement(["open","squint"]);
         switch(param2)
         {
            case "male":
               _loc10_ = ArrayUtils.getRandomElement(this.marksBoy);
               _loc4_ = ArrayUtils.getRandomElement(this.mouthBoy);
               _loc11_ = ArrayUtils.getRandomElement(this.facialBoy);
               _loc3_ = ArrayUtils.getRandomElement(this.hairBoy);
               _loc6_ = ArrayUtils.getRandomElement(this.pantsBoy);
               _loc5_ = ArrayUtils.getRandomElement(this.shirtBoy);
               break;
            case "female":
               _loc10_ = ArrayUtils.getRandomElement(this.marksGirl);
               _loc4_ = ArrayUtils.getRandomElement(this.mouthGirl);
               _loc11_ = ArrayUtils.getRandomElement(this.facialGirl);
               _loc3_ = ArrayUtils.getRandomElement(this.hairGirl);
               _loc6_ = ArrayUtils.getRandomElement(this.pantsGirl);
               _loc5_ = ArrayUtils.getRandomElement(this.shirtGirl);
               break;
            default:
               throw new Error("PartDefaults :: randomLookData() :: A gender of " + param2 + " is invalid");
         }
         param1.applyLook(param2,_loc7_,_loc9_,_loc8_,_loc10_,_loc4_,_loc11_,_loc3_,_loc6_,_loc5_);
         return param1;
      }
   }
}


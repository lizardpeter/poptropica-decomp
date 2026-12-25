class NightWatchScene extends LegacyScene
{
   var phoneNum = 725;
   var toyRobotNum = 726;
   var keyNum = 727;
   var photocopyNum = 728;
   var blowtorchNum = 729;
   var baseballCardNum = 730;
   var toyBirdNum = 731;
   var whoopzieNum = 732;
   var chargerNum = 733;
   var magazineNum = 734;
   var badgeNum = 735;
   var medallionNum = 1033;
   function NightWatchScene(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function create()
   {
      super.create();
      this.sharedContent = super.__get__sceneContainer().sharedContent;
   }
}

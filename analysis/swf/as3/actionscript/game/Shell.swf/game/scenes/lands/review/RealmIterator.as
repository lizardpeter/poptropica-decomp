package game.scenes.lands.review
{
   import game.scenes.lands.shared.world.LandGalaxy;
   import game.scenes.lands.shared.world.LandRealmData;
   
   public class RealmIterator
   {
      
      private var curRealmIndex:int;
      
      private var galaxy:LandGalaxy;
      
      public function RealmIterator(galaxy:LandGalaxy)
      {
         super();
         this.curRealmIndex = 0;
         this.galaxy = galaxy;
      }
      
      public function getRealmCount() : int
      {
         return this.galaxy.getRealmCount();
      }
      
      public function get currentRealm() : LandRealmData
      {
         return this.galaxy.curRealm;
      }
      
      public function reset(newGalaxy:LandGalaxy = null) : void
      {
         this.curRealmIndex = 0;
         this.galaxy.setRealmByIndex(this.curRealmIndex);
         if(newGalaxy != null)
         {
            this.galaxy = newGalaxy;
         }
      }
      
      public function advanceRealm() : Boolean
      {
         this.curRealmIndex++;
         if(this.curRealmIndex >= this.galaxy.getRealmCount())
         {
            this.curRealmIndex = 0;
            if(this.galaxy.getRealmCount() != 0)
            {
               galaxy.setRealmByIndex(this.curRealmIndex);
            }
            return false;
         }
         galaxy.setRealmByIndex(this.curRealmIndex);
         return true;
      }
      
      public function previousRealm() : void
      {
         this.curRealmIndex--;
         if(this.curRealmIndex < 0)
         {
            this.curRealmIndex = this.galaxy.getRealms().length - 1;
         }
         galaxy.setRealmByIndex(this.curRealmIndex);
      }
   }
}


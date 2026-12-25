package game.scenes.poptropolis.shared.data
{
   import ash.core.Entity;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.util.SkinUtils;
   import game.util.TribeUtils;
   
   public class Opponent extends Competitor
   {
      
      private static var BOY_OFFSET:int = 1000;
      
      public static var GirlLooks:Vector.<LookData>;
      
      public static var BoyLooks:Vector.<LookData>;
      
      public var skill:int;
      
      public var lookId:int;
      
      public function Opponent()
      {
         super();
      }
      
      public static function SelectLooks(num_looks:int) : Vector.<int>
      {
         var ind:int = 0;
         var i:int = 0;
         var looks:Vector.<int> = new Vector.<int>();
         var count:Number = Math.floor(num_looks / 2);
         if(num_looks % 2 != 0 && Math.random() < 0.5)
         {
            count++;
         }
         var numLooks:int = int(GirlLooks.length);
         var ids:Vector.<int> = new Vector.<int>(numLooks);
         for(i = 0; i < numLooks; )
         {
            ids[i] = i;
            i++;
         }
         for(i = 0; i < count; )
         {
            ind = Math.floor(Math.random() * numLooks);
            looks.push(ids[ind]);
            numLooks--;
            ids[ind] = ids[numLooks];
            ids.length = numLooks;
            i++;
         }
         ids.length = numLooks = int(BoyLooks.length);
         for(i = 0; i < numLooks; )
         {
            ids[i] = BOY_OFFSET + i;
            i++;
         }
         count = num_looks - count;
         for(i = 0; i < count; )
         {
            ind = Math.floor(Math.random() * numLooks);
            looks.push(ids[ind]);
            numLooks--;
            ids[ind] = ids[numLooks];
            ids.length = numLooks;
            i++;
         }
         return looks;
      }
      
      public static function InitLooks(xmlData:XMLList) : void
      {
         var look:LookData = null;
         var i:int = 0;
         Opponent.GirlLooks = new Vector.<LookData>();
         Opponent.BoyLooks = new Vector.<LookData>();
         for(i = 0; i < xmlData.length(); )
         {
            look = new LookData(xmlData[i]);
            if(look.getValue("gender") == "female")
            {
               Opponent.GirlLooks.push(look);
            }
            else
            {
               Opponent.BoyLooks.push(look);
            }
            i++;
         }
      }
      
      public function encode() : Object
      {
         return {
            "look":this.lookId,
            "skill":this.skill,
            "tribeID":TribeUtils.convertId(super.tribe.index,false)
         };
      }
      
      public function decode(oppData:Object) : void
      {
         this.lookId = oppData.look;
         this.skill = oppData.skill;
         super.tribe = TribeUtils.getTribeDataByIndex(oppData.tribeID as int);
      }
      
      public function getLook() : LookData
      {
         var look:LookData = null;
         if(this.lookId >= BOY_OFFSET)
         {
            look = BoyLooks[this.lookId - BOY_OFFSET];
         }
         else
         {
            look = GirlLooks[this.lookId];
         }
         look.applyAspect(new LookAspectData("shirt",super.tribe.jersey));
         look.applyAspect(new LookAspectData("pants",super.tribe.jersey));
         return look;
      }
      
      public function applyLook(charEntity:Entity) : void
      {
         SkinUtils.applyLook(charEntity,getLook(),true);
      }
   }
}


package game.scenes.hub
{
   import game.data.island.IslandEvents;
   import game.scenes.hub.arcade.Arcade;
   import game.scenes.hub.avatarShop.AvatarShop;
   import game.scenes.hub.balloons.Balloons;
   import game.scenes.hub.bundleShop.BundleShop;
   import game.scenes.hub.cardRoom.CardRoom;
   import game.scenes.hub.home.Home;
   import game.scenes.hub.race.Race;
   import game.scenes.hub.saloon.Saloon;
   import game.scenes.hub.skydive.Skydive;
   import game.scenes.hub.skydock.Skydock;
   import game.scenes.hub.starLink.StarLink;
   import game.scenes.hub.town.Town;
   import game.scenes.hub.townhall.Townhall;
   import game.scenes.hub.tutorial.Tutorial;
   import game.scenes.hub.tutorial2.Tutorial2;
   
   public class HubEvents extends IslandEvents
   {
      
      public const TALKED_TO_TAILOR:String = "talked_to_tailor";
      
      public const TALKED_TO_SHOP_OWNER:String = "talked_to_shop_owner";
      
      public const TALKED_TO_DJ:String = "talked_to_dj";
      
      public const GOGGLES_COSTUMIZED:String = "goggles_costumized";
      
      public const INTRO_STARTED:String = "intro_started";
      
      public const TUTORIAL_STARTED:String = "tutorial_started";
      
      public const FOUND_ALL_SHARDS:String = "found_all_shards";
      
      public const MORE_ADVENTURE:String = "more_adventure";
      
      public const NO_TO_ADVENTURE:String = "no_to_adventure";
      
      public const SHOW_MAP_TUTORIAL:String = "show_map_tutorial";
      
      public const TAKE_TO_ISLAND:String = "take_to_island";
      
      public const NO_TO_ISLAND:String = "no_to_island";
      
      public const SPOKE_WITH_ADVENTURER:String = "spoke_with_adventurer";
      
      public const AGREED_RACE:String = "agreed_race";
      
      public const AGREED_RECORD_RACE:String = "agreed_record_race";
      
      public const AGREED_MORE_RACE:String = "agreed_more_race";
      
      public const DECLINED_RACE:String = "declined_race";
      
      public const DECLINED_RECORD_RACE:String = "declined_record_race";
      
      public const DECLINED_MORE_RACE:String = "declined_more_race";
      
      public const SHOW_BLIMP:String = "show_blimp";
      
      public const SHOW_ARCADE:String = "show_arcade";
      
      public const SHOW_SHOP:String = "show_shop";
      
      public const SAY_POP_IS:String = "say_pop_is";
      
      public const ISLAND_COMPETED:String = "island_completed";
      
      public const SHARDS_RETURNED:String = "shards_returned";
      
      public const PILOT_LEAVES:String = "pilot_leaves";
      
      public const SPOKE_TO_AMELIA:String = "spoke_to_amelia";
      
      public const SHOW_FTUE_ENDING:String = "show_ftue_ending";
      
      public const TUTORIAL_COMPLETED:String = "ftue_tutorial_completed";
      
      public const START_RACE:String = "start_race";
      
      public const EXPLORE_MAP:String = "explore_map";
      
      public const EXPLORE_HOME_ISLAND:String = "explore_home_island";
      
      public const SHARDS_FOUND:String = "shards_found";
      
      public const WRENCH:String = "wrench";
      
      public const MEDAL_SHARDS:String = "medalShards";
      
      public const MEDAL:String = "medalHub";
      
      public function HubEvents()
      {
         super();
         super.scenes = [Home,Tutorial,Tutorial2,AvatarShop,BundleShop,Town,Arcade,StarLink,Skydive,Balloons,Skydock,Townhall,Saloon,Race,CardRoom];
         var overlays:Array = [];
         this.island = "hub";
         this.canReset = false;
         this.accessible = true;
      }
   }
}


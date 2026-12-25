package game.scenes.carnival.apothecary.chemicals.data
{
   import game.scenes.carnival.apothecary.chemicals.Br;
   import game.scenes.carnival.apothecary.chemicals.Cl;
   import game.scenes.carnival.apothecary.chemicals.Fr;
   import game.scenes.carnival.apothecary.chemicals.Gl;
   import game.scenes.carnival.apothecary.chemicals.H;
   import game.scenes.carnival.apothecary.chemicals.Na;
   import game.scenes.carnival.apothecary.chemicals.OH;
   import game.scenes.carnival.apothecary.chemicals.P1;
   import game.scenes.carnival.apothecary.chemicals.P2;
   import game.scenes.carnival.apothecary.chemicals.P3;
   import game.scenes.carnival.apothecary.chemicals.X1;
   import game.scenes.carnival.apothecary.chemicals.X2;
   import game.scenes.carnival.apothecary.chemicals.X3;
   
   public class Compounds
   {
      
      public static const SODIUM_HYDROXIDE:Array = [[Na,OH],[{"reactsWith":Cl},{"reactsWith":H}]];
      
      public static const HYDROCHLORIC_ACID:Array = [[H,Cl],[{"reactsWith":OH},{"reactsWith":Na}]];
      
      public static const FRUCTOSE:Array = [[Fr,OH],[{"reactsWith":Gl},{"reactsWith":H}]];
      
      public static const GLUCOSE:Array = [[H,Gl],[{"reactsWith":OH},{"reactsWith":Fr}]];
      
      public static const BROMOPENTANE:Array = [[P1,Br],[{"reactsWith":P2},{"reactsWith":H}]];
      
      public static const ETHLYMALONIC_ESTER:Array = [[H,P2,OH],[{"reactsWith":Br},[{"reactsWith":P3},{"reactsWith":P1}],{"reactsWith":Na}]];
      
      public static const SODIUM_SULFIDESODIUM:Array = [[Na,P3],[{"reactsWith":OH},{"reactsWith":P2}]];
      
      public static const MUSHROOM:Array = [[Na,X3],[{"reactsWith":Cl},{"reactsWith":X2}]];
      
      public static const PICKLE_JUICE:Array = [[X1,OH],[{"reactsWith":X2},{"reactsWith":H}]];
      
      public static const COLA:Array = [[H,X2,Cl],[{"reactsWith":OH},[{"reactsWith":X1},{"reactsWith":X3}],{"reactsWith":Na}]];
      
      public function Compounds()
      {
         super();
      }
   }
}


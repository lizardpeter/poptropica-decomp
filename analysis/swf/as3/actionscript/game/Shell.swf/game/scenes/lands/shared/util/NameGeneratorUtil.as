package game.scenes.lands.shared.util
{
   public class NameGeneratorUtil
   {
      
      private static var syllableStarts:Array = ["b","d","g","k","p","t","ch","f","s","sh","th","v","z","j","m","n","l","r","w","y","h"];
      
      private static var vowels:Array = ["a","e","i","o","u","ai","au","ea","ee","oa","ou","oo"];
      
      private static var syllableEnds:Array = ["l","s","n","r","m"];
      
      private static var wordEnds:Array = ["b","d","g","k","ck","p","t","ch","f","s","sh","ss","th","m","n","l","ll","r","h","x"];
      
      private static var forbiddenWords:Array = ["anal","anus","arse","ass","ballsack","balls","bastard","bitch","biatch","bloody","blowjob","bollock","bollok","boner","boob","bugger","bum","butt","buttplug","clitoris","cock","coon","crap","cunt","damn","dick","dildo","dyke","fag","feck","fellate","fellatio","felching","fuck","flange","hell","homo","jerk","jizz","knobend","labia","muff","nigger","nigga","penis","piss","poop","prick","pube","pussy","queer","scrotum","sex","shit","slut","smegma","spunk","tit","tosser","turd","twat","vagina","wank","whore"];
      
      public function NameGeneratorUtil()
      {
         super();
      }
      
      public static function generatePlanetName() : String
      {
         var i:uint = 0;
         var curWord:String = null;
         var numSyllables:uint = 0;
         var j:uint = 0;
         var nameString:String = "";
         var numWords:uint = Math.ceil(Math.random() * 2);
         for(i = 0; i < numWords; )
         {
            curWord = "";
            numSyllables = Math.ceil(Math.random() * 3);
            for(j = 0; j < numSyllables; )
            {
               if(j > 0 || Math.random() > 0.2)
               {
                  curWord += getRandomPart(syllableStarts);
               }
               curWord += getRandomPart(vowels);
               if(Math.random() > 0.5)
               {
                  if(j == numSyllables - 1)
                  {
                     curWord += getRandomPart(wordEnds);
                  }
                  else
                  {
                     curWord += getRandomPart(syllableEnds);
                  }
               }
               j++;
            }
            curWord = checkForbidden(curWord);
            nameString += capWord(curWord);
            if(i < numWords - 1)
            {
               nameString += " ";
            }
            i++;
         }
         return nameString;
      }
      
      private static function getRandomPart(array:Array) : String
      {
         return array[Math.floor(Math.random() * array.length)];
      }
      
      private static function capWord(word:String) : String
      {
         var cap:String = word.substr(0,1);
         return cap.toUpperCase() + word.slice(1);
      }
      
      private static function checkForbidden(word:String) : String
      {
         var w:uint = 0;
         var newWord:String = word;
         for(w = 0; w < forbiddenWords.length; )
         {
            if(word == forbiddenWords[w])
            {
               newWord = "dom";
            }
            w++;
         }
         return newWord;
      }
   }
}


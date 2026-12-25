package game.scenes.hub.town.wheelPopup
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import game.components.motion.MotionThreshold;
   import game.components.motion.Threshold;
   import game.data.comm.PopResponse;
   import game.proxy.PopDataStoreRequest;
   import game.systems.motion.MotionThresholdSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   
   public class WheelOfFortuneGroup extends Group
   {
      
      private static const CREDITS:String = "credits";
      
      private static const AGAIN:String = "again";
      
      public static const WHEEL_OF_FORTUNE:String = "wheelOfFortune";
      
      private var wheelEntity:Entity;
      
      private var wheel:PrizeWheel;
      
      private var degreesPerWedge:Number;
      
      private var prize:PrizeData;
      
      private var prizeIndex:int;
      
      public function WheelOfFortuneGroup()
      {
         super();
      }
      
      public function createWheelOfFortune(data:*, container:DisplayObjectContainer = null, wheelComplete:Function = null) : void
      {
         if(data is String)
         {
            shellApi.loadFile(data,Command.create(parseData,container,wheelComplete));
         }
         else if(data is PrizeWheelData)
         {
            createPrize(data,container,wheelComplete);
         }
         else if(data == null)
         {
            parseData(null,container,wheelComplete);
         }
         else
         {
            trace("could not create wheel from data given");
         }
      }
      
      private function parseData(xml:XML, container:DisplayObjectContainer, wheelComplete:Function) : void
      {
         var data:PrizeWheelData = new PrizeWheelData(xml);
         createPrize(data,container,wheelComplete);
      }
      
      private function createPrize(data:PrizeWheelData, container:DisplayObjectContainer, wheelComplete:Function) : void
      {
         var asset:DisplayObjectContainer = null;
         var assetName:String = null;
         var start:int = 0;
         var index:int = 0;
         if(DataUtils.validString(data.asset))
         {
            if(data.asset.indexOf(".swf") > 0)
            {
               shellApi.loadFile(data.asset,Command.create(assetLoaded,data,container,wheelComplete));
            }
            else
            {
               assetName = data.asset;
               start = 0;
               index = assetName.indexOf(".");
               if(index > 0)
               {
                  asset = container;
                  while(index > 0 && asset)
                  {
                     container = asset;
                     asset = container[assetName.substr(start,index)];
                     assetName = assetName.substr(index);
                     start = index;
                     index = assetName.indexOf(".");
                  }
               }
               else
               {
                  asset = container[assetName];
               }
               assetLoaded(asset,data,container,wheelComplete);
            }
         }
         else
         {
            asset = container;
            container = null;
            assetLoaded(asset,data,container,wheelComplete);
         }
      }
      
      private function assetLoaded(asset:DisplayObjectContainer, data:PrizeWheelData, container:DisplayObjectContainer, wheelComplete:Function) : void
      {
         if(asset == null)
         {
            trace("asset could not be found.");
            wheelComplete(null);
            return;
         }
         if(asset.hasOwnProperty("content"))
         {
            asset = asset["content"];
         }
         var clip:MovieClip = asset["wheel"];
         adjustWeighting(data);
         wheelEntity = EntityUtils.createMovingEntity(this,clip);
         wheel = new PrizeWheel(data);
         degreesPerWedge = 360 / data.prizes.length;
         addSystem(new MotionThresholdSystem(),14);
         addSystem(new ThresholdSystem(),15);
         wheelEntity.add(new Id("wheel")).add(new MotionThreshold("rotationVelocity","<")).add(new Threshold("rotation",">")).add(new Id("wheelOfFortune")).add(wheel);
         determinePrizesToDisplay(wheelComplete);
      }
      
      private function adjustWeighting(data:PrizeWheelData) : void
      {
         var prizeData:PrizeData = null;
         var i:int = 0;
         var weightGiven:Number = 0;
         var remainingWeights:int = int(data.prizes.length);
         for(i = 0; i < data.prizes.length; )
         {
            prizeData = data.prizes[i];
            if(!isNaN(prizeData.weight))
            {
               remainingWeights--;
               weightGiven += prizeData.weight;
            }
            i++;
         }
         var weightDistribution:Number = (100 - weightGiven) / remainingWeights;
         for(i = 0; i < data.prizes.length; )
         {
            prizeData = data.prizes[i];
            if(isNaN(prizeData.weight))
            {
               prizeData.weight = weightDistribution;
            }
            i++;
         }
      }
      
      private function determinePrizesToDisplay(wheelComplete:Function) : void
      {
         var inventory:PrizeInventoryData = null;
         var prizeData:PrizeData = null;
         var i:int = 0;
         var prizeType:PrizeData = null;
         var index:int = 0;
         var prizes:Array = [];
         for(i = 0; i < wheel.data.prizes.length; )
         {
            prizeType = wheel.data.prizes[i];
            if(prizeType.type == "again")
            {
               prizes.push("again");
            }
            else
            {
               inventory = wheel.data.inventory[prizeType.id];
               prizeData = wheel.data.getRandomPrizeFromInventory(prizeType.id);
               if(prizeData == null)
               {
                  prizes.push(null);
                  trace("could not find a unique prize for: " + prizeType.id);
               }
               else
               {
                  if(prizeData.unique)
                  {
                     while(shellApi.checkItemEvent(prizeData.prize,false,"store") || prizeData.gender != null && prizeData.gender != shellApi.profileManager.active.gender)
                     {
                        index = inventory.prizes.indexOf(prize);
                        inventory.prizes.splice(index,1);
                        prizeData = wheel.data.getRandomPrizeFromInventory(prizeType.id);
                        if(prizeData == null)
                        {
                           prizes.push(null);
                           trace("could not find a unique prize for: " + prizeType.id);
                        }
                     }
                     prizeType.gender = prizeData.gender;
                  }
                  prizeType.type = prizeData.type;
                  prizeType.unique = prizeData.unique;
                  prizeType.prize = prizeData.prize;
                  prizes.push(prizeType.type + ": " + prizeType.prize);
               }
            }
            i++;
         }
         shellApi.track("todays_prizes",JSON.stringify(prizes));
         determinedPrizes(wheelComplete);
      }
      
      private function determinedPrizes(wheelComplete:Function) : void
      {
         var tf:TextField = null;
         var tfContainer:MovieClip = null;
         var prizeData:PrizeData = null;
         var filters:Array = null;
         var i:int = 0;
         var clip:MovieClip = EntityUtils.getDisplayObject(wheelEntity) as MovieClip;
         for(i = 0; i < wheel.data.prizes.length; )
         {
            prizeData = wheel.data.prizes[i];
            if(!(prizeData.id == "again" || prizeData.id == "grandPrize"))
            {
               tfContainer = clip[prizeData.id];
               filters = tfContainer.filters;
               tfContainer.filters = [];
               tf = tfContainer["tf"];
               tf = TextUtils.refreshText(tf,"PoplarStd");
               tf.text = prizeData.prize;
               tf.filters = filters;
            }
            i++;
         }
         if(Boolean(wheelComplete))
         {
            wheelComplete(wheelEntity);
         }
      }
      
      public function spinWheel(stoppedOnPrize:Function = null) : void
      {
         getPrizeData(stoppedOnPrize);
      }
      
      private function getPrizeData(stoppedOnPrize:Function = null) : void
      {
         var prizes:Array = null;
         shellApi.track("spin_wheel");
         if(PlatformUtils.isMobileOS)
         {
            prizeIndex = wheel.randomPrizeNumber;
            prize = wheel.data.prizes[prizeIndex];
            if(prize.type == "again")
            {
               trace("You will get to Spin Again!");
               startWheel(stoppedOnPrize);
            }
            else
            {
               if(prize.type == "credits")
               {
                  trace("you will get " + prize.prize + " " + "credits");
               }
               else
               {
                  trace("you will get store item # " + prize.prize);
               }
               startWheel(stoppedOnPrize);
            }
         }
         else
         {
            prizes = formatPrizes();
            shellApi.siteProxy.retrieve(PopDataStoreRequest.getRandomWinner(prizes),Command.create(returnedRequestFromServer,stoppedOnPrize));
            trace("request info from server");
         }
      }
      
      private function formatPrizes() : Array
      {
         var obj:Object = null;
         var prizeData:PrizeData = null;
         var i:int = 0;
         var prizes:Array = [];
         for(i = 0; i < wheel.data.prizes.length; )
         {
            prizeData = wheel.data.prizes[i];
            obj = {};
            obj.type = prizeData.type;
            obj.id = prizeData.id;
            obj.prize = prizeData.prize;
            prizes.push(obj);
            i++;
         }
         return prizes;
      }
      
      private function returnedRequestFromServer(requestData:PopResponse, stoppedOnPrize:Function = null) : void
      {
         if(requestData.succeeded)
         {
            prizeIndex = DataUtils.getNumber(requestData.data.index);
            prize = wheel.data.prizes[prizeIndex];
            if(prize.type == "credits")
            {
               shellApi.profileManager.updateCredits();
            }
            else if(prize.type != "again")
            {
               shellApi.getItem(prize.prize,"store");
            }
            startWheel(stoppedOnPrize);
         }
         else
         {
            trace("was unable to get a proper response from the server");
            stoppedOnPrize(null);
         }
      }
      
      private function startWheel(stoppedOnPrize:Function = null) : void
      {
         var motion:Motion = wheelEntity.get(Motion);
         motion.rotationFriction = 0;
         motion.rotationAcceleration = 360;
         var threshold:MotionThreshold = wheelEntity.get(MotionThreshold);
         threshold.threshold = 360;
         threshold.operator = ">";
         threshold.entered.addOnce(Command.create(upToSpeed,stoppedOnPrize));
      }
      
      private function upToSpeed(stoppedOnPrize:Function) : void
      {
         Motion(wheelEntity.get(Motion)).rotationAcceleration = 0;
         trace("reached max speed");
         var spatial:Spatial = wheelEntity.get(Spatial);
         spatial.rotation = spatial.rotation % 360 - 360;
         var threshold:Threshold = wheelEntity.get(Threshold);
         threshold.isInside = false;
         threshold.threshold = degreesPerWedge * prizeIndex - degreesPerWedge / 2;
         threshold.operator = ">";
         threshold.entered.addOnce(Command.create(decaySpeed,stoppedOnPrize));
      }
      
      private function decaySpeed(stoppedOnPrize:Function) : void
      {
         var motion:Motion = wheelEntity.get(Motion);
         motion.rotationAcceleration = 0;
         motion.rotationVelocity = 360;
         motion.rotationFriction = degreesPerWedge;
         var threshold:MotionThreshold = wheelEntity.get(MotionThreshold);
         threshold.threshold = degreesPerWedge * 2;
         threshold.operator = "<";
         threshold.entered.addOnce(Command.create(slowToStop,stoppedOnPrize));
      }
      
      private function slowToStop(stoppedOnPrize:Function) : void
      {
         var spatial:Spatial = wheelEntity.get(Spatial);
         var rotation:Number = spatial.rotation % 360;
         var targetRotation:Number = degreesPerWedge * prizeIndex;
         var dif:Number = rotation - targetRotation;
         if(dif > 180)
         {
            dif -= 360;
         }
         else if(dif < -180)
         {
            dif += 360;
         }
         var variation:Number = Math.random() * degreesPerWedge / 2 - degreesPerWedge / 4;
         dif += variation;
         var motion:Motion = wheelEntity.get(Motion);
         motion.rotationVelocity = 0;
         motion.rotationFriction = 0;
         var time:Number = Math.abs(dif) / degreesPerWedge;
         TweenUtils.entityTo(wheelEntity,Spatial,time,{
            "rotation":spatial.rotation - dif,
            "onComplete":Command.create(wheelStopped,stoppedOnPrize)
         });
      }
      
      private function wheelStopped(stoppedOnPrize:Function) : void
      {
         shellApi.track("wheel_stopped",prize.id,prize.prize);
         if(Boolean(stoppedOnPrize))
         {
            stoppedOnPrize(prize);
         }
      }
   }
}


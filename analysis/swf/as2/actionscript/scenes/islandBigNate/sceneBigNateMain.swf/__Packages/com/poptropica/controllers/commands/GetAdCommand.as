class com.poptropica.controllers.commands.GetAdCommand extends com.poptropica.controllers.commands.CommandDispatcher
{
   var _cappedAds;
   var _island;
   var _override_island;
   var _override_offmain;
   var _testDataPath;
   var _type = "Standard";
   var _version = 2;
   var _capGroups = new Object();
   static var local = false;
   function GetAdCommand()
   {
      super();
      com.poptropica.util.Debug.trace("GetAdCommand::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
   }
   function get type()
   {
      return this._type;
   }
   function set type(p)
   {
      this._type = p;
   }
   function get version()
   {
      return this._version;
   }
   function set version(p)
   {
      this._version = p;
   }
   function get testDataPath()
   {
      return this._testDataPath;
   }
   function set testDataPath(p)
   {
      this._testDataPath = p;
   }
   function get override_island()
   {
      return this._override_island;
   }
   function set override_island(p)
   {
      this._override_island = p;
   }
   function get override_offmain()
   {
      return this._override_offmain;
   }
   function set override_offmain(p)
   {
      this._override_offmain = p;
   }
   function exec(offMainVal)
   {
      com.poptropica.util.Debug.trace("GetAdCommand::exec() type : " + this._type,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc3_ = com.poptropica.models.PopModel.getInstance();
      this._island = _loc3_.island;
      if(this._override_island != undefined)
      {
         this._island = this._override_island;
      }
      if(this._island.indexOf("Common") != -1)
      {
         this._island = _loc3_.camera.scene.char.avatar.FunBrain_so.data.lastIsland;
      }
      var _loc7_ = _loc3_.roomName;
      var _loc4_ = _loc7_ != "Main Street" ? 1 : 0;
      if(this._override_offmain != undefined)
      {
         _loc4_ = this._override_offmain;
      }
      if(offMainVal != undefined)
      {
         trace("wrapper forced to offmain: " + offMainVal);
         _loc4_ = offMainVal;
      }
      var _loc6_;
      if(this._island == "Home" || this._island == "Friends" || this._island == "Party" && this._type != "Wrapper")
      {
         _loc6_ = new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_ERROR);
         _loc6_._message = "Error retrieving campaign : Invalid Island";
         this.dispatchEvent(_loc6_);
         return undefined;
      }
      var _loc5_ = _loc3_.getCampaignInfo(this._type,this._island,_loc4_,true);
      var _loc2_ = SharedObject.getLocal("campaignData","/");
      com.poptropica.util.Debug.trace("GetAdCommand checking saved data : " + _loc5_ + " args : " + [this._type,this._island,_loc4_],com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._cappedAds = this.getCappedCampaigns();
      if(_loc5_ != null)
      {
         this.notifyCommandComplete(_loc5_);
      }
      else if(!local)
      {
         if(_loc2_.data.islands[this._island] == undefined)
         {
            if(_loc2_.data.islands == undefined)
            {
               _loc2_.data.islands = [];
            }
            _loc2_.data.islands[this._island] = true;
            _loc2_.flush();
         }
         this.loadAd();
      }
      else
      {
         _loc6_ = new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_ERROR);
         _loc6_._message = "Error retrieving campaign : Invalid campaign data";
         this.dispatchEvent(_loc6_);
      }
   }
   function getCappedCampaigns()
   {
      var _loc18_ = false;
      if(_root.gotCaps == undefined)
      {
         _root.gotCaps = true;
      }
      else
      {
         _loc18_ = true;
      }
      var _loc16_ = SharedObject.getLocal("campaignData","/");
      var _loc5_ = [];
      var _loc10_ = [];
      var _loc4_ = _loc16_.data.campaigns;
      var _loc17_;
      var _loc15_;
      var _loc3_;
      var _loc2_;
      var _loc13_;
      var _loc8_;
      var _loc11_;
      var _loc12_;
      var _loc6_;
      var _loc9_;
      if(_loc4_)
      {
         _loc17_ = new Date();
         _loc15_ = Date.UTC(_loc17_.getFullYear(),_loc17_.getMonth(),_loc17_.getDate(),_loc17_.getHours(),_loc17_.getMinutes(),_loc17_.getSeconds());
         _loc3_ = _loc4_.length - 1;
         while(_loc3_ != -1)
         {
            if(_loc4_[_loc3_].type == "capped" || _loc4_[_loc3_].type == "caps")
            {
               _loc2_ = _loc4_[_loc3_].campaign;
               if(_loc15_ - _loc2_.campaign_cap_first_visit > _loc2_.campaign_cap_period * 1000)
               {
                  trace("getCappedCampaigns:: deleted frequency cap \'capped\' campaign from LSO before calling CMS: " + _loc2_.campaign_name);
                  _loc4_.splice(_loc3_,1);
               }
               else
               {
                  _loc13_ = (- (_loc15_ - _loc2_.campaign_cap_first_visit - _loc2_.campaign_cap_period * 1000)) / 1000 / 60 / 60;
                  trace("getCappedCampaigns:: keeping frequency cap campaign: " + _loc2_.campaign_name + " Hours remaining: " + _loc13_);
                  _loc5_.push(_loc2_.campaign_name);
               }
            }
            _loc3_ = _loc3_ - 1;
         }
         if(_loc5_.length != 0)
         {
            trace("getCappedCampaigns:: currently capped frequency cap ads: " + _loc5_);
            for(var _loc7_ in _loc5_)
            {
               _loc8_ = _loc5_[_loc7_];
               _loc3_ = _loc4_.length - 1;
               while(_loc3_ != -1)
               {
                  if(_loc4_[_loc3_].type != "capped")
                  {
                     if(_loc4_[_loc3_].campaign.campaign_name == _loc8_)
                     {
                        trace("getCappedCampaigns:: deleted frequency cap original campaign from LSO before calling CMS: " + _loc8_);
                        _loc4_.splice(_loc3_,1);
                     }
                  }
                  _loc3_ = _loc3_ - 1;
               }
            }
         }
         if(!_loc18_)
         {
            _loc3_ = _loc4_.length - 1;
            while(_loc3_ != -1)
            {
               if(_loc4_[_loc3_].island != "Custom" && _loc4_[_loc3_].type != "capped")
               {
                  _loc2_ = _loc4_[_loc3_].campaign;
                  if(_loc2_.campaign_cap_count != null && _loc2_.campaign_cap_count != undefined && _loc2_.campaign_cap_count != 0)
                  {
                     if(_loc2_.campaign_cap_num_visits >= _loc2_.campaign_cap_count)
                     {
                        _loc11_ = false;
                        for(_loc7_ in _loc5_)
                        {
                           if(_loc5_[_loc7_] == _loc2_.campaign_name)
                           {
                              _loc11_ = true;
                              break;
                           }
                        }
                        _loc12_ = false;
                        for(_loc7_ in _loc10_)
                        {
                           if(_loc10_[_loc7_] == _loc2_.campaign_name)
                           {
                              _loc12_ = true;
                              break;
                           }
                        }
                        if(!_loc11_ && !_loc12_)
                        {
                           _loc6_ = new Object();
                           _loc6_.campaign_name = _loc2_.campaign_name;
                           _loc6_.campaign_cap_period = _loc2_.campaign_cap_period;
                           _loc6_.campaign_cap_count = _loc2_.campaign_cap_count;
                           _loc6_.campaign_cap_group = _loc2_.campaign_cap_group;
                           _loc6_.campaign_cap_num_visits = _loc2_.campaign_cap_count;
                           _loc6_.campaign_cap_first_visit = _loc2_.campaign_cap_first_visit;
                           _loc9_ = new Object();
                           _loc9_.type = "capped";
                           _loc9_.prev_type = _loc4_[_loc3_].type;
                           _loc9_.campaign = _loc6_;
                           _loc4_.push(_loc9_);
                           _loc10_.push(_loc2_.campaign_name);
                           _loc5_.push(_loc2_.campaign_name);
                           _loc4_.splice(_loc3_,1);
                           _loc16_.flush();
                           trace("getCappedCampaigns:: The following ad has just reached its frequency cap: " + _loc2_.campaign_name);
                        }
                     }
                  }
               }
               _loc3_ = _loc3_ - 1;
            }
         }
      }
      _loc7_ = _loc5_.length - 1;
      var _loc14_;
      while(_loc7_ != -1)
      {
         _loc14_ = _loc5_[_loc7_];
         if(_loc14_.toLowerCase().indexOf("wrapper") == -1)
         {
            _loc5_[_loc7_] += "|Web";
         }
         _loc7_ = _loc7_ - 1;
      }
      return _loc5_;
   }
   function loadAd()
   {
      var _loc6_ = com.poptropica.models.PopModel.getInstance();
      var _loc11_ = _loc6_.poptropica_user;
      var _loc10_ = "/get_campaign_list.php";
      var _loc3_ = new LoadVars();
      var _loc7_ = new LoadVars();
      var _loc5_ = _loc11_.age;
      var _loc2_ = _loc11_.gender;
      var _loc9_ = [this._type];
      if(this._type == "All")
      {
         _loc9_ = com.poptropica.models.AdCampaignType.all();
      }
      var _loc8_;
      if(_loc5_ == undefined)
      {
         _loc8_ = SharedObject.getLocal("Char","/");
         _loc5_ = _loc8_.data.age;
         _loc2_ = _loc8_.data.gender;
      }
      if(_loc2_ == 0)
      {
         _loc2_ = "F";
      }
      if(_loc2_ == 1)
      {
         _loc2_ = "M";
      }
      com.poptropica.util.Debug.trace("GetAdCommand:: loadAd() type : " + this._type + " gender : " + _loc2_,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      _loc7_.onLoad = Delegate.create(this,this.parseAdData,_loc7_);
      utils.ArrayUtils.convertArrayToURLEncoding(_loc9_,"types",_loc3_);
      _loc3_.age = _loc5_;
      _loc3_.gender = _loc2_;
      var _loc4_ = this._island;
      if(_loc6_.desc == "GlobalAS3Embassy")
      {
         _loc4_ = _loc4_.substr(0,1).toUpperCase() + _loc4_.substr(1) + "_as3";
         trace("pulling CMS data for AS3 island: " + _loc4_);
      }
      _loc3_.island = _loc4_;
      utils.ArrayUtils.convertArrayToURLEncoding(this._cappedAds,"exclude",_loc3_);
      if(this._testDataPath != undefined && _loc6_.isTestMode)
      {
         _loc10_ = this._testDataPath;
      }
      _loc3_.sendAndLoad(_loc10_,_loc7_,"POST");
   }
   function notifyCommandComplete(pInfoObj)
   {
      com.poptropica.util.Debug.trace("GetAdCommand:: notifyCommandComplete() type : " + this._type,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc2_ = new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_COMPLETE);
      _loc2_._data = pInfoObj;
      this.dispatchEvent(_loc2_);
   }
   function parseAdData(success, data)
   {
      var _loc3_;
      var _loc5_;
      var _loc4_;
      if(success)
      {
         com.poptropica.util.Debug.trace("GetAdCommand:: data retrieved()" + data.on_main_json + " / " + data.off_main_json,com.poptropica.util.Debug.VERBOSE_MESSAGE);
         if(data.off_main_json != undefined)
         {
            this.parseJson(data.off_main_json,1,true);
            this.parseJson(data.off_main_json,1,false);
         }
         if(data.on_main_json != undefined)
         {
            this.parseJson(data.on_main_json,0,false);
         }
         if(data.on_main_json == undefined && data.off_main_json == undefined)
         {
            _loc3_ = new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_ERROR);
            _loc3_._message = "GetAdCommand:: Error retrieving campaign : Invalid campaign data";
            this.dispatchEvent(_loc3_);
         }
         else
         {
            _loc5_ = new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_COMPLETE);
            this.dispatchEvent(_loc5_);
         }
      }
      else
      {
         _loc4_ = new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_ERROR);
         _loc4_._message = "GetAdCommand:: Error retrieving campaign : Failed onLoad for get campaign call";
         this.dispatchEvent(_loc4_);
      }
   }
   function saveAdData(type, data, island, offMain)
   {
      var _loc4_;
      var _loc3_;
      if(data.campaign_groups)
      {
         _loc4_ = data.campaign_groups["Per-User Cap Group"];
         if(_loc4_)
         {
            _loc3_ = this._capGroups[_loc4_];
            if(_loc3_)
            {
               trace("frequency cap group for campaign: " + data.campaign_name + ", count=" + _loc3_.campaign_cap_count + ", period=" + _loc3_.campaign_cap_period);
               data.campaign_cap_count = Number(_loc3_.campaign_cap_count);
               data.campaign_cap_period = Number(_loc3_.campaign_cap_period);
               data.campaign_cap_group = Number(_loc4_);
            }
         }
      }
      var _loc5_ = com.poptropica.models.PopModel.getInstance();
      var _loc6_ = new com.poptropica.models.vo.AdvertisementVO(data.campaign_name,data.click_through_URL,data.impression_URL,data.campaign_file1,data.campaign_file2,data.campaign_cap_count,data.campaign_cap_period,data.campaign_cap_group,0,null);
      trace("GetAdCommand:: saving ad: " + type + ", " + data.campaign_name);
      _loc5_.saveCampaignInfo(_loc6_,type,island,offMain);
      var _loc7_;
      var _loc8_;
      if(type == this._type)
      {
         _loc7_ = com.poptropica.models.PopModel(_loc5_).gameplayMC.camera.scene.roomName;
         _loc8_ = _loc7_ != "Main Street" ? 1 : 0;
         if(_loc8_ == offMain)
         {
            this.notifyCommandComplete(_loc6_);
         }
      }
   }
   function parseJson(json, offMain, capGroups)
   {
      var _loc8_ = new JSON();
      var _loc3_ = _loc8_.parse(json);
      var _loc2_;
      for(var _loc5_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc5_];
         if(capGroups)
         {
            if(_loc5_ == "Per-User Cap Group")
            {
               for(var _loc4_ in _loc2_)
               {
                  trace("cap group returned: id=" + _loc4_);
                  this._capGroups[_loc4_] = _loc2_[_loc4_];
               }
            }
         }
         else if(_loc5_ != "Per-User Cap Group")
         {
            this.saveAdData(_loc5_,_loc2_,this._island,offMain);
         }
      }
   }
}

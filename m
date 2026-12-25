Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193984;
	b=o79HTxDXJyCj7uvI/iMqZ1zY3kk/QEcqJ3QJQbf45B7em0DEeNZUmNOTEloFNIo8KFeW
	 s/aQksG6iN85HC2wQoL45I1ZThFI6eCgGyOHZO7fQ7uutbiY9Vr+vU9ZnUZwJdLfZLo/k
	 TIJETv6kfKTwMMReO+/RwGkOERAIt7lUoCBYAgRPoPVOEh5VqhlADZ5H0tLRZuxuaSlVe
	 trFjci7yL5W5/zVQRio6veb4TP3N7aIAN1Kwus4VAsQA9yL52jWBK9baIvALRnjaEQHdV
	 EylVV9b8glfgYMZDWmpfqV9WQIA34+JmNMmV+siaoM3VUuO3/D6e0ds7YwC3Z0fcAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c2JDYWpk16GqyAJedaIveGhhmcq4lAVoDmlAHDUXAjI=;
	b=ZbErJsYPSHUJmeyc++niMeXPrqSTj0tgagEqBoBUT5QSR1lldcesESPSIZz+X4Gdzwre
	 0j2QAcH/YQBnss8zyhluZepcQ/TbEGyi6ZUvJmk8+wYmxXLyCVpqNMz4hMALO55Z2kvbb
	 swZCp3XbngVbdcPxwTRbzIWK1YnqRXh7m02JCP23220cYgTRpqe9OwZXjFFpqGfdE4ynz
	 EhVdM+hdo8+lcs//3pkvfJhUO8PhtgGJbSM3mZfGxyV7EmkWsmV/QrPrhOYbzVeC9FgmN
	 rBie9NaH93xnAokBoHVskb/amkr+21uluPqzNBVasAgrVinbM23SO0P9nPSJ82JEjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNE750tg;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D704F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 10:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D704F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNE750tg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798193983; x=1829729983;
  h=date:from:to:cc:subject:message-id;
  bh=c2JDYWpk16GqyAJedaIveGhhmcq4lAVoDmlAHDUXAjI=;
  b=cNE750tgU9C2qJXEzYrDgAFympEEh0TNJ5qMxqzWNke+dW72lXddfHKX
   Ly4poHoyia7oqp4mHOI2N29mqzKt8mJlbj8JD4P2gXQCpxyzhKVwqhsKr
   c7+sdeU7mrhJk3mA3WRQtpDjP1vSEswH92mBgEAwk5Pl/vfo+L3UoJhW5
   6tFdKBX3oT557wOfUp5JPcXw8ZSlp1M4gR+ojIZ8ClsniDUvwYX4xJYtd
   9j6OdL3uHUijZr/ZxhxY5X4lswwIBPAwiJ/3JRS6xg5/fFoxWW33SMzPK
   hrjTGG2w4Urj/QXgyDWVRvUneTSebJOZrkeECmtzeeJbb8cocnX+5jDZ+
   Q==;
X-CSE-ConnectionGUID: HbwYtS1AS+mMOU2VmLsCwg==
X-CSE-MsgGUID: ALSvrXH3Q9Cn2JQIcu6sTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7247066"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7247066"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 02:19:42 -0800
X-CSE-ConnectionGUID: CWpSJeWkQLGC/taO971pgw==
X-CSE-MsgGUID: ZwD2TCrEQVGOmPi8dRZk3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19861291"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 25 Dec 2026 02:19:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh2Of-000000002Jr-4BIr;
	Fri, 25 Dec 2026 10:19:38 +0000
Date: Fri, 25 Dec 2026 11:19:05 +0100
From: kernel test robot <lkp@intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [himanshujha199640-next:pr/1 6467/6703]
 drivers/gpu/drm/amd/amdgpu/../include/amd_shared.h:304:71: warning: 'struct
 seq_file' declared inside parameter list will not be visible outside of this
 definition or declaration
Message-ID: <20261225111259.mBQJNnYB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/himanshujha199640/linux-next pr/1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: 1d4fd10e50507ab705163e3280055baf34f9d35c [6467/6703] Revert "drm/amdgpu Moving amdgpu asic types to a separate file"
config: sparc64-randconfig-2000-20261222 (https://download.01.org/0day-ci/archive/20261225/20261225111259.mBQJNnYB-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225111259.mBQJNnYB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225111259.mBQJNnYB-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/gpu/drm/amd/amdgpu/../include/cgs_common.h:27:0,
                    from drivers/gpu/drm/amd/amdgpu/../powerplay/hwmgr/rv_hwmgr.c:30:
>> drivers/gpu/drm/amd/amdgpu/../include/amd_shared.h:304:71: warning: 'struct seq_file' declared inside parameter list will not be visible outside of this definition or declaration
     void (*debugfs_print_current_performance_level)(void *handle, struct seq_file *m);
                                                                          ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../powerplay/hwmgr/rv_hwmgr.c: In function 'rv_get_clock_by_type_with_latency':
   drivers/gpu/drm/amd/amdgpu/../powerplay/hwmgr/rv_hwmgr.c:775:18: warning: this statement may fall through [-Wimplicit-fallthrough=]
      pclk_vol_table = pinfo->vdd_dep_on_dppclk;
      ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../powerplay/hwmgr/rv_hwmgr.c:776:2: note: here
     default:
     ^~~~~~~
   In file included from drivers/gpu/drm/amd/amdgpu/../powerplay/inc/pp_soc15.h:26:0,
                    from drivers/gpu/drm/amd/amdgpu/../powerplay/hwmgr/rv_hwmgr.c:38:
   At top level:
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:284:29: warning: 'FUSE_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE FUSE_BASE   = { { { { 0x00017400, 0, 0, 0, 0 } },
                                ^~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:279:29: warning: 'CLK_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE CLK_BASE   = { { { { 0x00016C00, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:274:29: warning: 'PWR_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE PWR_BASE   = { { { { 0x00016A00, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:269:29: warning: 'SMUIO_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE SMUIO_BASE   = { { { { 0x00016800, 0, 0, 0, 0 } },
                                ^~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:259:29: warning: 'UMC_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE UMC_BASE   = { { { { 0x00014000, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:254:29: warning: 'XDMA_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE XDMA_BASE   = { { { { 0x00003400, 0, 0, 0, 0 } },
                                ^~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:249:29: warning: 'SDMA1_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE SDMA1_BASE   = { { { { 0x00001460, 0, 0, 0, 0 } },
                                ^~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:244:29: warning: 'SDMA0_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE SDMA0_BASE   = { { { { 0x00001260, 0, 0, 0, 0 } },
                                ^~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:239:29: warning: 'OSSSYS_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE OSSSYS_BASE  = { { { { 0x000010A0, 0, 0, 0, 0 } },
                                ^~~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:234:29: warning: 'HDP_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE HDP_BASE   = { { { { 0x00000F20, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:229:29: warning: 'RSMU_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE RSMU_BASE   = { { { { 0x00012000, 0, 0, 0, 0 } },
                                ^~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:224:29: warning: 'MMHUB_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE MMHUB_BASE   = { { { { 0x0001A000, 0, 0, 0, 0 } },
                                ^~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:214:29: warning: 'VCE_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE VCE_BASE   = { { { { 0x00007E00, 0x00048800, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:209:29: warning: 'ATHUB_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE ATHUB_BASE   = { { { { 0x00000C20, 0, 0, 0, 0 } },
                                ^~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:204:29: warning: 'IOHC_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE IOHC_BASE   = { { { { 0x00010000, 0, 0, 0, 0 } },
                                ^~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:199:29: warning: 'L2IMU_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE L2IMU_BASE   = { { { { 0x00007DC0, 0, 0, 0, 0 } },
                                ^~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:194:29: warning: 'SYSTEMHUB_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE SYSTEMHUB_BASE  = { { { { 0x00000EA0, 0, 0, 0, 0 } },
                                ^~~~~~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:189:29: warning: 'ISP_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE ISP_BASE   = { { { { 0x00018000, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:184:29: warning: 'DFX_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DFX_BASE   = { { { { 0x00000580, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:179:29: warning: 'DFX_DAP_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DFX_DAP_BASE  = { { { { 0x000005A0, 0, 0, 0, 0 } },
                                ^~~~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:174:29: warning: 'DBGU_IO_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DBGU_IO_BASE  = { { { { 0x000001E0, 0, 0, 0, 0 } },
                                ^~~~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:169:29: warning: 'DBGU_NBIO_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DBGU_NBIO_BASE  = { { { { 0x000001C0, 0, 0, 0, 0 } },
                                ^~~~~~~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:164:29: warning: 'DBGU_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DBGU_BASE   = { { { { 0x00000180, 0x000001A0, 0, 0, 0 } },
                                ^~~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:159:29: warning: 'VCN_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE VCN_BASE   = { { { { 0x00007800, 0x00007E00, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:154:29: warning: 'UVD_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE UVD_BASE   = { { { { 0x00007800, 0x00007E00, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:144:29: warning: 'MP2_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE MP2_BASE   = { { { { 0x00016000, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:134:29: warning: 'MP0_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE MP0_BASE   = { { { { 0x00016000, 0, 0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:129:29: warning: 'DCN_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DCN_BASE   = { { { { 0x00000012, 0x000000C0, 0x000034C0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:124:29: warning: 'DCE_BASE' defined but not used [-Wunused-const-variable=]
    static const struct IP_BASE DCE_BASE   = { { { { 0x00000012, 0x000000C0, 0x000034C0, 0, 0 } },
                                ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../include/asic_reg/vega10/soc15ip.h:119:29: warning: 'NBIO_BASE' defined but not used [-Wunused-const-variable=]
--
   In file included from drivers/gpu/drm/amd/amdgpu/../include/cgs_common.h:27:0,
                    from drivers/gpu/drm/amd/amdgpu/../powerplay/smumgr/cz_smumgr.c:30:
>> drivers/gpu/drm/amd/amdgpu/../include/amd_shared.h:304:71: warning: 'struct seq_file' declared inside parameter list will not be visible outside of this definition or declaration
     void (*debugfs_print_current_performance_level)(void *handle, struct seq_file *m);
                                                                          ^~~~~~~~
   drivers/gpu/drm/amd/amdgpu/../powerplay/smumgr/cz_smumgr.c: In function 'cz_load_mec_firmware':
   drivers/gpu/drm/amd/amdgpu/../powerplay/smumgr/cz_smumgr.c:179:20: warning: variable 'cz_smu' set but not used [-Wunused-but-set-variable]
     struct cz_smumgr *cz_smu;
                       ^~~~~~
--
   In file included from drivers/gpu/drm/amd/amdgpu/../powerplay/amd_powerplay.c:28:0:
>> drivers/gpu/drm/amd/amdgpu/../include/amd_shared.h:304:71: warning: 'struct seq_file' declared inside parameter list will not be visible outside of this definition or declaration
     void (*debugfs_print_current_performance_level)(void *handle, struct seq_file *m);
                                                                          ^~~~~~~~


vim +304 drivers/gpu/drm/amd/amdgpu/../include/amd_shared.h

f93f0c3a7e8635 Rex Zhu 2017-09-06  270  
cfa289fd4986c5 Rex Zhu 2017-09-06  271  struct amd_pm_funcs {
c4f1b9fcfa1137 Rex Zhu 2017-09-22  272  /* export for dpm on ci and si */
cfa289fd4986c5 Rex Zhu 2017-09-06  273  	int (*pre_set_power_state)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  274  	int (*set_power_state)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  275  	void (*post_set_power_state)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  276  	void (*display_configuration_changed)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  277  	void (*print_power_state)(void *handle, void *ps);
cfa289fd4986c5 Rex Zhu 2017-09-06  278  	bool (*vblank_too_short)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  279  	void (*enable_bapm)(void *handle, bool enable);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  280  	int (*check_state_equal)(void *handle,
c4f1b9fcfa1137 Rex Zhu 2017-09-22  281  				void  *cps,
c4f1b9fcfa1137 Rex Zhu 2017-09-22  282  				void  *rps,
c4f1b9fcfa1137 Rex Zhu 2017-09-22  283  				bool  *equal);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  284  /* export for sysfs */
c4f1b9fcfa1137 Rex Zhu 2017-09-22  285  	int (*get_temperature)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  286  	void (*set_fan_control_mode)(void *handle, u32 mode);
cfa289fd4986c5 Rex Zhu 2017-09-06  287  	u32 (*get_fan_control_mode)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  288  	int (*set_fan_speed_percent)(void *handle, u32 speed);
cfa289fd4986c5 Rex Zhu 2017-09-06  289  	int (*get_fan_speed_percent)(void *handle, u32 *speed);
cfa289fd4986c5 Rex Zhu 2017-09-06  290  	int (*force_clock_level)(void *handle, enum pp_clock_type type, uint32_t mask);
cfa289fd4986c5 Rex Zhu 2017-09-06  291  	int (*print_clock_levels)(void *handle, enum pp_clock_type type, char *buf);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  292  	int (*force_performance_level)(void *handle, enum amd_dpm_forced_level level);
cfa289fd4986c5 Rex Zhu 2017-09-06  293  	int (*get_sclk_od)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  294  	int (*set_sclk_od)(void *handle, uint32_t value);
cfa289fd4986c5 Rex Zhu 2017-09-06  295  	int (*get_mclk_od)(void *handle);
cfa289fd4986c5 Rex Zhu 2017-09-06  296  	int (*set_mclk_od)(void *handle, uint32_t value);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  297  	int (*read_sensor)(void *handle, int idx, void *value, int *size);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  298  	enum amd_dpm_forced_level (*get_performance_level)(void *handle);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  299  	enum amd_pm_state_type (*get_current_power_state)(void *handle);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  300  	int (*get_fan_speed_rpm)(void *handle, uint32_t *rpm);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  301  	int (*get_pp_num_states)(void *handle, struct pp_states_info *data);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  302  	int (*get_pp_table)(void *handle, char **table);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  303  	int (*set_pp_table)(void *handle, const char *buf, size_t size);
c4f1b9fcfa1137 Rex Zhu 2017-09-22 @304  	void (*debugfs_print_current_performance_level)(void *handle, struct seq_file *m);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  305  
cfa289fd4986c5 Rex Zhu 2017-09-06  306  	int (*reset_power_profile_state)(void *handle,
cfa289fd4986c5 Rex Zhu 2017-09-06  307  			struct amd_pp_profile *request);
cfa289fd4986c5 Rex Zhu 2017-09-06  308  	int (*get_power_profile_state)(void *handle,
cfa289fd4986c5 Rex Zhu 2017-09-06  309  			struct amd_pp_profile *query);
cfa289fd4986c5 Rex Zhu 2017-09-06  310  	int (*set_power_profile_state)(void *handle,
cfa289fd4986c5 Rex Zhu 2017-09-06  311  			struct amd_pp_profile *request);
cfa289fd4986c5 Rex Zhu 2017-09-06  312  	int (*switch_power_profile)(void *handle,
cfa289fd4986c5 Rex Zhu 2017-09-06  313  			enum amd_pp_profile_type type);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  314  /* export to amdgpu */
c4f1b9fcfa1137 Rex Zhu 2017-09-22  315  	void (*powergate_uvd)(void *handle, bool gate);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  316  	void (*powergate_vce)(void *handle, bool gate);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  317  	struct amd_vce_state* (*get_vce_clock_state)(void *handle, u32 idx);
f93f0c3a7e8635 Rex Zhu 2017-09-06  318  	int (*dispatch_tasks)(void *handle, enum amd_pp_task task_id,
f93f0c3a7e8635 Rex Zhu 2017-09-06  319  				   void *input, void *output);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  320  	int (*load_firmware)(void *handle);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  321  	int (*wait_for_fw_loading_complete)(void *handle);
c6c5b324383d00 Rex Zhu 2017-09-22  322  	int (*set_clockgating_by_smu)(void *handle, uint32_t msg_id);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  323  /* export to DC */
c4f1b9fcfa1137 Rex Zhu 2017-09-22  324  	u32 (*get_sclk)(void *handle, bool low);
c4f1b9fcfa1137 Rex Zhu 2017-09-22  325  	u32 (*get_mclk)(void *handle, bool low);
c6c5b324383d00 Rex Zhu 2017-09-22  326  	int (*display_configuration_change)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  327  		const struct amd_pp_display_configuration *input);
c6c5b324383d00 Rex Zhu 2017-09-22  328  	int (*get_display_power_level)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  329  		struct amd_pp_simple_clock_info *output);
c6c5b324383d00 Rex Zhu 2017-09-22  330  	int (*get_current_clocks)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  331  		struct amd_pp_clock_info *clocks);
c6c5b324383d00 Rex Zhu 2017-09-22  332  	int (*get_clock_by_type)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  333  		enum amd_pp_clock_type type,
c6c5b324383d00 Rex Zhu 2017-09-22  334  		struct amd_pp_clocks *clocks);
c6c5b324383d00 Rex Zhu 2017-09-22  335  	int (*get_clock_by_type_with_latency)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  336  		enum amd_pp_clock_type type,
c6c5b324383d00 Rex Zhu 2017-09-22  337  		struct pp_clock_levels_with_latency *clocks);
c6c5b324383d00 Rex Zhu 2017-09-22  338  	int (*get_clock_by_type_with_voltage)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  339  		enum amd_pp_clock_type type,
c6c5b324383d00 Rex Zhu 2017-09-22  340  		struct pp_clock_levels_with_voltage *clocks);
c6c5b324383d00 Rex Zhu 2017-09-22  341  	int (*set_watermarks_for_clocks_ranges)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  342  		struct pp_wm_sets_with_clock_ranges_soc15 *wm_with_clock_ranges);
c6c5b324383d00 Rex Zhu 2017-09-22  343  	int (*display_clock_voltage_request)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  344  		struct pp_display_clock_request *clock);
c6c5b324383d00 Rex Zhu 2017-09-22  345  	int (*get_display_mode_validation_clocks)(void *handle,
c6c5b324383d00 Rex Zhu 2017-09-22  346  		struct amd_pp_simple_clock_info *clocks);
cfa289fd4986c5 Rex Zhu 2017-09-06  347  };
cfa289fd4986c5 Rex Zhu 2017-09-06  348  
f93f0c3a7e8635 Rex Zhu 2017-09-06  349  

:::::: The code at line 304 was first introduced by commit
:::::: c4f1b9fcfa1137440b4147e9f9e1dd6fec850887 drm/amdgpu: add comments in struct amd_pm_funcs define

:::::: TO: Rex Zhu <Rex.Zhu@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

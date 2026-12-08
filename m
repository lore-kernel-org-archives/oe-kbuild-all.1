Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722402;
	b=f849KQU1fvBL6n/t238/JzJgdQ5fRGHtn8xAcq6KtahX6gZn272uRfcLDRxfmDb4d4Gh
	 TOXg6cEyr2edkYSQ5hohqOl7YNcIQG0ubmpMfkW6NzGMnxLYa83ZZwChMbU/8vBjlKQRX
	 0QpvUNMUWPZgRqbAI28Y7R3XcstjNTw7pQFkUnMiSMrxELZTfUmG8MmMlvm2cKvW0E//7
	 2ZE0UFkMpLvns+5vlb9KEn/toVeNQvPWWDDZOBLmox+CDxT2lk6GKK3sKrtF36+yTi2mN
	 jgWBkjt642uQxe85hoRLLEsTlGfFc/AQpUaZEOvRMLnuKuIZI4cFRb6cKHSDkLqkYhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+6hKXEcmlAq2mOcRVtPSDS73Q01hufb51PS8p9OS20Q=;
	b=HCjkJ9v9608Uhopml0tLbJfeXqMHpEp1JXe+fNXUnHwjUVsOjCoUyKBNr/1kNh0r+njl
	 kjeUIopKSv8K4qZz1e7/hRh01f5Wsr9gxjHAReqseKK9/bTbP8CixaGkQG5fvLamCTwv1
	 /sBej17H8fpQDKbfIA4Y3yjeP8d+fnn1K5Mm315fHYQ69NG1Y4aDX8ylSMCYq35gbBioL
	 TdJOD+yam7kTRsBu/4KOPmAZMCFNvKVI/+Ojgdfbefon6BGAfv2Y0KSYcpPLpwVum7sFk
	 CMk+vX6p76RewZvsGwDiuuUoyPhPWIR36b1Y8Xb62d+6w3tDK+mAXRU/N0pi2gLhTZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bq2YThaT;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33062606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 09:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33062606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bq2YThaT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796722402; x=1828258402;
  h=date:from:to:cc:subject:message-id;
  bh=+6hKXEcmlAq2mOcRVtPSDS73Q01hufb51PS8p9OS20Q=;
  b=Bq2YThaTuhjCjygy8/so3PfkjatuxPWSa4nW/teol0htQLmbxxbAQAXb
   ootvOTrDjx2mZCQfz1DxAOCaaSg3VJSNVf21kmCk0sI2vd9eA+xLrnZ1S
   BuD8WumcPJk0HPbpRb48sz1CzguWr2LrYM0/xZPEr8GhHIsibXptaHsrI
   PrdWo5xzRnBw952Ff3JNc/3wy1ANhjzQyPHl0U8qZdLH5wFIhhxkDiBGu
   rQCesrXMoy7eXEDyR3jv92vIuESq8PN6Uu0VqPO1oNGhb+oLkbt6Tt0uD
   Ww4LYizk4RGWavt6PIWf1DO9saMEh6PUdPctFc/nCjbjWAkZsAIu0xCoe
   g==;
X-CSE-ConnectionGUID: 6iyp5xYFRyeT8Zz1GcNxOQ==
X-CSE-MsgGUID: CuPAp7U3SxankjW1qprTQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5662017"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5662017"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 01:33:21 -0800
X-CSE-ConnectionGUID: aJeLy0pqRa2m5NnGivCIkA==
X-CSE-MsgGUID: 5Gj53rdORE+7piMl6KkPvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15413603"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 08 Dec 2026 01:33:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xarZU-000000005qE-1mis;
	Tue, 08 Dec 2026 09:33:16 +0000
Date: Tue, 08 Dec 2026 10:32:36 +0100
From: kernel test robot <lkp@intel.com>
To: Sven Peter <sven@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/270-thunderbolt 17/18]
 drivers/thunderbolt/apple.c:809:22: warning: declaration of 'struct
 typec_thunderbolt_switch_data' will not be visible outside of this function
Message-ID: <20261208102455.x4ufRy8x-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/270-thunderbolt
head:   ca075c627e0fa830154fa90215f561cb783a165d
commit: d02d44ad183351c9c8fea9f10e98bfa870b48787 [17/18] thunderbolt: Add Apple Silicon support
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261208/20261208102455.x4ufRy8x-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208102455.x4ufRy8x-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208102455.x4ufRy8x-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/thunderbolt/apple.c:809:22: warning: declaration of 'struct typec_thunderbolt_switch_data' will not be visible outside of this function [-Wvisibility]
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:811:27: error: call to undeclared function 'typec_thunderbolt_switch_get_drvdata'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                                  ^
   drivers/thunderbolt/apple.c:811:27: note: did you mean 'typec_switch_get_drvdata'?
   include/linux/usb/typec_mux.h:41:7: note: 'typec_switch_get_drvdata' declared here
      41 | void *typec_switch_get_drvdata(struct typec_switch_dev *sw);
         |       ^
   drivers/thunderbolt/apple.c:811:20: error: incompatible integer to pointer conversion initializing 'struct apple_cio *' with an expression of type 'int' [-Wint-conversion]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                           ^      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:815:50: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     815 |         dev_dbg(acio->dev, "set cable state: %d\n", data->state);
         |                                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:817:14: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     817 |         switch (data->state) {
         |                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:818:7: error: use of undeclared identifier 'TYPEC_THUNDERBOLT_SWITCH_OFF'
     818 |         case TYPEC_THUNDERBOLT_SWITCH_OFF:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:821:7: error: use of undeclared identifier 'TYPEC_THUNDERBOLT_SWITCH_TBT'
     821 |         case TYPEC_THUNDERBOLT_SWITCH_TBT:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:824:11: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     824 |                 if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
         |                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:826:14: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     826 |                         if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
         |                               ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:832:27: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:832:27: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:832:27: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:834:11: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     834 |                 if (data->orientation == TYPEC_ORIENTATION_REVERSE)
         |                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:838:8: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     838 |                         data->tbt.cable_mode, data->tbt.device_mode,
         |                         ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:838:30: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     838 |                         data->tbt.cable_mode, data->tbt.device_mode,
         |                                               ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:839:8: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     839 |                         data->tbt.enter_vdo, data->orientation,
         |                         ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'


vim +809 drivers/thunderbolt/apple.c

   795	
   796	/**
   797	 * apple_cio_tbt_switch_set - Handle a USB4/Thunderbolt cable transition
   798	 * @sw: USB4/Thunderbolt switch
   799	 * @data: New cable state and negotiated cable details
   800	 *
   801	 * Translate the cable details into the Apple host-router representation and
   802	 * synchronously power ACIO up or down. The Type-C PD driver must configure
   803	 * the PHY before an active transition and must request the inactive state
   804	 * before shutting the PHY down.
   805	 *
   806	 * Return: 0 on success or a negative error code on failure.
   807	 */
   808	static int apple_cio_tbt_switch_set(struct typec_thunderbolt_switch_dev *sw,
 > 809					    const struct typec_thunderbolt_switch_data *data)
   810	{
   811		struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
   812	
   813		guard(mutex)(&acio->lock);
   814	
   815		dev_dbg(acio->dev, "set cable state: %d\n", data->state);
   816	
   817		switch (data->state) {
   818		case TYPEC_THUNDERBOLT_SWITCH_OFF:
   819			acio->target_cable_info = 0;
   820			break;
   821		case TYPEC_THUNDERBOLT_SWITCH_TBT:
   822			acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
   823			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_TBT2_3;
   824			if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
   825				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
   826				if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
   827					acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_BIDIR_LSRX;
   828			}
   829			/* bit 16 of the Device Discover Mode VDO is 1 for a legacy TBT2 adapter */
   830			if (TBT_ADAPTER(data->tbt.device_mode))
   831				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_LEGACY_ADAPTER;
   832			if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
   833				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
   834			if (data->orientation == TYPEC_ORIENTATION_REVERSE)
   835				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
   836			dev_dbg(acio->dev,
   837				"TBT cable: cable_mode 0x%x, device_mode 0x%x, enter_vdo 0x%x, orientation %d -> cable info 0x%x\n",
   838				data->tbt.cable_mode, data->tbt.device_mode,
   839				data->tbt.enter_vdo, data->orientation,
   840				acio->target_cable_info);
   841			break;
   842		case TYPEC_THUNDERBOLT_SWITCH_USB4:
   843			acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
   844			if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
   845				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
   846			if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
   847				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
   848			if (data->orientation == TYPEC_ORIENTATION_REVERSE)
   849				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
   850			dev_dbg(acio->dev, "USB4 cable: eudo 0x%x, orientation %d -> cable info 0x%x\n",
   851				data->usb4.eudo, data->orientation, acio->target_cable_info);
   852			break;
   853		}
   854	
   855		if (acio->target_cable_info == acio->current_cable_info)
   856			return 0;
   857	
   858		/*
   859		 * Transitions between different cables without a shutdown inbetween are invalid and can
   860		 * only happen when there's a bug inside the Type-C PD driver. If we tried such a
   861		 * transition, ACIO would crash and then trigger some watchdog that would reset the entire
   862		 * SoC a few seconds later. Shutting down instead only makes the connected device not work
   863		 * but we should be able to recover once the next cable is plugged in.
   864		 */
   865		if (acio->current_cable_info && acio->target_cable_info) {
   866			dev_err(acio->dev,
   867				"Invalid cable transition from 0x%x to 0x%x, shutting down instead\n",
   868				acio->current_cable_info, acio->target_cable_info);
   869			acio->target_cable_info = 0;
   870		}
   871	
   872		/*
   873		 * Bring up or power down the ACIO complex
   874		 * current_cable_info will be updated in the start/stop functions
   875		 */
   876		if (acio->target_cable_info)
   877			return apple_cio_start(acio);
   878	
   879		apple_cio_stop(acio);
   880		return 0;
   881	}
   882	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

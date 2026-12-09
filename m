Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838716;
	b=xIT7U7b9VWrj7lntY3k23eumGP9nKof5J0G4hOby+hgaylN6PtpUAVcMrQS7DQtAl5Ff
	 ovpFxV8xH+nxZZJ3hhb3nEo+M0D5jWQ2lOjymbGGyIuXFCi53vQ4bHhBHFlPA7Sinxuj/
	 YyMyHcC0j0wRyJV2PseK7SxuQVuiaiUTKLQK0J4E0MmjMYTsMvGrui8rn3OaXPVzuA2df
	 xcsGuvaIdYXVCkSCkwI/d8nHGD+kVNEm6ocSLoPevFaLyatxKr33XKq7fjdsecC25ju1H
	 +A9kSa+5GjtkkINHfiVuCOQ0hUS3T8v2KnMIqZZtknzG/fBI5himESajpe9T3kWetAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838716;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4zaGyCxf7rJ8PZIk2hzgWm3V+xc/jZXhUrGPRq4sXg4=;
	b=5MR8nyoCoh5Adcf8kpGy27xMa1h55WzBnbwB0Jh3IvOdtEv3bVS3C/lPeN7SPOUAU1bs
	 ZO5vwHLzDF77FEQ9fCRrdbHG/NuXeQ1E4qL63YpyQKFkTaIe/1W8kqOSf0lMzNfPwR5HJ
	 bqbCILmM9FUQAH+1swI+lOgsmpLpt8PmV1fu2yvfeIuXVegxUSFADJv9vX/s2j+XSYW/A
	 e3VzecdTX0VFqmwgzWBctXnj4F0zEEXaBstZeolq8fsHwVee6T9qA5ROFa3B2YrZO5vqj
	 Q5mOB6ygTbk7dC+qr52S1/SodWbAHYlEEBsLB1JnMhiNyOSDAWe4eX7GptaZMVuiEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HWwHkgPr;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375E0606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 17:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HWwHkgPr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796838716; x=1828374716;
  h=date:from:to:cc:subject:message-id;
  bh=4zaGyCxf7rJ8PZIk2hzgWm3V+xc/jZXhUrGPRq4sXg4=;
  b=HWwHkgPrvFL10+gyqJ54sbsJ+QrRlb/xNAUAvt7Y3n6RQfVdscltb2zN
   JJKZtbBC+c2kmksCB/TsTTvXkwQr9d0mor/kZyMr/OravgtpGooTBQwdk
   dL2uG4AVaLmJE34qSMZsE02b8wUdUYr9CYiRpA4cIJI2F0GZo0zkRQUQZ
   AUD0QjXQlsC45eunzESdofk6ryFlByLpDq3g292JwAa0l9qQ8sQO7jPZD
   JZWoh1pi8Npo7ljbuE1LsOccRVyW5MaA2ujBjgZ9kdeQBFZOkSm7Cayj7
   hAixkp5i3ycLeWW9jKk+3NDvlSevB7FugrgOqpJPfB7HSACEPVAtb0qw5
   Q==;
X-CSE-ConnectionGUID: rBUzpeSdTb2+P2DeMl4W2w==
X-CSE-MsgGUID: 4nOL27S2RMSJ4i6UDaVCkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5712683"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5712683"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:51:56 -0800
X-CSE-ConnectionGUID: k0g9lp45T/epcuYAcnXv1Q==
X-CSE-MsgGUID: +POv7NR+R9uMZeZIrp5Q1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15233018"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 09 Dec 2026 09:51:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbLpY-000000001It-2GUo;
	Wed, 09 Dec 2026 17:51:52 +0000
Date: Wed, 09 Dec 2026 18:50:56 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 1/1] Warning:
 arch/arm64/gunyah/timer.c:24 static struct { u32 mult; u32 shift; }
 gunyah_timer_scale; error: Cannot parse struct or union!
Message-ID: <20261209184454.bCB2H55T-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   18c1286ff8d883a9ea654489bbae583bbf7fb347
commit: 5ff83cba75f0887ebdcab6fef427b317dc681c4f [1/1] ANDROID: gunyah: vcpu: handle EXPECTS_WAKEUP_OR_TIMEOUT vcpu_run state
config: arm64-randconfig-2000-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209184454.bCB2H55T-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209184454.bCB2H55T-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209184454.bCB2H55T-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: arch/arm64/gunyah/timer.c:24 static struct { u32 mult; u32 shift; } gunyah_timer_scale; error: Cannot parse struct or union!

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for XFRM_OFFLOAD
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_XFRM_OFFLOAD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=n] && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_INTEL_NHLT
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y] && ACPI [=y]
   WARNING: unmet direct dependencies detected for NET_DEVLINK
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=n] && WIRELESS [=n] && PROC_FS [=y] && WEXT_CORE [=y]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for DIMLIB
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PRIV
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for HVC_DRIVER
   Depends on [n]: TTY [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WIRELESS_EXT
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WEXT_CORE
   Depends on [n]: NET [=n] && WIRELESS [=n] && (CFG80211_WEXT [=n] || WIRELESS_EXT [=y])
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for SND_COMPRESS_ACCEL
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for PAGE_POOL
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

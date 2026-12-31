Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687792;
	b=Z9d5CO+DNG2RC0O7qbaG+W3C4iaJqmFHxcCEwCtC5IwT+5HuBFh+8VtIdl/92/5EWRR0
	 Eoi3aT6C7jvhNzbOpa/mE9v+rM8B5cDeeJtGlg4QjTD3fawPe0VY7+OtKaCKod3pE8NMb
	 IMbyb75aXQ03LaJ14V01H/2DQSt9qycqszSkk7WdO2zYkTt9biWZSnwwg+v1+AaqkUHTg
	 waVSOMllG/sF/l2wKhtB5G3wnbpF49g3YzbmzhNwXQQOlO6l6LyMxYaXQbPPpVCujSoV6
	 r60bn2wFcTEAgfufCUQl17N4F0ESiJa2gXCk91l1bLJAXH+1kuzpRiLwKm4L13Xk8cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687792;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eDlLWq5DshWdZrSYB0fHdGMubxvrlpukOGFVoR37NIk=;
	b=0rhc2xBzEAjMtZ9EDHYMGWwXCDXYhY+WazcWyJ55x+nrslKfy21HJrd+L8MUJwcEht53
	 8WlSWjdVFsn/RCqVQsu9QrtEZXu62ieloSrLm2FAZbGZQX8Y9YWLYSDGEGjXtxC1eR4xK
	 po8ixfEesns0J84NxKfOo7QQAhfRrnrK+HGzimSG4WyptbLD424O8D+ATormYcN1icj/M
	 LWdkMHh2XKAqiHuCTe8422ubFoiG/A7XQF5LYTvk1EKm6TB7K66kQyV74AIW134X1V3WO
	 jMuAAXsjCZJ38Jyez/09ESC7fr2Mm1z0LaltQboObqDKe5jNmQ/7CsZ+1gwTmAUVChw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ebZbt7dh;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C890E606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 03:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C890E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ebZbt7dh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687792; x=1830223792;
  h=date:from:to:cc:subject:message-id;
  bh=eDlLWq5DshWdZrSYB0fHdGMubxvrlpukOGFVoR37NIk=;
  b=ebZbt7dhtjTWtTnM+iD//l2dR5xHazwgh168DDC3cCEzd/mBKCpIUGh4
   D531bKW4ev57XbBUHr8+YpDo8RBLzcBj9CiFru/ohRz5+NmggSZQXr3S6
   oy1OSTD/tR9Mb1lINH5NJgSNCQrjrv2SdECplb1/LmdEXlZZwA1coRrzF
   9Ey952YiCGQeX8J7pJ/uO11NmO9unj8NW8h6JKvVdLJWvkxreorRAH3Sj
   4131Imbxd2iKsnJdGDdFUFaf01E3GMJHTld/Bl/Qk+vZsvC0xVcBRqHF2
   FqwGRCCzE/dTqzFxbWbPZ6QYuOCFku4OcHw8dyABUXMeIDhUQl5yipzUq
   Q==;
X-CSE-ConnectionGUID: eBX2RkhPTBO+CwxHIQ+zeg==
X-CSE-MsgGUID: rhbmmE1eT46LS1nuuahj1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522603"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522603"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:29:51 -0800
X-CSE-ConnectionGUID: W8Z42+2uQYuU+SroG9rRaA==
X-CSE-MsgGUID: 0GmgbfIUTsW4+Lo+eoOQuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153405"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 30 Dec 2026 19:29:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj6rM-000000000FP-0SiD;
	Thu, 31 Dec 2026 03:29:48 +0000
Date: Thu, 31 Dec 2026 04:29:44 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1] kismet: WARNING: unmet direct
 dependencies detected for NETFILTER_FAMILY_BRIDGE when selected by
 GKI_HIDDEN_NET_CONFIGS
Message-ID: <20261231042102.pa9oQvbE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   55c4cdd7af47e3f623de3de344a4600651348277
commit: bc4d82ee40515f0c770b28d0dc4fa532a2b1850e ANDROID: KMI workaround for CONFIG_NETFILTER_FAMILY_BRIDGE
date:   3 years ago
config: arm64-kismet-CONFIG_NETFILTER_FAMILY_BRIDGE-CONFIG_GKI_HIDDEN_NET_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261231/20261231042102.pa9oQvbE-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261231/20261231042102.pa9oQvbE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231042102.pa9oQvbE-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for NETFILTER_FAMILY_BRIDGE when selected by GKI_HIDDEN_NET_CONFIGS
   WARNING: unmet direct dependencies detected for NETFILTER_FAMILY_BRIDGE
     Depends on [n]: NET [=n] && INET [=n] && NETFILTER [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_JACK
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_VMASTER
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
     Depends on [n]: SOUND [=n] && !UML && SND [=n] && SND_JACK [=y]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for PAGE_POOL
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_INTEL_NHLT
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y] && ACPI [=y]
   
   WARNING: unmet direct dependencies detected for NET_DEVLINK
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

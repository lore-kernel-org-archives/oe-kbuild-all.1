Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353337;
	b=RxDV2SdtmxzlN+247+57v238DhZ/Pp7mRfjix9dW+fwRoEabbbxfsLCHFwd1AH3b5wgA
	 3LolM1RJLvGlg7aAM/cfzgqaOQaKfGayMDlYbaaHzo99UHe7CXxc1nyeN5w/Fo/LEY2Mx
	 p8TCBLeWYhuTROzV+KcZl5x9szZ/fP8DlrZ6UNsNdTXEP/2D2e27vKSv+Mps4M+C2CbP+
	 Y/jUUg25WlOgv9j8MgVhNKFXFBJTfSUG5BJ3Aiz4JDwSWDEV6C1UiaPW4BMYV8PMjHCVt
	 tD4+FznID9dunqKIbMjxYYFzm0SL0am2JN6Tfs4qI4Xir3+0QVtq5ct0WYHOsLLSO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353337;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xYoIt2HaKJEjN3Q7b1dgG1POW3O/tOcRgNAdCNDdn68=;
	b=UjClSlbsEmJxvEr1J15d/aM3RAD/me/kYOrgL60JmR0Dr3IBB82ME/NGSuOHkg3h9Mkv
	 3y6eJ8VB239mN50zHiteOunkFReCFV5CNh7rFL4VeVHxvyXjwTuje8kPJn2tRXz3DH+v4
	 NaD4gmZ3C0Od2tQY7V37RO1VMZoNpJjVBf1+mezHHMIc5dFEmpmGQ8VYgTHinG2Co7y9N
	 EIrMa2/RnJyWatf6m995CmPQ8Edg6B8L/Klt21hyAzl+09JznisvPM2vJoiczvl3yy6Z0
	 a/H/w7SjbAmKDXg+uLig8HtFI1mh9kRG3OV9fnSCpAe0ynvvO0T64HZk9MFdfw70ByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QKBoRTwU;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCABD606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 16:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCABD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QKBoRTwU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797353337; x=1828889337;
  h=date:from:to:cc:subject:message-id;
  bh=xYoIt2HaKJEjN3Q7b1dgG1POW3O/tOcRgNAdCNDdn68=;
  b=QKBoRTwUUSRz615YCg8AtYSiDoBZKMmvhYpBwzIIg3WBhFahqMiNLJas
   nXyLR/JKKfBh43InZKS4aIWonkSFd4pdzovYwPv+xE7aa4owHCkR89PDQ
   0ae5hwQYOw9eIqldy8JAp4ykZUJBfevyhzIk4+zGc5NHU1bdVKukC6nDd
   H0zmWKdjfHdIZYulrsdmJ5fpfGTSakXb8N0aRjcA43W2KPrtWJCOyyHbB
   wrnlBTvE7CejVa+XeCbLle1rcPoRpHS8y7iUFlPTOk66ipXTADLAlAM6X
   m3szyiQE7hXPGNr1vDld0US7wsx+pT7QZmjHRcq6CY0v7/IZs/qexs8/s
   A==;
X-CSE-ConnectionGUID: wq/kXhp0SoCHhHxmHJVLiQ==
X-CSE-MsgGUID: 8XoOnCk3TYe0YI9T28vjww==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6408627"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6408627"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:48:07 -0800
X-CSE-ConnectionGUID: HDZc/AYaSBa1M2PKNIIRyQ==
X-CSE-MsgGUID: ac0eM7fjTOumMuCIRYpWrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16964031"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 08:47:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdVgw-000000003Ln-0HYJ;
	Tue, 15 Dec 2026 16:47:54 +0000
Date: Tue, 15 Dec 2026 17:47:37 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 14990/20828]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261215174534.3IBVDP6c-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   18bc3012f24ca15c0650f707cbaf55e49d3d64f8
commit: ce5f31b375c1471070a046b8c90ed702da6aa2e0 [14990/20828] ARM: dts: aspeed: Add Intel JNCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215174534.3IBVDP6c-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215174534.3IBVDP6c-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215174534.3IBVDP6c-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

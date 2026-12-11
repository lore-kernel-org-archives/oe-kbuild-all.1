Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996960;
	b=LLizkWGUjk5MODkAg5UjumoVFhukstUWguPmJonM6tlRz8RNZFyPDdH7X2k34d1ZPptb
	 Nuwz5KVNtA0BYF1erEq6d6xLP0Rw9NmD0YZrzmrciR8UFLoM1dO6zOpvsfVY7mjcr/7L3
	 LKxj5D3v8pumsQroNXhEX9N+OWT3D9kDolUyQ/MMOrBsNg66FDE4mwCOZS6oIDzi5Ji93
	 rmKxpN7jpmMSxO1JyR4V+WpeWGiJwdcJZJJHjiZ1DgBQCgcR8EmlPqftir1eqySLY8OFC
	 6GTKsOJFRFwaykVS6s2aPNFIYD5g5Ej3Mpzc2aVtd+DZym6TI9Qlyj3MTbWLTDmI3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xR+39GdugT+FJ0qzrRxJChw2mkCzvPCSQ0hFp0lke4s=;
	b=rjmHhRtG9C0/7BChhco9dVE1/C36i7/+G1EaGuEPKItd9fc8iS+8Chp9kINnTE7TGwml
	 XMviqZgMU1LVA+5pOyF+wz77mmw032rpA3efx9dM0wEcwxsrupvxUtSuOjOOIO6dQDMh4
	 er8jogxYQfN+GBh5nddsjyJivCD046+Q3btxpxvfHoaDRRGpuytRgzhaU1ge3Do+4DTwQ
	 qt0F/Yy4SpR9VJk3ivWTDPjkAnGg9KIvpkrUFedWighYbLrRvR30fTNiphhuLW0Wbj7Ih
	 msXLtSf7QgmVET1ZAPp9gNxFvQTwAipumt5CetYsvJROZLJG8hoyqnPsFTNT387crPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkAugSzj;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88074606A32E
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 13:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88074606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkAugSzj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796996959; x=1828532959;
  h=date:from:to:cc:subject:message-id;
  bh=xR+39GdugT+FJ0qzrRxJChw2mkCzvPCSQ0hFp0lke4s=;
  b=OkAugSzjNl1pcNkQbeWhwJ2tTnTIx3fb/icR+C2pNQ6+fhvcGCDXeidT
   cAAMpUwKBzS7YWOxENU8hTIvmBW2hlt+09TiknnjGzEzyVOEASAgRSlmj
   yqBONJoDV1/NsvxSYslsmZ8QGoXmeQML253S6ddTFFNsjATqk8mWSsROM
   1O5h+MYj8nx9KnWP2PqgoBnJ/qv3SWRxewK7+dufYsGLtDE9mHy27qjDe
   9znaG7sK52WuYpDMAJkp+gKbigfueQa7Z8xuy58hnl4mN9h3CVHjW8JjA
   dUvl4qs3ZSk1ncazpnFbkZcrst2DOGu37YXUFL20JjmHrK3q1kWjFUQB/
   Q==;
X-CSE-ConnectionGUID: XMEvJdiYRnuNnKDYPRjp5A==
X-CSE-MsgGUID: DYY9vTOrRpWnGVZ9St8Nuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5966631"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5966631"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:49:18 -0800
X-CSE-ConnectionGUID: zqDR2yArS5ykjs2vNQWzEQ==
X-CSE-MsgGUID: BbJzW+SISUacVjGVE3YuVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7366047"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 11 Dec 2026 05:49:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc0zq-000000001uv-2e6u;
	Fri, 11 Dec 2026 13:49:14 +0000
Date: Fri, 11 Dec 2026 14:49:11 +0100
From: kernel test robot <lkp@intel.com>
To: Jacky Huang <jackyhuang@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>
Subject: [linux-next:master 15683/19707]
 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261211144605.vsWHDX49-lkp@intel.com>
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
head:   0caf783ff13f7742f816097f9beab830026a5983
commit: 5c1bd2210d9b1f1f736fe7a5aa3d0dc408a78883 [15683/19707] ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211144605.vsWHDX49-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211144605.vsWHDX49-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211144605.vsWHDX49-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955059;
	b=Iy1gC3yu66Kiih/9cZGHlX5AS9XvlinYuQ1tKkWykKZLNm3KUAMOySmpKjMDTwLKuH4g
	 UEdBs75gLVz1n490SxyUUemffIMCkST8p0QO8/jDrlO2KpXjnSVxOzof2qElFMU7yfI+Z
	 /4nmxQEO8cOlzlX2/1TaMgef/F2oXK/4fixrDWrjKzmPyzMx4PBSMc+CYzTYkEks2LFio
	 TNV0XKDG1C0GjYubT/0DOr2RYrM0FNjz5cLqKeaGgx3Iy4IzcHH0O9cDeGVTp56RltKeM
	 vA+Gl+LoGtGgX6EpHy87kbIZXHEO3gba8b5Vw7uwI8Rn1ZfwCvy1pgcutiuoQ/a0HxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955059;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/H26LnAKaPCAkrV8MeHmgc0Z9JWDCbuLph0vCGrygQQ=;
	b=AksBxjNscBPsSBvTrHpj/4RpAMsMwch1FvTJE19FKCfM6tAqybrodnGGfSgb2xg+50Hw
	 uPgUR9gKqRfV3OS3B0JaRW2FD3Z5qCigpCEdVqtiImQ3aSvN9tcUrhGM4ECdCrL1eW/sP
	 Owb/nAORz5BFOSPAbH/Kyw+Pg92QG/8kqRJOsl3ZUCt71RlGGC6DgWtlNq2vn2/lugLtt
	 H+DygQsAVIsaaS9jUxzHmy85SDH7ple3ISmsR+wk+ZTbQ9haGU7HFQr6c7c5/zhzK6JSw
	 y7uGStzQG4dcwKetDB91fMaT4m5nvK6i3D6aEahWMdm9BDMW5kWatTH6fegNmBLUa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jQYwqfbO;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8375606A325
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 12:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8375606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jQYwqfbO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795955059; x=1827491059;
  h=date:from:to:cc:subject:message-id;
  bh=wdvVPDLn47MwyhxdOE6Kt2fIG5cDcG7R5cwFQJLTgQ0=;
  b=jQYwqfbO5yfSRE2GgKhUdhXL9b8lMn8/AQMj1JD1pYExQp4oh/awl+He
   EL0ndEdHKRUr1MzX4v0tgGe3BviFOqHfLCQwZscNrLlc0Is7pyEaBlglL
   T1U8oxvFLdIgCJC1VObPaY4vxUI9RKvUHfQTNawkJeQ1bKwtQIl31WuLC
   XUOZ1YcS3mIQD5tHewckjpAIVaTx4/nBGcY6R+FNP2P6WiefZBOzYAD7t
   mEdlyePTNA86iRrjAIoFHSnY73YRLgec0QvenFw3TcI5/4z0tBtYS6pFU
   vH5zZOOCtMlMWyOe8jK4WHNA5vqRVgxt2bvqot5sENfLtUL9x13mEJQeS
   A==;
X-CSE-ConnectionGUID: 5he/YmYSSKark7TXMEwQoA==
X-CSE-MsgGUID: aG1X89CSRgqnrx3x8MgDPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4754683"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4754683"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 04:24:18 -0800
X-CSE-ConnectionGUID: mlim0vtiTze9Ji4Glp5wRQ==
X-CSE-MsgGUID: YFZt0aVtQJKbSuuLqjGKIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4242539"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 29 Nov 2026 04:24:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXdx0-0000000013e-3QHa;
	Sun, 29 Nov 2026 12:24:14 +0000
Date: Sun, 29 Nov 2026 13:23:28 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 166/249] memcontrol.c:undefined
 reference to `bpf_memcg_high_policy'
Message-ID: <20261129131422.P2CP3LI1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   6b721024b59ae84266e5c2b29fd390ba4fa9c362
commit: 3e016ddbafeaf29b30351e39c4918de15f176da6 [166/249] memcg_ext: allow BPF to defer memory.high enforcement
config: openrisc-randconfig-2002-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129131422.P2CP3LI1-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129131422.P2CP3LI1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129131422.P2CP3LI1-lkp@intel.com/

Note: the kkdwivedi/reclaim-ext HEAD 6b721024b59ae84266e5c2b29fd390ba4fa9c362 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   or1k-linux-ld: mm/memcontrol.o: in function `try_charge_memcg':
>> memcontrol.c:(.text+0xde7c): undefined reference to `bpf_memcg_high_policy'
>> memcontrol.c:(.text+0xde7c): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `bpf_memcg_high_policy'
   `.exit.text' referenced in section `__jump_table' of fs/fuse/inode.o: defined in discarded section `.exit.text' of fs/fuse/inode.o
   `.exit.text' referenced in section `__jump_table' of fs/fuse/inode.o: defined in discarded section `.exit.text' of fs/fuse/inode.o
   `.exit.text' referenced in section `__jump_table' of lib/test_dynamic_debug.o: defined in discarded section `.exit.text' of lib/test_dynamic_debug.o
   `.exit.text' referenced in section `__jump_table' of lib/test_dynamic_debug.o: defined in discarded section `.exit.text' of lib/test_dynamic_debug.o

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

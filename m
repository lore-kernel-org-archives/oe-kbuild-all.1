Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955060;
	b=FK1SiplQMiTHiMuZ/ENhbMik81yzmo+yCGCMpVrqxQBGRsgi3DLfNzpfchsF9d7ZxwxF
	 5qLcb4ScO919aW80UEmnU1tQIM8MG6pBgU3r6uXjE+wgQFsBo7Fg5sUTTeQPDKAbZm8UO
	 lfbj8clJ+aQkzyukAv1+vkWUioiWHX41CbjLHvgsjWcrct57i4ZiS5+fPmTXcsB+KwLb9
	 64y+ZKxvCD2/iOBSr4clPAlIV2i2NVJq5naw9ZPTcy6+Hbl4Gwq/Udji2DVs5nbaHYIXg
	 S518U5TUYfopuUk9uTURV3zAn5zrDm3qyJ0W2w+hOR7r/ff+PyoaNsS/o/HIKkAUAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9nn7CS/6g59WtkhEvCfm4b+SGcJaDCXKN89y80O+JJw=;
	b=PE2qwa12dxYHVf8GEG/lqTEsgiV1ZMupeFygsHtZsEmtX/C/iKE1h5Z/JBAEimr0BWlm
	 jNnL0u0khH3shZ2yBna/B0QD9M+cjwx9/Q/AKD8ePzNrOdV6BC6ZDIO3C9rlDfz+IWjoc
	 sIHyUNbeTfAco6/QK8TT+IZUdGZDqkyKDbmrXbIDwOVoDN4QvwGwSVbgUADhHWLLHUR6j
	 U2k2ktNgb7CVy5V7pe3P8ESCcbNP2mZU7xpZbm6DZeu7YhqOyAvqUIwOhISUJYxWFEW2V
	 SsnLEAwJrB4k7NqK+NE7jXDLMEN0Vr/MnJLaAXad/1IhF9c+re/cyVSg5L7tCXsEMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4G6bgpK;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87EB606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 12:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87EB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4G6bgpK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795955060; x=1827491060;
  h=date:from:to:cc:subject:message-id;
  bh=CcXMmojmIsxdBBqQhgvYTw8or59xPqi0eNVU5XmRdrM=;
  b=V4G6bgpKPZoTkygaGD6UyM/Zfi+d/lA4ZGMttof0shgiX5G7WkM7n5+l
   TYEQEM6Z+9al+rBFGfy2uyMDXMzhm+/Lzo2el7CYlBPVCPckdvG8vwm/Q
   brLxppba/vGbintje5yyoEZxrnFSma/WcZANp57FUy139bjrAVh+50XG+
   6tJhmKmzqMyQF+CYUOcjqSsIapbwri1XtH8AjhRKqagQ3gUd48QsSRqGX
   DWK/JcBRRkJHmTe5202ZsMahqZ4eDy+Xh4obQw+CQ+01pxVQJZC7vkA2U
   40p1uUMgXHWOKyCj3Lh/0+Y+FGbwggGwPqrDukgCqF1O41WBxIFLj4p8m
   Q==;
X-CSE-ConnectionGUID: O4ruiUKgQqWWhi4Nx0X0Eg==
X-CSE-MsgGUID: uBymvk0hSbWID0iUD/oSXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4754686"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4754686"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 04:24:18 -0800
X-CSE-ConnectionGUID: TzOzzEUXRqqMgG3HTUVqkw==
X-CSE-MsgGUID: hsXcjXkbQpW338OrnRldsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4242537"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 29 Nov 2026 04:24:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXdx0-0000000013c-3Cuu;
	Sun, 29 Nov 2026 12:24:14 +0000
Date: Sun, 29 Nov 2026 13:23:29 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 166/249] ld.lld: error: undefined
 symbol: bpf_memcg_high_policy
Message-ID: <20261129131800.cE4W2Ra4-lkp@intel.com>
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
config: riscv-randconfig-2200-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129131800.cE4W2Ra4-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129131800.cE4W2Ra4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129131800.cE4W2Ra4-lkp@intel.com/

Note: the kkdwivedi/reclaim-ext HEAD 6b721024b59ae84266e5c2b29fd390ba4fa9c362 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: bpf_memcg_high_policy
   >>> referenced by memcontrol.c:1864 (mm/memcontrol.c:1864)
   >>>               mm/memcontrol.o:(try_charge_memcg) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

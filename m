Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255556;
	b=ZRj6DwQp9ebdDYCybt5ZGzHznfeU9jjwV7OYS5K4J6riBDA+uYu0HzTN83zZu4dA3ncQ
	 PjSTSA1MVKo9nRlsqYVLh8IdUlgbEEdn1c2QzOnpwW4ckPfif0U6ZZ3j0Yolt71Y2grlH
	 icO8F7VVQQcuWvzBgfSFKQCxzdzEl+6vydqpZR9sdz1vvI3KwNUAkQZYyZEUVlZGOQAIZ
	 s3hmT65SPkjKU1hefmcWzhY112rIiExR+CTtJ9cnJHMneEdlUBLbFAfFDeNXyFkzVh/d4
	 EY9w5OXPW6XCpspT6i5CDmoxVjJmkzXLB1lCxUWfnHWNLag6KK5AKon3dTvgp9YdA1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255556;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7P5lIZWdEsgeUzH4lRwOkzcF/PTulALAZ7/TvvG+i4Q=;
	b=yOpTK1lxffSGpfS7jMInzHBMiIB0JxhvjFGSX1dOmRVuzJ24O+jn1PFO31ZpaN1KHzok
	 JgOE1nmYMrUsHKv5G9yRzuUpHEawYQBpyn44rtkscW1T5a4UA0FOcpNeSfR/oW+JkSz+B
	 0bdmmkiwhTNRzJ8xiXvA1KuN6qUFGqDBE36Fp2krDT8joNPzHQUjh93MqbEzeSgw/ONtu
	 tcebltiVOBCDHP75iIRkTsd7hYG7f3zFHOa8ZbrmIQiXPQosF5Rge7LUZX0Dc5WBHjYPG
	 Ph3xDfcMAcq9LizPCC9iJmcJ+5bSIpm4SQWaHwbaGtS90VSjvDfcBZ3i31vdYmwzSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZsA1QbNK;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88145606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 23:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88145606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZsA1QbNK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796255556; x=1827791556;
  h=date:from:to:cc:subject:message-id;
  bh=7P5lIZWdEsgeUzH4lRwOkzcF/PTulALAZ7/TvvG+i4Q=;
  b=ZsA1QbNKC1IoEtLUheI/ODd773bDVBsoy+L79zN+5s4aDTY+gAiosE71
   TNeCbXhylMNYwQpec5zfsZs/e+3K0/xzwhIUtKXuQuc9e8GQLxANtFPf5
   oJnGPRoIA4Dn0WBcV0M229LyGTgiVg+HC/z8UAo+WG+Gudyu2Zrkn5YGS
   XAMPXKRtZ65EB+i1QrW/uOrUI5JAClap3M2j5NXEqB+uMKydto6XTEbyu
   4QZp6fv2mMBMs4wm8Br+6Su850039lySTUmUmG0i4QmqYE68PUrclw/vi
   OBzqcjykqXjARUS+SxtzjUxiDN9WQx61G/ZjO6HLKANOdbC1ECHGIKmvR
   A==;
X-CSE-ConnectionGUID: EGDrDuJRQaiqkQSNHtpp8Q==
X-CSE-MsgGUID: hSGF9bttRD+42BIxe/Yaow==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5204913"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5204913"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:52:36 -0800
X-CSE-ConnectionGUID: ZryR1kILSEKAKJg2fH/Hmg==
X-CSE-MsgGUID: 7e7s84n6T8Giz1uWQbFTrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14046888"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 15:52:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYu7j-000000003JY-2t7S;
	Wed, 02 Dec 2026 23:52:31 +0000
Date: Thu, 03 Dec 2026 00:52:02 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:single-pass-kallsyms 8/8]
 vmlinux.o:(.text.fixup+0x39a): relocation truncated to fit: R_ARM_THM_JUMP24
 against `.text.sized_strscpy'
Message-ID: <20261203004935.3kgk3SKQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   d44ac1c961133ee48e858699c94d13fbee643b76
commit: d44ac1c961133ee48e858699c94d13fbee643b76 [8/8] kallsyms: Generate the tables from vmlinux.o
config: arm-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203004935.3kgk3SKQ-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203004935.3kgk3SKQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203004935.3kgk3SKQ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> vmlinux.o:(.text.fixup+0x39a): relocation truncated to fit: R_ARM_THM_JUMP24 against `.text.sized_strscpy'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

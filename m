Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571168;
	b=VxvByjwcIQ8X9rKOmZ51RPoC4qNlS2W5/lRBNyNkpRFYfSbWW4MuWCeCB9EvPOd2Qrij
	 LXRsR9qLX4+8hWQLD4ONhqWuGo2LhbswsfkD5lHiRQ9kob39ry1Hif7tjZK2oL8gzkRwn
	 9uZSlCeIXl0teARljuMGt+zk5s5ruUPmu1Q2cbobM1WdML37E+TbSxe0gItjTcBn7mbyb
	 uoUKQN1H9X1g5BWhdKnyHKXdmhBvRe9fC2AY+2wNj/+oWeBrvyzP/i97IPjtBtWHfZthR
	 TbbGIMC2atdluBhgprtx52vpiXpj20U7YD58NVbujCIpy+XUNftw0VyiCHrYuB1wb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571168;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=czwKlT9u+G9AdeNx3bbKtJCHUtssB+yR4wDHOgGJ0ng=;
	b=2iQ3CKZErN1Y+72QaLAUvZ1qtp904O/+VdV/4/4iO3dv89A/7o4nnmi2oLr8Dcps1LIL
	 /ReorYMyvY7uD6NQ9AJX7EhodfkfqSkva+yge9W3+xjovIyzRQluBE48iyvIc/tLMi+5n
	 +fJ69gYnJ1IYFSBUFX3v4X93SrAGXBHZUgu81OXAxx44rGAOSvCPgAIFga/IJwdfKTscy
	 UVyLYp4UHFhOt9TqlD5Oi3JUQhE2NAUNC2WllBZtO1GCKhV5lW8rJDRqt7WhoUTDS1add
	 rKQrjVSfh1i4ZiJKd7uXl5K5TiJ8D/kwtUoRxnPnbuDCCilU0UQ9n4qoSg7GR/IU+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PmCRkArE;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5F6606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 19:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PmCRkArE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798571167; x=1830107167;
  h=date:from:to:cc:subject:message-id;
  bh=czwKlT9u+G9AdeNx3bbKtJCHUtssB+yR4wDHOgGJ0ng=;
  b=PmCRkArEmsgyadnUDK7JIFDkD1MMhBwDxafuDZ8AAhJAj6EcurKVEd4M
   Jv3/LsaIl8R2pkCA/67OAcdAki6Jd9rjer1COjOt9xxQUyWsuUi3YzAdg
   VwTZjHWr9VRc6nrAl9Zc16bIN8/aS9HGtQssjs3ubZZ4FYaiOq28e3uBR
   aLqF2cURbRXJCW2wPgKR4oS5g0otHeUwhK/Bj+IxzAHMgcCLby3r9mpRN
   wsip22+LQE01rT7Pyg7ff5mNL0sc0Ob7/QCaSXoFG9n8f7gX3QMunXk0A
   jIHkl7dnRBQYMKqeXylG4dvHSKHu9oEIOfeG6+hmNR4glc3m0a6fLXmGq
   w==;
X-CSE-ConnectionGUID: +9f/4lQ8QaGao0XM1VnU2A==
X-CSE-MsgGUID: SjTYaC4SSiaF0oY0Lx5PTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7642468"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7642468"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:06:06 -0800
X-CSE-ConnectionGUID: N8fPB0mcRgWkReNpxo6QBA==
X-CSE-MsgGUID: IUXeOMUkR5OSDGVQn7LoJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20374376"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Dec 2026 11:06:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xicWJ-000000004Jb-0dJo;
	Tue, 29 Dec 2026 19:06:03 +0000
Date: Tue, 29 Dec 2026 20:05:46 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1-2026-09]
 drivers/staging/media/deprecated/cpia2/cpia2_core.o: warning: objtool:
 cpia2_do_command+0x68c: unreachable instruction
Message-ID: <20261229200157.YUfsIMjd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-6.1-2026-09
head:   43741dc58e1b83bf7b2c6f4b508d26b0c362e80b
commit: 38f17d1fbb5bfb56ca1419e2d06376d57a9396f9 cpu: Re-enable CPU mitigations by default for !X86 architectures
date:   2 years, 8 months ago
config: x86_64-randconfig-r2301-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229200157.YUfsIMjd-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229200157.YUfsIMjd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229200157.YUfsIMjd-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from <built-in>:3:
   In file included from include/linux/compiler_types.h:94:
   include/linux/compiler-clang.h:33:9: warning: '__SANITIZE_ADDRESS__' macro redefined [-Wmacro-redefined]
      33 | #define __SANITIZE_ADDRESS__
         |         ^
   <built-in>:357:9: note: previous definition is here
     357 | #define __SANITIZE_ADDRESS__ 1
         |         ^
   1 warning generated.
>> drivers/staging/media/deprecated/cpia2/cpia2_core.o: warning: objtool: cpia2_do_command+0x68c: unreachable instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

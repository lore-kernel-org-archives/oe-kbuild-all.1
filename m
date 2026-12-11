Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005005;
	b=R6ewaFA0MjTiBRG7KWpbsM1gRHJ5JKcQqPJoxFuXYjwQ0UVWP0Lkq/fAyVCKN2Beq3fh
	 7rhW5P4yyShO+aQUAEhs3heESd9t6PST88wMH5KD9IBhuMO/KNuEq9M4VgbRwSXmu6ySJ
	 5KC+jc3LhNFM77NJgETo/PV99LYqJZiEtLDNTpGiPDfmW7u28NICQY5Jf74cQCGFZkOq+
	 RP8AgVI92VJ1p6AOO1GYCRNZXEaRpMI8uJUiBKLppnBvpG1sS6cDeVThsBHcRhQ99GFkC
	 HmurBhNvW9/PVJFqkzc8ZVqkbik0zuUGHQT+soxoxGOuGw9LI0L6BwMSmcSnDMrdDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005005;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+hsrpSBLHspNXJkvHka/DoouDg6lo4lioz3J2/oeYB8=;
	b=nFgQYN97Az7ILWJIEXkXETbhXqaR1Ba+ZNYNDuD3PwpztgCN3nwlCa4yl92zL0ibR8SD
	 ZXB9mBJh2Wxl3wCM4XaZx8mYPq/4kb1/aQZy9NukzXTOH3QWxeDdxg8wRXn2G3ATriYy9
	 01kNwCm2y6+xuq+60mYvxm1alldR0drdcz1Y4PLZRO3bHh65HvuLzABwqgY3JLJrsrrAw
	 mdWdvn0uOo7OYbic5G6uIaS+plAH4ZR4tK0nkPn7lPrOJl7eszOI8AyknELn2+dslZ5jf
	 u2jsMDE93AijkcfS5kZXd6wtomGwm/YfQov824nlSqd5CDT777tDAudBxKudSfFogKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UG4tjGES;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DCA606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 16:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UG4tjGES
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005005; x=1828541005;
  h=date:from:to:cc:subject:message-id;
  bh=+hsrpSBLHspNXJkvHka/DoouDg6lo4lioz3J2/oeYB8=;
  b=UG4tjGESc2w3SC1jogvBd2kh9t9fBnNV0CtMOy2uE8wmFTAwXFT26meg
   FK1aXIsfLdZuoI23OT0Cla5Ry0dpJoAhs6CosNzD6FYNwfOkAZJf5rMiF
   k1L68yNgv7EKIr5f8j8TLtQJjzHepHau284NVlBnbR/6OXwHU7JhlNkv7
   2k62S8PQnAp6c/DyhvcElfnjf3ZvvRhpluCrZQKp+mP+aV2TU/jaIsbKb
   IODrxwrtt9JWnyvcrGq1X0oaCBvYsSXMMvjKstimTD/XSwZ/mksf30abA
   v6AfMX5Ix5lJCbVTMSqT07ltQJJLZZo/6smu6KOXQXhGVmhIs0dtWUYzq
   g==;
X-CSE-ConnectionGUID: 9qfbQJlTRFCNFO12qYf1eg==
X-CSE-MsgGUID: apg2f6olTmO6wdiVwRs9Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6026251"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6026251"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:03:19 -0800
X-CSE-ConnectionGUID: o7TPd/f2Q1qSdHGMuRWZug==
X-CSE-MsgGUID: djfsF62QTd2u8ccU+hYWzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15665781"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 11 Dec 2026 08:03:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc35X-000000001w7-3352;
	Fri, 11 Dec 2026 16:03:15 +0000
Date: Fri, 11 Dec 2026 17:02:30 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 37/37] WARNING: modpost:
 vmlinux: EXPORT symbol 'inet_sk_get_local_port_range' version generation
 failed, symbol will not be versioned.
Message-ID: <20261211165642.e01igi6Q-lkp@intel.com>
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
head:   f9252fc3fb20efe886544e8048bdcca48dbe16cf
commit: 7c4839e2a53ad0877392babdd862bea8a4f5e89a [37/37] ANDROID: GKI: net: add a vendor hook for INET child socket initialization
config: i386-randconfig-2101-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211165642.e01igi6Q-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211165642.e01igi6Q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211165642.e01igi6Q-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: EXPORT symbol 'inet_sk_get_local_port_range' version generation failed, symbol will not be versioned.
Is 'inet_sk_get_local_port_range' prototyped in <asm/asm-prototypes.h>?
>> WARNING: modpost: vmlinux: EXPORT symbol 'inet_csk_get_port' version generation failed, symbol will not be versioned.
Is 'inet_csk_get_port' prototyped in <asm/asm-prototypes.h>?

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

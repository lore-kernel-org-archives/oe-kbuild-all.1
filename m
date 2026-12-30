Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611950;
	b=PfnV5Komxh0B1I5BXjC2vGVjbOjuNMAySKQVXfBN1MFaKhCSCSSFYPNYEFKDWtm18p1I
	 09S18xnJlOiG7LdS9HA3Y0iaBjLlFef2VoTBgfE01ZS5bXbQlKEWhR0JEkRPOHhg0ULpb
	 B+RMhyTE6l8vdJjEfAPLya29v/6gMhrc4jG1f2+FDrKne3YR7wgdj7QePo4LV/cvJQtKX
	 XmHgUT+wmq10OJT1gKoIJ4jpR66oLklGxJiyC1ntE6cJsu1yx801Ino66SS3f+2K8rPH5
	 r8iT5mfQbQmIIUIkipUN7ErUrziblG6uYXcxdOavax76APs1r7e2cIZ6wLmW0Hu9efA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v+7WVwwqMg8muk2hfEfN4+4p3m5YZvw53xvEviyMtNw=;
	b=mcT/a7LeUDkcROBkyS4oeYImnvbBygUnFAnqBre4EwQBrNB51oY3YR4FSBXR+vOhWCtA
	 romwkTamjTdRiP5pgPJcn4H2rpfzscc3Xtp1mcQr3mSbrhU/NddbpeI7TqtRGD/LRz35e
	 U/8IXBTzArAKHwTxzHr95MH0j6IqvyLg8tplv2b2VfFhv5a8MRkPeUzJEyjTGO2Zxs48p
	 DOZTSpvb218mxQbuZ6XN+NOYTMNpDPSjlAHZdVtXw+dfnrxdCS230H7vI8VI/+5seeujZ
	 +KCzMBbw7iMDMezzAj1GMUvl7YujGVe7HTyUnK25Uo8FJBIwmpKPZcIMRdWmapfu7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmlJiDfz;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8C1606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 06:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmlJiDfz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798611949; x=1830147949;
  h=date:from:to:cc:subject:message-id;
  bh=v+7WVwwqMg8muk2hfEfN4+4p3m5YZvw53xvEviyMtNw=;
  b=mmlJiDfz1RumRZRrOpNbJ6avXhUHZ+CpM0XGljrFeY3E8RXF3i4r/Ax/
   R97AtprW8uCkwB+Jgr7mwNpcdWI9ey92y7X0AX1IAdHeQunTS1J6kHFXP
   h1UoBX+h1Hw7dprDFmIF8vwrLZ6YHGjWIPUQju90iesBJT9vwd2dQj+9O
   e6eHLMPAVxczCoRoh5V/AR/+A3DNdKDMI9pNvbZkslR1CM+z7ndtjJo3E
   VKpaoB7PwTvFgd+5hDWKMzP3U67Avq8kRTzALgPzEuS5VbcSSrCchGuRM
   Vudly+6yZu746O82xfiUlZDu5YYWDvnKgUqyza15S/4PEbTw5lxpQm3rK
   w==;
X-CSE-ConnectionGUID: F21FXj0JR6i8yxZwKQbYWA==
X-CSE-MsgGUID: JuNc2QP2Ts6WEJm1oWHu9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7496672"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7496672"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 22:25:49 -0800
X-CSE-ConnectionGUID: NqJNUPZWTKOi94nUSRiBgw==
X-CSE-MsgGUID: 8o0bhvfUSLO2VtZufzlpqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20481487"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 29 Dec 2026 22:25:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xin84-000000004X7-0Rui;
	Wed, 30 Dec 2026 06:25:44 +0000
Date: Wed, 30 Dec 2026 07:25:19 +0100
From: kernel test robot <lkp@intel.com>
To: Kairui Song <kasong@tencent.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 barry.song@csr.com, "Barry Song (Xiaomi)" <baohua@kernel.org>,
 Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [baohua:kairui_chuanhua_mglru_pagewalk 9/14]
 include/linux/mmzone.h:665:9: error: unknown type name 'pmd_t'; did you mean
 'pgd_t'?
Message-ID: <20261230071539.WVh9EBw9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Kairui,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/baohua/linux.git kairui_chuanhua_mglru_pagewalk
head:   b9dac2e2d5048d892de0bd39278602f181a769ab
commit: dfd38cc94f1a9496d6769b3ab7f9639beda9ce7b [9/14] mm/vmscan: merge MGLRU page table walk into mm/pagewalk.c
config: openrisc-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230071539.WVh9EBw9-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230071539.WVh9EBw9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230071539.WVh9EBw9-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/gfp.h:7,
                    from include/linux/mm.h:8,
                    from include/linux/pid_namespace.h:7,
                    from include/linux/ptrace.h:10,
                    from arch/openrisc/kernel/asm-offsets.c:29:
>> include/linux/mmzone.h:665:9: error: unknown type name 'pmd_t'; did you mean 'pgd_t'?
     665 |         pmd_t *pmd_batch;
         |         ^~~~~
         |         pgd_t
   make[3]: *** [scripts/Makefile.build:198: arch/openrisc/kernel/asm-offsets.s] Error 1 shuffle=2231571982
   make[3]: Target 'prepare' not remade because of errors.
   make[3]: Target 'prepare_checks' not remade because of errors.
   make[2]: *** [Makefile:1414: prepare0] Error 2 shuffle=2231571982
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=2231571982
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=2231571982
   make: Target 'prepare' not remade because of errors.


vim +665 include/linux/mmzone.h

   656	
   657	struct lru_gen_mm_walk {
   658		/* the lruvec under reclaim */
   659		struct lruvec *lruvec;
   660		/* max_seq from lru_gen_folio: can be out of date */
   661		unsigned long seq;
   662		/* the next address within an mm to scan */
   663		unsigned long next_addr;
   664		/* batched PMD entries pending PMD lock */
 > 665		pmd_t *pmd_batch;
   666		unsigned long pmd_first;
   667		DECLARE_BITMAP(pmd_bitmap, MIN_LRU_BATCH);
   668		/* to batch the mm stats */
   669		int mm_stats[NR_MM_STATS];
   670		/* total batched items */
   671		int batched;
   672		int swappiness;
   673		bool force_scan;
   674		/* to batch activated pages */
   675		int nr_activated[ANON_AND_FILE][MAX_NR_ZONES];
   676		/* to batch promoted pages */
   677		int nr_pages[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
   678	};
   679	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

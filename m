Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143233;
	b=Y/uNqXnXwhnDl6ad+K6JTe4Lkru51pf2T6T6TzZlG0gW4U4hDNkEZQ/xcfd6D93CP8fB
	 Q8lHioGvwgZUErZ3yT8SIP3v0Djxcl5PILNBD3v8h9/+iLmLhTVvU8VomZcGJXrniPgmj
	 C3yMRnhGgNEbGxenGUqam6SCbEliRyTOG/JBagnTtLIjODFNDcUHIoLWXexYu4rq1bHKN
	 6wMofJ6qKIx300q3AjMTLH2d/U0228EukBSM0C5xAEXcadhxfvj0YRTf/neDyRP8L4WfZ
	 01Ud7a1fwIWmiqCJykmQelch0tY1S5VJrhA9IGnYWJxIgz1yWNAuTVQpY9UZ1Dhevng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143233;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4/cnKckfU14fckbNdMsPnPDZ4tF4vFOt3cXwEP3u7nA=;
	b=1un0XDGDpHOA+2KU76SIiXbLuz/sp61EwANWHBhtfJ+4C5u/bd3kVTpcHbksSDrIr28E
	 ye5HcNuOCcdGA4F7REPNxucUb9FJ7yXXdg19M8/oOwfUGJXtiZGZ1T15Xq9DS+nBXENYW
	 ERdeyyseb1ABhOQR5JSnbwfoUg3weh6LpCuka6thnvKQXPVGGNy6uodRfa94ZmCtdd3ee
	 jq9LqgrbTgrEU/Km+sqFiXVDT4ITnn60+viwuaMa+RqkdsvoURR4FHZr2gew8JRArPej5
	 UKmZYJnVh637vSbFMCutQ/VaXRESHX/lwIn7cBdG5MHR4hayU0wNBW+jWjsvxkYqqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UMAV95ZM;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9817E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 20:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9817E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UMAV95ZM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798143233; x=1829679233;
  h=date:from:to:cc:subject:message-id;
  bh=4/cnKckfU14fckbNdMsPnPDZ4tF4vFOt3cXwEP3u7nA=;
  b=UMAV95ZMQdxGCeLfcTU0snmcWRD+CJDSGBJ6vYuq+kAY49+1qfE9fHbO
   2Vp+YoMBuZBeAP/mOEE86+TeOItCPQTRBEuHQiBjPRrucDlfuyxNiF0RG
   fFQrTo1Q996oRXtvoD8CIKlDtTmhYM8bS0/JdrU/5GGAfNChj1LdYGcOx
   JZA15zIfLKgJX7dUkDvmSCgusZgngC7nJQTV9YTtZIBiGYXno/tMLRTlv
   Zp8JNpM88K8vIIfrLUFmWDKe+7e5M/JSbgg3ae+A9LAxFYaLIjCU3zjW4
   JH9st42kl7ALETFrHHDR5fUBCTJxhYgN5dmh3xZyCVYta5cY2fQytB6/X
   A==;
X-CSE-ConnectionGUID: wv+VTVnVTNyD+rjzwGUQpA==
X-CSE-MsgGUID: plo9eGUQS2ibDE3nTSBf7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7163134"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7163134"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:13:52 -0800
X-CSE-ConnectionGUID: yaS4BYO/TaexRBPSIx/Njg==
X-CSE-MsgGUID: oW2yFxjOTd29jdd+gOPCWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19948059"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 24 Dec 2026 12:13:09 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgpBS-000000001xd-3Dyk;
	Thu, 24 Dec 2026 20:13:06 +0000
Date: Thu, 24 Dec 2026 21:12:41 +0100
From: kernel test robot <lkp@intel.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 6/84]
 drivers/mtd/nand/spi/winbond.c:112:28: warning: unused variable
 'w25nxxlv_read_cache_variants'
Message-ID: <20261224210845.dCNboXGg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Teng,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: 6ba538e292a5885b3c6186a0310c3dc350951e58 [6/84] mtd: spinand: move continuous read op macros to spinand.h
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261224/20261224210845.dCNboXGg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224210845.dCNboXGg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224210845.dCNboXGg-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/mtd/nand/spi/winbond.c:112:28: warning: unused variable 'w25nxxlv_read_cache_variants' [-Wunused-const-variable]
     112 | static SPINAND_OP_VARIANTS(w25nxxlv_read_cache_variants,
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/mtd/nand/spi/winbond.c:123:28: warning: unused variable 'w25nxxlv_cont_read_cache_variants' [-Wunused-const-variable]
     123 | static SPINAND_OP_VARIANTS(w25nxxlv_cont_read_cache_variants,
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   2 warnings generated.


vim +/w25nxxlv_read_cache_variants +112 drivers/mtd/nand/spi/winbond.c

    33	
    34	/*
    35	 * "X2" in the core is equivalent to "dual output" in the datasheets,
    36	 * "X4" in the core is equivalent to "quad output" in the datasheets.
    37	 * Quad and octal capable chips feature an absolute maximum frequency of 166MHz.
    38	 */
    39	
    40	static SPINAND_OP_VARIANTS(read_cache_octal_variants,
    41			SPINAND_PAGE_READ_FROM_CACHE_8D_8D_8D_OP(0, 24, NULL, 0, 120 * HZ_PER_MHZ),
    42			SPINAND_PAGE_READ_FROM_CACHE_8D_8D_8D_OP(0, 16, NULL, 0, 86 * HZ_PER_MHZ),
    43			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_8D_OP(0, 3, NULL, 0, 120 * HZ_PER_MHZ),
    44			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_8D_OP(0, 2, NULL, 0, 105 * HZ_PER_MHZ),
    45			SPINAND_PAGE_READ_FROM_CACHE_1S_8S_8S_OP(0, 20, NULL, 0, 0),
    46			SPINAND_PAGE_READ_FROM_CACHE_1S_8S_8S_OP(0, 16, NULL, 0, 162 * HZ_PER_MHZ),
    47			SPINAND_PAGE_READ_FROM_CACHE_1S_8S_8S_OP(0, 12, NULL, 0, 124 * HZ_PER_MHZ),
    48			SPINAND_PAGE_READ_FROM_CACHE_1S_8S_8S_OP(0, 8, NULL, 0, 86 * HZ_PER_MHZ),
    49			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_8S_OP(0, 2, NULL, 0, 0),
    50			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_8S_OP(0, 1, NULL, 0, 133 * HZ_PER_MHZ),
    51			SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
    52			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
    53	
    54	static SPINAND_OP_VARIANTS(cont_read_cache_octal_variants,
    55			SPINAND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(24, NULL, 0, 120 * HZ_PER_MHZ),
    56			SPINAND_CONT_READ_FROM_CACHE_8D_8D_8D_OP(16, NULL, 0, 86 * HZ_PER_MHZ),
    57			SPINAND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(3, NULL, 0, 120 * HZ_PER_MHZ),
    58			SPINAND_CONT_READ_FROM_CACHE_1S_1D_8D_OP(2, NULL, 0, 105 * HZ_PER_MHZ),
    59			SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(20, NULL, 0, 0),
    60			SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(16, NULL, 0, 162 * HZ_PER_MHZ),
    61			SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(12, NULL, 0, 124 * HZ_PER_MHZ),
    62			SPINAND_CONT_READ_FROM_CACHE_1S_8S_8S_OP(8, NULL, 0, 86 * HZ_PER_MHZ),
    63			SPINAND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(2, NULL, 0, 0),
    64			SPINAND_CONT_READ_FROM_CACHE_1S_1S_8S_OP(1, NULL, 0, 133 * HZ_PER_MHZ),
    65			SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(1, NULL, 0, 0));
    66	
    67	static SPINAND_OP_VARIANTS(write_cache_octal_variants,
    68			SPINAND_PROG_LOAD_8D_8D_8D_OP(true, 0, NULL, 0),
    69			SPINAND_PROG_LOAD_1S_8S_8S_OP(true, 0, NULL, 0),
    70			SPINAND_PROG_LOAD_1S_1S_8S_OP(0, NULL, 0),
    71			SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
    72	
    73	static SPINAND_OP_VARIANTS(update_cache_octal_variants,
    74			SPINAND_PROG_LOAD_8D_8D_8D_OP(false, 0, NULL, 0),
    75			SPINAND_PROG_LOAD_1S_8S_8S_OP(false, 0, NULL, 0),
    76			SPINAND_PROG_LOAD_1S_1S_1S_OP(false, 0, NULL, 0));
    77	
    78	static SPINAND_OP_VARIANTS(read_cache_dual_quad_dtr_variants,
    79			SPINAND_PAGE_READ_FROM_CACHE_1S_4D_4D_OP(0, 8, NULL, 0, 80 * HZ_PER_MHZ),
    80			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_4D_OP(0, 2, NULL, 0, 80 * HZ_PER_MHZ),
    81			SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 4, NULL, 0, 0),
    82			SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 104 * HZ_PER_MHZ),
    83			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
    84			SPINAND_PAGE_READ_FROM_CACHE_1S_2D_2D_OP(0, 4, NULL, 0, 80 * HZ_PER_MHZ),
    85			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_2D_OP(0, 2, NULL, 0, 80 * HZ_PER_MHZ),
    86			SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 2, NULL, 0, 0),
    87			SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 104 * HZ_PER_MHZ),
    88			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
    89			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_1D_OP(0, 2, NULL, 0, 80 * HZ_PER_MHZ),
    90			SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
    91			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 54 * HZ_PER_MHZ));
    92	
    93	static SPINAND_OP_VARIANTS(cont_read_cache_dual_quad_dtr_variants,
    94			SPINAND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(11, NULL, 0, 80 * HZ_PER_MHZ),
    95			SPINAND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(5, NULL, 0, 80 * HZ_PER_MHZ),
    96			SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(7, NULL, 0, 0),
    97			SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 104 * HZ_PER_MHZ),
    98			SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
    99			SPINAND_CONT_READ_FROM_CACHE_1S_2D_2D_OP(6, NULL, 0, 80 * HZ_PER_MHZ),
   100			/* The 1S_1D_2D variant would require 4.5 dummy bytes, this is not possible */
   101			SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(5, NULL, 0, 0),
   102			SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 104 * HZ_PER_MHZ),
   103			SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
   104			/* The 1S_1D_1D variant would require 4.5 dummy bytes, this is not possible */
   105			SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0));
   106	
   107	/*
   108	 * Unlike the other devices, W25NxxLV/LW capable chips have an absolute maximum
   109	 * frequency of 133MHz.
   110	 */
   111	
 > 112	static SPINAND_OP_VARIANTS(w25nxxlv_read_cache_variants,
   113			SPINAND_PAGE_READ_FROM_CACHE_1S_4D_4D_OP(0, 8, NULL, 0, 66 * HZ_PER_MHZ),
   114			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_4D_OP(0, 2, NULL, 0, 66 * HZ_PER_MHZ),
   115			SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
   116			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
   117			SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
   118			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
   119			SPINAND_PAGE_READ_FROM_CACHE_1S_1D_1D_OP(0, 2, NULL, 0, 66 * HZ_PER_MHZ),
   120			SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
   121			SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
   122	
 > 123	static SPINAND_OP_VARIANTS(w25nxxlv_cont_read_cache_variants,
   124			SPINAND_CONT_READ_FROM_CACHE_1S_4D_4D_OP(11, NULL, 0, 66 * HZ_PER_MHZ),
   125			SPINAND_CONT_READ_FROM_CACHE_1S_1D_4D_OP(5, NULL, 0, 66 * HZ_PER_MHZ),
   126			SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
   127			SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
   128			SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
   129			SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
   130			/* The 1S_1D_1D variant would require 4.5 dummy bytes, this is not possible */
   131			SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
   132			SPINAND_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
   133	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

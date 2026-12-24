Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137009;
	b=RqAKtgyp/JXXmPC/uLoJOuRZk/QILKxLPdfI1I/7bp4VtzpD3HN/4e3Qy2/S0TYsD56M
	 ySpQ0X/eI8zZIvXfYOzSrfvv6VDUMG79Redi5UFUgGIDpKlpAxwa+djziV3MSgKnDVz97
	 gbI5hzpE42gW/GK1gGs401Dpj7dVpne+4brnkb+hmo/oBPGlP4htW4lkivh8hy47Krgbi
	 Eoe2dxMjWNU5NbTmFSgMBKurp/C3j0j33A9Q20nHjgzI39SJvZrC1MJu7pql0oq/1Tv4q
	 rDbPQgq6r0Xw1LnMQx/wqZTHYeded8lUbPS+xnpPtuP9g6bT7Z2Fdp3ROshko+jgS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6GP9Ln8XFuYC9MPhbA/joKONq1xk1HGA9A8WV+5Jw14=;
	b=k9pJJKsAM9ckWgi6SL4iWLBQRMbgo/PLk5s+748Zx99eSXqQ1O08YogUfKaujUs+Ty/2
	 jBsBqujy0zCNd5299QQHsIdPgthUfDb39t9DC3FRQ9d+LAFFNMOEx/trmzb8b/BStWe+Z
	 bQXmHB033gyDF1YMyUKEo+1wxIXlkkcXS1zFh74hMibrqx6PWILc46eqXxrv8ip0zm9JC
	 /iZdD8ynwVKZlpFnuP1SMS8zB2Rno8BUzOjNzVdVQkBupakhBsL4Ym/3GZxswxwJcAGcE
	 yflNOCRmOx6gRy6RiqMIhAdHRlFnKW1TPjT1NvJdoBr1MF/7uAT3I2KcJ9Y9MYYQm9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MArj/vzw";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DE9606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 18:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MArj/vzw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798137009; x=1829673009;
  h=date:from:to:cc:subject:message-id;
  bh=6GP9Ln8XFuYC9MPhbA/joKONq1xk1HGA9A8WV+5Jw14=;
  b=MArj/vzwn+pmjmzcujSFfG5cM7ufEDR60059yQ/dkq6QvKggngM0dlR2
   tczFqmVMRAJi+1XRbSR3lPECX5actOGznh/9HYzo2jY+2QPdOvBJm+D6q
   R2hefLwc1fsnuPBgvYgaj2F59togKgOanhLMjkMFu3s0yuTW3hrj60oXM
   pLf/EIjrZdakzGxvoQzBJlnjU/I5g5MZkt6yOeUFtw/LuWv9w5VaJA9wV
   xV0yItIqgegTUV6Glk7p/yKvT/opU8b5Fvn5JtSiDVtwmU/kZnlmCat+g
   9ypoRwOoDxd1vIJS7ldu88WkI6ngl2gsrddWKnZMulTRwZG96qZi8uo0f
   Q==;
X-CSE-ConnectionGUID: aHxJLVyCSBWQS3RCnGd2Ew==
X-CSE-MsgGUID: hTz9lH+2RSCcKzVKqAB5kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6852539"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="6852539"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 10:30:08 -0800
X-CSE-ConnectionGUID: dm2KR5J2Qw26sVD+X6euSw==
X-CSE-MsgGUID: N13lABDsRDy7EgsvtDQRBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19298607"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 10:30:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgnZl-000000001vy-1DNs;
	Thu, 24 Dec 2026 18:30:05 +0000
Date: Thu, 24 Dec 2026 19:29:44 +0100
From: kernel test robot <lkp@intel.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 6/84]
 drivers/mtd/nand/spi/winbond.c:123:28: warning:
 'w25nxxlv_cont_read_cache_variants' defined but not used
Message-ID: <20261224192737.S2nuUVox-lkp@intel.com>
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
config: sparc-randconfig-2001-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224192737.S2nuUVox-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224192737.S2nuUVox-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224192737.S2nuUVox-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/mtd/nand/spi/winbond.c:12:
>> drivers/mtd/nand/spi/winbond.c:123:28: warning: 'w25nxxlv_cont_read_cache_variants' defined but not used [-Wunused-const-variable=]
     123 | static SPINAND_OP_VARIANTS(w25nxxlv_cont_read_cache_variants,
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mtd/spinand.h:573:42: note: in definition of macro 'SPINAND_OP_VARIANTS'
     573 |         const struct spinand_op_variants name = {                       \
         |                                          ^~~~
>> drivers/mtd/nand/spi/winbond.c:112:28: warning: 'w25nxxlv_read_cache_variants' defined but not used [-Wunused-const-variable=]
     112 | static SPINAND_OP_VARIANTS(w25nxxlv_read_cache_variants,
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mtd/spinand.h:573:42: note: in definition of macro 'SPINAND_OP_VARIANTS'
     573 |         const struct spinand_op_variants name = {                       \
         |                                          ^~~~


vim +/w25nxxlv_cont_read_cache_variants +123 drivers/mtd/nand/spi/winbond.c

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

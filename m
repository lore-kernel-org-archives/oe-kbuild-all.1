Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148714;
	b=DhkiNsuPFDcy1rS6QkZJ9i8rWyHevhpBZ9OUNrgiiBsd6lHiLJpimXx8//Q/lgooVLd8
	 LAtkVlBfG2L8tTyjaikyZbhsn2JSjTfL99Dxu28EZlZ0seBRj3KfuRH7heGZJDWG4ELzQ
	 OrO0At3VH3EG4PPbap5yYHv7hAVMHBGwGspWhpeYG+s82lFvgMrcrI77w3aDVGj67ibXX
	 cp2KxpYG7LDQHAgmmTdfuC9zQOHmr5gX0BSXjeYTOrgUYCXxjqkMx0VsdAgvTQCsfX39D
	 YDT3OowKC78eNZ6hmeTwqtuIx/OLlBtXnSGA+Do4D/Vg6ZpHdqJfxWjXlxvsA6c38lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148714;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4YMwD4i8EcgZhjwjXpVcDUu4DlNmXqFxIU4qn0sKAvw=;
	b=Ho0wDPkn3o5denZVAuBDZTuFVEJif918N7H2QiJiqZN5uzQuS7guzfldtkDDgCOqYJSW
	 +VKUiV1kvrGsdZReOA8ydazRXrXCsnoexQb6w1By19uRGI4ASvPzYgamz62CrrdjNkj8x
	 65kOHUs9Wur+AHSwEXnIeSOv98qftSZQpHBmy3xYmBngENg4Pm3fv2vcEn0d1kW9Aqiqe
	 0y3+JcE9r1FYUE+C/1KtMT1o6bZOCr/oN246Bg40yfNWlbRyB6AD9n4PmXHyJrf+Q0lei
	 9KPVAI1CHpA2dZPFPt3vGF1ReiWauZurmOwQI7oVSeaj4nMvMn+WS3FO/24wCPoyy1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fz2cZ4rl;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38019606A33A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 21:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38019606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fz2cZ4rl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798148712; x=1829684712;
  h=date:from:to:cc:subject:message-id;
  bh=4YMwD4i8EcgZhjwjXpVcDUu4DlNmXqFxIU4qn0sKAvw=;
  b=fz2cZ4rlvb9RS5JwAl5VFvHZS2coZ6GFuzDYAfCyVWjVJDOu8XC1DTk8
   6HOVir+UVAC99l6wuSdAewryp07370zWNOgdv5a3K93+ajZLQaOaFPf/P
   6GaeI8lXS5nScI6GI/lwK00mAxUW9PXlwlAFYvsxHRZ2hq1xjhQVGanS3
   0EFnJ2GwvlnOw3oFwTn7Jd+H4ommAEgEoRvZTUTVANCAS5AgTxTKuioVe
   XQr8PUofyJU2Vfbr7WRUklXU/hXTlA5iUlOvzPhnV7kAr5k9Jy6I2fIiE
   DxksJ4jBmRWAqYAOZ79ZuhKvCt39aiRi9ZHOpXJiktptOz4gdBj+fAlow
   g==;
X-CSE-ConnectionGUID: YpqfTySeTI+gNW7oo8xcEw==
X-CSE-MsgGUID: bhHJFG/URSqVh/0/Ky1nbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7115446"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7115446"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 13:45:11 -0800
X-CSE-ConnectionGUID: HlN1aRDMTy6JdxzfDV7cvw==
X-CSE-MsgGUID: p4Td1dKkRpuWzA3GdVREjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21266458"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 13:45:11 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgqcW-000000001z9-0Bd4;
	Thu, 24 Dec 2026 21:45:08 +0000
Date: Thu, 24 Dec 2026 22:44:23 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 33/84]
 drivers/spi/spi-dw-core.c:774:undefined reference to
 `spi_mem_compat_dummy_nbytes'
Message-ID: <20261224223900.cUJg8920-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: e9afd83c342cc120318521fb53f182df9b16e17e [33/84] spi: dw-core: Consume dummy cycles directly
config: sh-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224223900.cUJg8920-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224223900.cUJg8920-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224223900.cUJg8920-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_mem_op':
>> drivers/spi/spi-dw-core.c:774:(.text+0x56c): undefined reference to `spi_mem_compat_dummy_nbytes'
   sh4-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_enh_mem_op':
>> drivers/spi/spi-dw-core.c:761:(.text+0x5ec): undefined reference to `spi_mem_op_is_dtr'
   sh4-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_init_mem_buf':
   drivers/spi/spi-dw-core.c:825:(.text+0x13f8): undefined reference to `spi_mem_compat_dummy_nbytes'


vim +774 drivers/spi/spi-dw-core.c

ed1e4b288e575d6 Changhuang Liang 2026-10-28  730  
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  731  static bool dw_spi_supports_enh_mem_op(struct spi_mem *mem,
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  732  				       const struct spi_mem_op *op)
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  733  {
012c1b04f528c86 Changhuang Liang 2026-08-03  734  	struct dw_spi *dws = spi_controller_get_devdata(mem->spi->controller);
012c1b04f528c86 Changhuang Liang 2026-08-03  735  
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  736  	if (op->addr.nbytes != 0 && op->addr.buswidth != 1 &&
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  737  	    op->addr.buswidth != op->data.buswidth)
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  738  		return false;
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  739  
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  740  	if (op->addr.nbytes >= 8)
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  741  		return false;
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  742  
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  743  	if (op->cmd.buswidth != 1 && op->cmd.buswidth != op->addr.buswidth &&
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  744  	    op->cmd.buswidth != op->data.buswidth)
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  745  		return false;
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  746  
e9afd83c342cc12 Miquel Raynal    2026-12-10  747  	if (spi_mem_op_is_dtr(op) && !dw_spi_supports_enh_ddr_op(op))
ed1e4b288e575d6 Changhuang Liang 2026-10-28  748  		return false;
ed1e4b288e575d6 Changhuang Liang 2026-10-28  749  
e9afd83c342cc12 Miquel Raynal    2026-12-10  750  	if (op->dummy.ncycles && op->data.dir == SPI_MEM_DATA_OUT)
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  751  		return false;
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  752  
ed1e4b288e575d6 Changhuang Liang 2026-10-28  753  	if (dw_spi_enh_wait_cycles(op) > FIELD_MAX(DW_SPI_ENH_CTRLR0_WAIT_CYCLE_MASK))
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  754  		return false;
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  755  
012c1b04f528c86 Changhuang Liang 2026-08-03  756  	if ((dws->quirk_flags & DW_SPI_QUIRK_JHB100) && op->addr.nbytes &&
012c1b04f528c86 Changhuang Liang 2026-08-03  757  	    op->addr.nbytes != 3 && op->addr.nbytes != 4)
012c1b04f528c86 Changhuang Liang 2026-08-03  758  		return false;
012c1b04f528c86 Changhuang Liang 2026-08-03  759  
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  760  	return spi_mem_default_supports_op(mem, op);
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03 @761  }
f6b36efcbe01c88 Sudip Mukherjee  2026-08-03  762  
6423207e57ea538 Serge Semin      2020-10-08  763  static bool dw_spi_supports_mem_op(struct spi_mem *mem,
6423207e57ea538 Serge Semin      2020-10-08  764  				   const struct spi_mem_op *op)
6423207e57ea538 Serge Semin      2020-10-08  765  {
6423207e57ea538 Serge Semin      2020-10-08  766  	if (op->data.buswidth > 1 || op->addr.buswidth > 1 ||
e9afd83c342cc12 Miquel Raynal    2026-12-10  767  	    op->cmd.buswidth > 1)
e9afd83c342cc12 Miquel Raynal    2026-12-10  768  		return false;
e9afd83c342cc12 Miquel Raynal    2026-12-10  769  
e9afd83c342cc12 Miquel Raynal    2026-12-10  770  	if (spi_mem_compat_dummy_nbytes(op) < 0)
6423207e57ea538 Serge Semin      2020-10-08  771  		return false;
6423207e57ea538 Serge Semin      2020-10-08  772  
6423207e57ea538 Serge Semin      2020-10-08  773  	return spi_mem_default_supports_op(mem, op);
6423207e57ea538 Serge Semin      2020-10-08 @774  }
6423207e57ea538 Serge Semin      2020-10-08  775  

:::::: The code at line 774 was first introduced by commit
:::::: 6423207e57ea53826eaae1a14c14fd6d22561b06 spi: dw: Add memory operations support

:::::: TO: Serge Semin <Sergey.Semin@baikalelectronics.ru>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

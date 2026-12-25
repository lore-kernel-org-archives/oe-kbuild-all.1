Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192722;
	b=DYfsZ5ejMMfxJZVXjuLoAADMyjogVK06fP2E6aPD7oBvd/aYBlqmQlnJl2wM3frn1zni
	 6R5/Wi6v/VlYU6V5DUClIzra5DUonGLHUoC36VHZHT4wB1Rm1ZusJc+10+ce4TL0bjfOM
	 H0OOOBY5eDZZNJkBr9efSnd7OryIeM1Pbs5ZUxthM3OveDtEazJU/BA1jLAPbsksjHv5y
	 iuEmf8ZjOGiXuaSXzHQ/letH1WCFCBCFvVOxFt6n4jxBiwerhHsu7k2D7iyWAw8lXMPdM
	 dW+dMNiumG7p7JZaNYtSdZ3MQuSV3OTkoznZIUX78Ujng/lIknPy4nfZTxufsBo8klg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lowtO5ipG8OSBt9oiJatqWh1QIrJRd7UwH2rdBpHjrQ=;
	b=BX2GBhs0KykH4TTJUROJCZ1sV19n0AAWYT8yZaEoIqfsX6eaAFFDjK+OSnLMCTt8AsD/
	 HIRwcLilcxerhO0fr4IHqFI8+dbdCr/E65erO861GWGOr+/Kdcl0y57pR7+ZHxB0Xhm9z
	 SspfoLO4UveJ4bmcgLESV0YJ53vmb6rbWr3pPzSaA2JWWU9PW6AGDFKeOtfzz1F9vygNV
	 jgKC+AgYPF+Z767qFYTXAFJ7dVB31JL0weYmiafZxZ8sc603b17IiQweS5vEE3GpjSHjG
	 PT0jawOc95KQ2Yujo1MPcu8wgF8l88LKU6OxE6f01C9SaX0w8XBYYuuI0homkuLQcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MIUX7jIt;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1C4606A327
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 09:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MIUX7jIt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798192722; x=1829728722;
  h=date:from:to:cc:subject:message-id;
  bh=lowtO5ipG8OSBt9oiJatqWh1QIrJRd7UwH2rdBpHjrQ=;
  b=MIUX7jIttMtDZAIAoXkPIPMaVxgI5dGV5z9OLZuoBaIYzPxRBdm0dvHK
   8xKXOMU8DmdqNP/5bQDk4x+lgfrzwnJ7h0Ln7hNrKuRur9tizZHioJ7kU
   G5Szf60u/zyz5vwN2NltmtmW3v3KnOp8Nchrd2xvzXZIi0O+kqn5DgAPt
   OjT4rXozfd3+VSsZv3xCgz/3uZSfvehhCitucOiqeyrCj/b2ev6WL1LgK
   YHh/DQa1qP9RoA3FCSNqi2CFlGLBskgNMOWyCKe0rDNmprlu7Jd7YAjxd
   evVOZzT585G7yo6/iieAHUPGuaqCp4DoWUgGnxksSpTIhdpuZSVY86G7f
   g==;
X-CSE-ConnectionGUID: t+gr2vX7QI6Dc0QoYaSyjw==
X-CSE-MsgGUID: yC1jyPU2RRu2CnNGYwHOWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7204121"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7204121"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 01:58:40 -0800
X-CSE-ConnectionGUID: KEYWTaBxSvCa3nYHWiYPMA==
X-CSE-MsgGUID: lHuorriBT/K+JXoJuZn+ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20042188"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 25 Dec 2026 01:58:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh24L-000000002JH-2GT0;
	Fri, 25 Dec 2026 09:58:37 +0000
Date: Fri, 25 Dec 2026 10:58:27 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 70/84]
 drivers/spi/spi-ti-qspi.c:580: undefined reference to
 `spi_mem_compat_data_dummy_nbytes'
Message-ID: <20261225105508.5i2yoxPo-lkp@intel.com>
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
commit: cf19e57a7db3b43ba9d4b2dd3d1f9a0045182c91 [70/84] spi: ti-qspi: Consume dummy cycles directly
config: powerpc-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225105508.5i2yoxPo-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225105508.5i2yoxPo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225105508.5i2yoxPo-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: drivers/spi/spi-airoha-snfi.o: in function `airoha_snand_exec_op':
   drivers/spi/spi-airoha-snfi.c:973: undefined reference to `spi_mem_compat_dummy_buswidth'
   powerpc-linux-ld: drivers/spi/spi-airoha-snfi.c:974: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-atcspi200.o: in function `atcspi_mem_supports_op':
   drivers/spi/spi-atcspi200.c:402: undefined reference to `spi_mem_compat_data_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-atcspi200.o: in function `atcspi_exec_mem_op':
   drivers/spi/spi-atcspi200.c:189: undefined reference to `spi_mem_compat_data_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-bcm-qspi.o: in function `bcm_qspi_supports_op':
   drivers/spi/spi-bcm-qspi.c:1193: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-bcm-qspi.o: in function `bcm_qspi_exec_mem_op':
   drivers/spi/spi-bcm-qspi.c:1216: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_mem_op':
   drivers/spi/spi-dw-core.c:770: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_enh_mem_op':
   drivers/spi/spi-dw-core.c:747: undefined reference to `spi_mem_op_is_dtr'
   powerpc-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_exec_mem_op':
   drivers/spi/spi-dw-core.c:778: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-hisi-sfc-v3xx.o: in function `hisi_sfc_v3xx_supports_op':
   drivers/spi/spi-hisi-sfc-v3xx.c:175: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-hisi-sfc-v3xx.o: in function `hisi_sfc_v3xx_exec_op':
   drivers/spi/spi-hisi-sfc-v3xx.c:281: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-mtk-nor.o: in function `mtk_nor_adjust_op_size':
   drivers/spi/spi-mtk-nor.c:282: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-mtk-nor.o: in function `mtk_nor_spi_mem_prg':
   drivers/spi/spi-mtk-nor.c:525: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-nxp-xspi.o: in function `nxp_xspi_supports_op':
   drivers/spi/spi-nxp-xspi.c:394: undefined reference to `spi_mem_op_is_full_dtr'
   powerpc-linux-ld: drivers/spi/spi-nxp-xspi.c:397: undefined reference to `spi_mem_op_uses_mixed_dtr'
   powerpc-linux-ld: drivers/spi/spi-nxp-xspi.o: in function `nxp_xspi_exec_op':
   drivers/spi/spi-nxp-xspi.c:706: undefined reference to `spi_mem_op_is_full_dtr'
   powerpc-linux-ld: drivers/spi/spi-ti-qspi.o: in function `ti_qspi_adjust_op_size':
>> drivers/spi/spi-ti-qspi.c:580: undefined reference to `spi_mem_compat_data_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-ti-qspi.o: in function `ti_qspi_exec_mem_op':
   drivers/spi/spi-ti-qspi.c:634: undefined reference to `spi_mem_compat_data_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-realtek-rtl-snand.o: in function `rtl_snand_xfer_head':
   drivers/spi/spi-realtek-rtl-snand.c:97: undefined reference to `spi_mem_compat_dummy_buswidth'
   powerpc-linux-ld: drivers/spi/spi-realtek-rtl-snand.c:98: undefined reference to `spi_mem_compat_dummy_nbytes'


vim +580 drivers/spi/spi-ti-qspi.c

   573	
   574	static int ti_qspi_adjust_op_size(struct spi_mem *mem, struct spi_mem_op *op)
   575	{
   576		struct ti_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
   577		size_t max_len;
   578		int dummy_nbytes;
   579	
 > 580		dummy_nbytes = spi_mem_compat_data_dummy_nbytes(op);
   581		if (dummy_nbytes < 0)
   582			return dummy_nbytes;
   583	
   584		if (op->data.dir == SPI_MEM_DATA_IN) {
   585			if (op->addr.val < qspi->mmap_size) {
   586				/* Limit MMIO to the mmaped region */
   587				if (op->addr.val + op->data.nbytes > qspi->mmap_size) {
   588					max_len = qspi->mmap_size - op->addr.val;
   589					op->data.nbytes = min((size_t) op->data.nbytes,
   590							      max_len);
   591				}
   592			} else {
   593				/*
   594				 * Use fallback mode (SW generated transfers) above the
   595				 * mmaped region.
   596				 * Adjust size to comply with the QSPI max frame length.
   597				 */
   598				max_len = QSPI_FRAME;
   599				max_len -= 1 + op->addr.nbytes + dummy_nbytes;
   600				op->data.nbytes = min((size_t) op->data.nbytes,
   601						      max_len);
   602			}
   603		}
   604	
   605		return 0;
   606	}
   607	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

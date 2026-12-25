Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182879;
	b=ASnem5TTXDMlN6f4H3BMIEYvS9ZWn24j2+O+/xWg9jOr8A+5OzNcUp2v0BT295q/Hf9A
	 5VR4BQ89NXL00WFsbIoAGQyaIS8crkqJtLmrRaO1DafTJdxy3CMqshrqhqOBeLiLQhJeJ
	 ii6G3cg8tNthKxL4+IrZCWk2QKDwHqPRQyM02Ctjns9YExZQjjBKwYQ9UIwtG21/UIDl9
	 ZqXOcBRKB9pfBx9eBXqY33rMgikUc/t7a2mLW4N646kXbqIIOUnWjjVEziHQ4PQazG6rO
	 9SCrmdBpq2ZJQLsU/xksDV8rtjTpXvQiQlCGzH7fDL2gd1bzqAOeIpVb2r4sKz6I3nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EU1OEBhPX3qnHgVubngPgrz+Drl5zn7SWEjXHw+fUo8=;
	b=TyjmRSlsDCUiz1mrOt8Uj+soF2QoCxgGjYeDAqsNtKdddtAERhBREbobfMZ0GAMhPV2u
	 aZOgtKLQOQVRzB+pkccg3A+4A6CAsLNod95govFgsu+Xaib+9o3tIct4mwWntBGKtvcY+
	 ziARpf1ECM1wbsTQW8PJyY8gd6Hm8uc0uD/zFojdyxazWPjvGm2Am3KHV9/ivoqJrmgIA
	 LzKx4fGQTVdw4OkKOchJ5e/F2CbNvXrW5Vd/Is6HKs57YPJxSCeuDUAuNmvuMeUtSekrZ
	 yKBiEpoT0p2kVw0DH+mdioP5cCy2eUO1qjroRK8yN0W0JeHji/Qmk2dqY9HS7SYK7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FkCNN/ZF";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49321606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 07:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49321606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkCNN/ZF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798182879; x=1829718879;
  h=date:from:to:cc:subject:message-id;
  bh=EU1OEBhPX3qnHgVubngPgrz+Drl5zn7SWEjXHw+fUo8=;
  b=FkCNN/ZFYwuWVkWUiRtQ312R7RpKL/tv68u/WgWQ4fjGAH9qVnBfvtOi
   ojCzGBPsXqj0HaCDEAHxc/1VXfAV8FLEM6CRVvjTg0QT8GjZ/S/ru8irb
   x2MYWlRgoWYrgb4GQENjPmEgrGTO8e3MIjfxCa/vniQTwr+DB5xpfUOL0
   hMAEANcbLbbgINCFQRSEkh15pmhYdCXVQJ05s7EfR3XvMmnlnmay05Lgi
   x7kMRoS9yN8p+Lm07toSmLKyb0hE7zeA7q0uqGJ+xLRg9e0ZQXVHo+Hex
   nqf5E4vUd0UbT50m1D5UJtNgEyeK3zu3Olwu/yxoWPrS20oKRcDWUsro0
   Q==;
X-CSE-ConnectionGUID: HrXr40aNSRuBEUpTOtAi4w==
X-CSE-MsgGUID: PbqA2rCySuKtZrdOARUkBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6876210"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="6876210"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 23:14:38 -0800
X-CSE-ConnectionGUID: Wvc2Vh67Qtm1dqTDg+B2Tg==
X-CSE-MsgGUID: t8g/DFaWTy6cKG25Jy+ffA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20025500"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 24 Dec 2026 23:14:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgzVa-000000002Fb-08Yi;
	Fri, 25 Dec 2026 07:14:34 +0000
Date: Fri, 25 Dec 2026 08:13:55 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 52/84]
 drivers/spi/spi-nxp-xspi.c:394: undefined reference to
 `spi_mem_op_is_full_dtr'
Message-ID: <20261225081227.YenEnyLd-lkp@intel.com>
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
commit: 1d4fd577ec3ff14db621b38ef70ffad93943f8ba [52/84] spi: nxp-xspi: Reject mixed DTR modes
config: powerpc-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225081227.YenEnyLd-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225081227.YenEnyLd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225081227.YenEnyLd-lkp@intel.com/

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
>> drivers/spi/spi-nxp-xspi.c:394: undefined reference to `spi_mem_op_is_full_dtr'
>> powerpc-linux-ld: drivers/spi/spi-nxp-xspi.c:397: undefined reference to `spi_mem_op_uses_mixed_dtr'
   powerpc-linux-ld: drivers/spi/spi-nxp-xspi.o: in function `nxp_xspi_exec_op':
   drivers/spi/spi-nxp-xspi.c:706: undefined reference to `spi_mem_op_is_full_dtr'


vim +394 drivers/spi/spi-nxp-xspi.c

   383	
   384	static bool nxp_xspi_supports_op(struct spi_mem *mem,
   385					 const struct spi_mem_op *op)
   386	{
   387		struct nxp_xspi *xspi = spi_controller_get_devdata(mem->spi->controller);
   388		int ret;
   389	
   390		/*
   391		 * The controller only supports a single DTR mode: 8D-8D-8D.
   392		 * Reject operations mixing DTR and SDR phases.
   393		 */
 > 394		if (spi_mem_op_is_full_dtr(op) && op->cmd.buswidth != 8)
   395			return false;
   396	
 > 397		if (spi_mem_op_uses_mixed_dtr(op))
   398			return false;
   399	
   400		ret = nxp_xspi_check_buswidth(xspi, op->cmd.buswidth);
   401	
   402		if (op->addr.nbytes)
   403			ret |= nxp_xspi_check_buswidth(xspi, op->addr.buswidth);
   404	
   405		if (op->data.nbytes)
   406			ret |= nxp_xspi_check_buswidth(xspi, op->data.buswidth);
   407	
   408		if (ret)
   409			return false;
   410	
   411		/*
   412		 * The number of address bytes should be equal to or less than 4 bytes.
   413		 */
   414		if (op->addr.nbytes > 4)
   415			return false;
   416	
   417		/* Max 64 dummy clock cycles supported */
   418		if (op->dummy.ncycles > 64)
   419			return false;
   420	
   421		/* LUT limitations impose using the data bus width for the dummy phase */
   422		if (op->dummy.ncycles && !op->data.buswidth)
   423			return false;
   424	
   425		if (needs_ip_only(xspi) && op->data.dir == SPI_MEM_DATA_IN &&
   426		    op->data.nbytes > xspi->devtype_data->rxfifo)
   427			return false;
   428	
   429		if (op->data.dir == SPI_MEM_DATA_OUT &&
   430				op->data.nbytes > xspi->devtype_data->txfifo)
   431			return false;
   432	
   433		return spi_mem_default_supports_op(mem, op);
   434	}
   435	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

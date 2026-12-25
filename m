Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188402;
	b=eE5ymLDl9KzK55iBu+dIfm9u/cyNDxGYjfdp/YKYK6Lsy0AEjhuJLbN9+DtodyxLsI3u
	 8o1rjgKSsRbbrKv4r6ZvpmY/OLWp+EPx3dVntiXnQzvfeZld+oFlzH4Nr9NYayuWDxcKN
	 iflrDHfGKhjTygWiK1RqqPgfCh4zaLNn6V7zASSumNeUFXYMv4eErPEGxk3FUhSS5EbBP
	 QgjRr082K2gO9JQBr8WZEGzRZf21bt+60ycvQanrJ/AX53OMoHnJua4tJvamaznn2wIf7
	 GqlSTw8zroU0XmqWL14JX+d7cv5FfUV/qT7wg/ID3fmhC4NQyqJi3AmRM1IofRYShCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IMRZPtln1h8GSXjP9EAI5TWrMaSNXasjAV/veF/48Eo=;
	b=gER7ZI2HmxCXOLRaix5PwBtwUzuk8bJS1HnE8O2Dk5jqqxzGEvvIpkoLk+AesQw4Ya9D
	 xxF9ChFoGBtJGui5bp3uTkzE8TY3JM6+Oe6k/v6aJMZIzNOyfHE8MoKHSL6I8T4w1z0wZ
	 KapZvMwRuWBxSYEWhLAJAC8EXRhQS/yU5llG6Uiow8mhDDvj+dQa/+xEUEO2fRRqJTePQ
	 pAXs/+GaCupuS1z3mTomVVVul5URqVu4JFfPyWM2v8K2ZLzdszRqKDQp/H9JHhpAZUUza
	 /P6V2+Z6DRlxYYZqTuYgaBfsO71mWrwCqVuUqyyK29Qr5DrbYxys1BLgKTyE2pFr7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=INfgrmsm;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B41606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 08:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=INfgrmsm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798188400; x=1829724400;
  h=date:from:to:cc:subject:message-id;
  bh=3b54qWvO6m4tv9kJA/zXYewUclIRMh8J/w8zwhNdhs0=;
  b=INfgrmsmgETvmzikwYvOMLf6wxZU8RdK2Wlv/f8CpAsJm9oBvUAsKHq2
   eL6XW9FFBG1MjTls4XA4ynw9GVz9rqITLmPJIB6V701Z357Za/UvLxxMa
   Iy6W/dXbs93VXI9ZU+9S5Y3u6bfPR6viMR0RiVkkcqIE/jAUK3S1Rl2Y3
   w2ALN6dzvd4PmBHGviBo7lRh7C8OdWbCSa7WN5LDD7DN6ts7yLFWxyXwk
   5fC4dKCC4iQfUnS4OMxNJjdlhz40h0HHEQnpe3PT07QEdDUYOeMK/JmeK
   jKnz/e/piCITnf1UheWj81piv1Z5u8oPQKsbFID0SDIGIBK6Iv6Eh9Q8Q
   w==;
X-CSE-ConnectionGUID: hNfp1XZVTKakBXPCCD17Qw==
X-CSE-MsgGUID: 8czaxrPBQTyFEc4eh18e2w==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="1128187"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="1128187"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 00:46:39 -0800
X-CSE-ConnectionGUID: G1LeT5suQciV+mzXapYMJQ==
X-CSE-MsgGUID: yB5SuQWbQg6WXLdJxjRfqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16524137"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 25 Dec 2026 00:46:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh0we-000000002Hn-0uR7;
	Fri, 25 Dec 2026 08:46:36 +0000
Date: Fri, 25 Dec 2026 09:45:38 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 56/84]
 drivers/spi/spi-realtek-rtl-snand.c:97: undefined reference to
 `spi_mem_compat_dummy_buswidth'
Message-ID: <20261225093830.vNZzYft4-lkp@intel.com>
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
commit: 2ddf23bae93d4142305f8e49dd54b32f4374cfa2 [56/84] spi: realtek-rtl-snand: Consume dummy cycles directly
config: powerpc-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225093830.vNZzYft4-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225093830.vNZzYft4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225093830.vNZzYft4-lkp@intel.com/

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
   powerpc-linux-ld: drivers/spi/spi-realtek-rtl-snand.o: in function `rtl_snand_xfer_head':
>> drivers/spi/spi-realtek-rtl-snand.c:97: undefined reference to `spi_mem_compat_dummy_buswidth'
>> powerpc-linux-ld: drivers/spi/spi-realtek-rtl-snand.c:98: undefined reference to `spi_mem_compat_dummy_nbytes'


vim +97 drivers/spi/spi-realtek-rtl-snand.c

    88	
    89	static int rtl_snand_xfer_head(struct rtl_snand *snand, int cs, const struct spi_mem_op *op)
    90	{
    91		u8 dummy_buswidth = 0;
    92		int dummy_nbytes = 0;
    93		int ret;
    94		u32 val, len = 0;
    95	
    96		if (op->dummy.ncycles) {
  > 97			dummy_buswidth = spi_mem_compat_dummy_buswidth(op);
  > 98			dummy_nbytes = spi_mem_compat_dummy_nbytes(op);
    99			if (dummy_nbytes > sizeof(u32))
   100				return -EOPNOTSUPP;
   101		}
   102	
   103		rtl_snand_set_cs(snand, cs, true);
   104	
   105		val = op->cmd.opcode << 24;
   106		len = 1;
   107		if (op->addr.nbytes && op->addr.buswidth == 1) {
   108			val |= op->addr.val << ((3 - op->addr.nbytes) * 8);
   109			len += op->addr.nbytes;
   110		}
   111	
   112		ret = rtl_snand_wait_ready(snand);
   113		if (ret)
   114			return ret;
   115	
   116		ret = regmap_write(snand->regmap, SNAFWCMR, CMR_LEN(len));
   117		if (ret)
   118			return ret;
   119	
   120		ret = regmap_write(snand->regmap, SNAFWDR, val);
   121		if (ret)
   122			return ret;
   123	
   124		ret = rtl_snand_wait_ready(snand);
   125		if (ret)
   126			return ret;
   127	
   128		if (op->addr.buswidth > 1) {
   129			val = op->addr.val << ((3 - op->addr.nbytes) * 8);
   130			len = op->addr.nbytes;
   131	
   132			ret = regmap_write(snand->regmap, SNAFWCMR,
   133					   CMR_WID(op->addr.buswidth) | CMR_LEN(len));
   134			if (ret)
   135				return ret;
   136	
   137			ret = regmap_write(snand->regmap, SNAFWDR, val);
   138			if (ret)
   139				return ret;
   140	
   141			ret = rtl_snand_wait_ready(snand);
   142			if (ret)
   143				return ret;
   144		}
   145	
   146		if (op->dummy.ncycles) {
   147			val = 0;
   148	
   149			ret = regmap_write(snand->regmap, SNAFWCMR,
   150					   CMR_WID(dummy_buswidth) |
   151					   CMR_LEN(dummy_nbytes));
   152			if (ret)
   153				return ret;
   154	
   155			ret = regmap_write(snand->regmap, SNAFWDR, val);
   156			if (ret)
   157				return ret;
   158	
   159			ret = rtl_snand_wait_ready(snand);
   160			if (ret)
   161				return ret;
   162		}
   163	
   164		return 0;
   165	}
   166	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

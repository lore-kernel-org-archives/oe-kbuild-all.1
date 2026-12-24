Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151834;
	b=4IKCqvGMekRcKWP4x6wlkOw5B79SzwHXx/yQQQa+wdG5y2p+dJ1/OzbSjKMTW8UIoP0f
	 PSz58Nz4i4mGaiIRb1AGnfTQjSjncWWxVpRfzDH5urzne2GMw1bSko3J0vpNkc/dIJ36N
	 AvQ/tLQ2PeBLFvjWCQmLCDhQAi1z2+MhifAzO/LtwvPzcjfSjI/FI4bpqjsz2GpiQzen1
	 Fl/1yRSUpqK7ilCcM5usuFjpG2xHLlemFKjh0OzIQA5UWekL9wDj0R5eiguIm3d3Gna3s
	 NZ2CtzfNw9OyfvFbajE7KSgxd66+zUTvy13Os2RGxNLKrrzoOkKUiXo6CL30h+tlsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4Y/WsK9xSfnElNZCuCJ5CcLhevhZowu7p/9p6sSBFZc=;
	b=5N60suVLQmvYrYm523Kr4/LRFYN+9h/WtDNN5ioeH17qoD08+p2fQXURsFUSvRiWPS5y
	 bwwoW+cuVQ+k8BDXAc6NoGDXVvZXgd6feUkhF6UGjwaVgDmnltvw3Jt8F09u+m3jjxs8w
	 Iw5jr8lH0vWVvQYtOfuvgk1SF6vLBQusUxuL1G3iwPZRjFpcyDjwO6oqVZtM71yudeGIo
	 fHaVvHA/k0UgeDDICtY5BkH5f+Dq7mIyWGdLN+fEfTwylH/EbNZwFjFVKb35S7TGaIW+h
	 5/iLet6OCSRM1WlsiyRp3LmSMCv9CpJb5xL5kwwGRmbXbcDte+EmW3emf9vKbNsgrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hocC3iqQ;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8268606A689
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 22:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8268606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hocC3iqQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798151833; x=1829687833;
  h=date:from:to:cc:subject:message-id;
  bh=4Y/WsK9xSfnElNZCuCJ5CcLhevhZowu7p/9p6sSBFZc=;
  b=hocC3iqQx+ZHCLN8Q4zqOfTh7LohB0ObPDHse0bPtmIOcu1RcNeuXygH
   pbPbrtwZSNYpHU1tOa/8IaQ9FrH/ISCaTnzUxW3GEX2sWXIor2g5+xj6C
   WdBZOGsZHuImUqNGwae2rybKzX0b4SwE1vZkpX4tK06NWrDSONtZ1hQDS
   ewXsaZWGhYmuwLDnD/vJkrEQtC6RZv8KGCQmn0uJA4LL3Wj8musoN54ZI
   swraJFAQ1ozGEsAbPC+1L5UOqz0UGhJiBXYZgoKV6WiHs2J53q6f8b5fE
   Kkn0a1cskE6Xvtv2WdBblRKqL2t9yzrVdXzaRHIu/c0FWy0chdb5fyShh
   Q==;
X-CSE-ConnectionGUID: iSP4N8BBSGWK7SrWaCCJ/A==
X-CSE-MsgGUID: QBk19CT1SUSNorWlF1f/Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7250418"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7250418"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 14:37:12 -0800
X-CSE-ConnectionGUID: oKWkG3A2SK6fEMp2pNcYHg==
X-CSE-MsgGUID: +WRKZ184QQmyGPpnRp8cYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21555817"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 14:37:11 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgrQr-0000000020B-0NNM;
	Thu, 24 Dec 2026 22:37:09 +0000
Date: Thu, 24 Dec 2026 23:36:09 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 14/84]
 drivers/spi/spi-airoha-snfi.c:973: undefined reference to
 `spi_mem_compat_dummy_buswidth'
Message-ID: <20261224232700.u3eNQGuu-lkp@intel.com>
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
commit: 5d1cb6ededb2702c3e77ea7e9b18d33e82034723 [14/84] spi: airoha-snfi: Consume dummy cycles directly
config: powerpc-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224232700.u3eNQGuu-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224232700.u3eNQGuu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224232700.u3eNQGuu-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: drivers/spi/spi-airoha-snfi.o: in function `airoha_snand_exec_op':
>> drivers/spi/spi-airoha-snfi.c:973: undefined reference to `spi_mem_compat_dummy_buswidth'
>> powerpc-linux-ld: drivers/spi/spi-airoha-snfi.c:974: undefined reference to `spi_mem_compat_dummy_nbytes'


vim +973 drivers/spi/spi-airoha-snfi.c

   960	
   961	static int airoha_snand_exec_op(struct spi_mem *mem,
   962					const struct spi_mem_op *op)
   963	{
   964		struct airoha_snand_ctrl *as_ctrl;
   965		int op_len, addr_len, dummy_len;
   966		u8 buf[20], *data, dummy_buswidth;
   967		int i, err;
   968	
   969		as_ctrl = spi_controller_get_devdata(mem->spi->controller);
   970	
   971		op_len = op->cmd.nbytes;
   972		addr_len = op->addr.nbytes;
 > 973		dummy_buswidth = spi_mem_compat_dummy_buswidth(op);
 > 974		dummy_len = spi_mem_compat_dummy_nbytes(op);
   975	
   976		if (op_len + dummy_len + addr_len > sizeof(buf))
   977			return -EIO;
   978	
   979		data = buf;
   980		for (i = 0; i < op_len; i++)
   981			*data++ = op->cmd.opcode >> (8 * (op_len - i - 1));
   982		for (i = 0; i < addr_len; i++)
   983			*data++ = op->addr.val >> (8 * (addr_len - i - 1));
   984		for (i = 0; i < dummy_len; i++)
   985			*data++ = 0xff;
   986	
   987		/* switch to manual mode */
   988		err = airoha_snand_set_mode(as_ctrl, SPI_MODE_MANUAL);
   989		if (err < 0)
   990			return err;
   991	
   992		err = airoha_snand_set_cs(as_ctrl, SPI_CHIP_SEL_LOW);
   993		if (err < 0)
   994			return err;
   995	
   996		/* opcode */
   997		data = buf;
   998		err = airoha_snand_write_data(as_ctrl, data, op_len,
   999					      op->cmd.buswidth);
  1000		if (err)
  1001			return err;
  1002	
  1003		/* addr part */
  1004		data += op_len;
  1005		if (addr_len) {
  1006			err = airoha_snand_write_data(as_ctrl, data, addr_len,
  1007						      op->addr.buswidth);
  1008			if (err)
  1009				return err;
  1010		}
  1011	
  1012		/* dummy */
  1013		data += addr_len;
  1014		if (dummy_len) {
  1015			err = airoha_snand_write_data(as_ctrl, data, dummy_len,
  1016						      dummy_buswidth);
  1017			if (err)
  1018				return err;
  1019		}
  1020	
  1021		/* data */
  1022		if (op->data.nbytes) {
  1023			if (op->data.dir == SPI_MEM_DATA_IN)
  1024				err = airoha_snand_read_data(as_ctrl, op->data.buf.in,
  1025							     op->data.nbytes,
  1026							     op->data.buswidth);
  1027			else
  1028				err = airoha_snand_write_data(as_ctrl, op->data.buf.out,
  1029							      op->data.nbytes,
  1030							      op->data.buswidth);
  1031			if (err)
  1032				return err;
  1033		}
  1034	
  1035		return airoha_snand_set_cs(as_ctrl, SPI_CHIP_SEL_HIGH);
  1036	}
  1037	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

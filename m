Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873733;
	b=qlBkWDi87DqIPtHtj+ji8ZrAOGVN8Xtk+wjGvsX2ouzVrDekC4caSUaYeDgG3b21ViOD
	 iE3yqmTOFxHzxK2Qm33n9chjy9KYcZdH/U9caDqas30rrjzMbV88Ii9vrqe1KNBXDCpHy
	 /pONGl9zXg+e/WSfZuDvR7cePFmMGWiRNk/k/GLB8cSYLt6lOvT8rn2Y+/tobUBWbVfsH
	 6IxEOpsodPoSkF9Dqa7knUHeLiKD8WysNW1dIM2DMuRXal461k36X8/MXJIdgOHjoJBEw
	 kM06IH6iDVuewjWG8Q7U3X+J/Jf+gEBQ1DYs1NGo49Y8gUvDsPjm/ywRR4epARqfUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873733;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CcqCi03aVtYzgzYlglJqvWzd5XkuGR3vinS+B56JBuw=;
	b=UZvJoHCpVISJZ1okGwjcAer6E2l+rABM79T8trso/M9dHPSZ35mZSryyUL5HqDFWyQlU
	 hY3OMpp7n5Qyr8qLcHgtmV/ICyARF5b2AsV2EEfkKIOgTAsqEsrfqKeDGU+Rgr//1SU/a
	 Jw16b2DRApAxnpZRqxL8gVLqhruY9zGgaIFOjfPhuPUAXYA7ZEjmtv+yWmnxoO6ZdOkOS
	 hXFNgtd5y5OwZEDY9Z+F4KsDb0kR1Uo92h3e4eJMpSADemp1LN7lzl2OExQD5yR09LRoY
	 O3p60wsOXGxIGXS1r2LOTPFA/anDxOVKIFZ/aZOGuv4OjICgmc5fXc546N3/WtJ5Jzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bs21huHJ;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B67060AE6EB
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 17:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B67060AE6EB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bs21huHJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797873732; x=1829409732;
  h=date:from:to:cc:subject:message-id;
  bh=CcqCi03aVtYzgzYlglJqvWzd5XkuGR3vinS+B56JBuw=;
  b=Bs21huHJD3GQwlzICcjGrLGVtEuaSXAq6XPcKc3OUleLEKMm7mHONWju
   v8eQ5iIxH3Luipk8g7svgPUdnCVsFsuSI6hi3GcZ3p3Lt3PT/OTxGcTYO
   OcVfgh6jSqKlch6T3tgejrfqD+np1q1LM4Wu9rCaC2hsJ+WofDzKSON83
   RSrAfUQdK/ecgkWPA/vXMOk/J62jIdbudBqDnIRVcB1bGfw1xpNkzpDI/
   GTXlhPHL0uveB07dBjbhMBDX8gO11dYxE1hyU8wUBrJ/kQWOLyHyiQBHl
   XmBlHn09wbF+APM9bKYyqvwbbBwCyS3xSn0ulEqzWjIyQ8tA6IuXei9HR
   w==;
X-CSE-ConnectionGUID: rES1m1QnT3Gfef3Baa6IKw==
X-CSE-MsgGUID: gJMLdidWTS2NJkC0m9P6Ag==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7033074"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7033074"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 09:22:10 -0800
X-CSE-ConnectionGUID: bj5Me2YBS42lDYFN0ZB3rQ==
X-CSE-MsgGUID: AhfYrEpHSreM3mfXc2ORAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19037527"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 21 Dec 2026 09:22:09 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfh5L-000000000SP-0dKp;
	Mon, 21 Dec 2026 17:22:07 +0000
Date: Mon, 21 Dec 2026 18:21:47 +0100
From: kernel test robot <lkp@intel.com>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Mark Brown <broonie@kernel.org>
Subject: [linux-next:master 5756/23168]
 drivers/spi/spi-cadence-xspi.c:438:43: sparse: sparse: unsigned value that
 used to be signed checked against zero?
Message-ID: <20261221181321.v2xr2emf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
commit: b7d724ff0f4ab6b5d3392938076f5914ecec12fd [5756/23168] spi: cadence-xspi: Support dmaengine for sdma io copy
config: m68k-randconfig-r2302-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221181321.v2xr2emf-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221181321.v2xr2emf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221181321.v2xr2emf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/spi/spi-cadence-xspi.c:438:43: sparse: sparse: unsigned value that used to be signed checked against zero?
   drivers/spi/spi-cadence-xspi.c:430:59: sparse: signed value source

vim +438 drivers/spi/spi-cadence-xspi.c

   422	
   423	/* -EAGAIN means no DMA was issued, so the caller can use the CPU path. */
   424	static int cdns_xspi_dma_transfer(struct cdns_xspi_dev *cdns_xspi,
   425					  size_t len, bool read)
   426	{
   427		struct dma_chan *chan = cdns_xspi->dma_chan;
   428		dma_addr_t port_addr = cdns_xspi->dma_addr;
   429		enum dma_data_direction dir = read ? DMA_FROM_DEVICE : DMA_TO_DEVICE;
   430		void *buf = read ? cdns_xspi->in_buffer : (void *)cdns_xspi->out_buffer;
   431		struct dma_async_tx_descriptor *desc;
   432		struct device *dma_dev;
   433		dma_addr_t buf_addr;
   434		dma_cookie_t cookie;
   435		int ret = -EAGAIN;
   436	
   437		if (!chan || len < cdns_xspi->dma_data_width ||
 > 438		    len > cdns_xspi->sdmasize || !virt_addr_valid(buf))
   439			return -EAGAIN;
   440	
   441		dma_dev = dmaengine_get_dma_device(chan);
   442		buf_addr = dma_map_single(dma_dev, buf, len, dir);
   443		if (dma_mapping_error(dma_dev, buf_addr))
   444			return -EAGAIN;
   445		if (!is_dma_copy_aligned(chan->device, port_addr, buf_addr, len))
   446			goto unmap;
   447	
   448		desc = dmaengine_prep_dma_memcpy(chan, read ? buf_addr : port_addr,
   449						 read ? port_addr : buf_addr, len,
   450						 DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
   451		if (!desc)
   452			goto unmap;
   453	
   454		reinit_completion(&cdns_xspi->dma_complete);
   455		cdns_xspi->dma_error = false;
   456		desc->callback_result = cdns_xspi_dma_callback;
   457		desc->callback_param = cdns_xspi;
   458		cookie = dmaengine_submit(desc);
   459		if (dma_submit_error(cookie)) {
   460			dmaengine_terminate_sync(chan);
   461			goto unmap;
   462		}
   463		dma_async_issue_pending(chan);
   464	
   465		if (!wait_for_completion_timeout(&cdns_xspi->dma_complete,
   466						msecs_to_jiffies(CDNS_XSPI_DMA_TIMEOUT_MS))) {
   467			dmaengine_terminate_sync(chan);
   468			dev_err(cdns_xspi->dev, "SDMA %s DMA timeout\n", read ? "read" : "write");
   469			ret = -ETIMEDOUT;
   470		} else if (cdns_xspi->dma_error) {
   471			dmaengine_terminate_sync(chan);
   472			ret = -EIO;
   473		} else {
   474			ret = 0;
   475		}
   476	
   477	unmap:
   478		dma_unmap_single(dma_dev, buf_addr, len, dir);
   479		return ret;
   480	}
   481	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

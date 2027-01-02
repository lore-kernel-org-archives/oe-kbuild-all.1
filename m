Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885391;
	b=k8vX53lDKksKsELyzME8tewoohCggQKHeneRD3HU24nyiK2OiVGuoylXToJ5AAzS9wLz
	 Zwz7fB58nCSnrUIzHAayg9XWTMAAuUheDsf8DUMGgItZgbvSpxT5Y0B95+HKOTCJXE4WC
	 RJYyrP+i7j0tHJjFztnKiIHL+BaZ/isSfAGjMwVxn+aQVfzV97sZl2TpdvKuCo4x0qDSW
	 fOBDmbdQCqXuT6HKi1t7TBP70F4HHBlyRu/P77bZ3++oLdgugkd2TovIy0g06XsDLCSu9
	 CnvU6CBkFQEU8x7v8GPxehSUzT5OL7Pd8FRXLwBDqb4CnymW9g3+A/ZmNeEh3fA0B+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=H2wRcS+0x448IULYOkvH4QYJZmmWl8fhB3kSF6YSlVE=;
	b=nd9w/KExmQ7BJ0hRMwCR3q9bLmu58PatZa9paFlnUDSLtRTbUYY/C54EKNSJY7fmMtCp
	 8Aw2rKHmPRiM4IhIwyxg/H0ZZLCkC+XJ9R7T37ZPABjPCTO9cbG821Sp804i4wdVyoAPt
	 UKv/PRZ/zdfAde+7a25KnZRqruEmUgJtV8nd8GYoY9xpXkNSQ37yRu/LYVQJn2g7f/qXv
	 xLQNhvEZxzG3m457VIpv5XnKQ1YXUD9EkwuBPftJbf7ap/OKbxyzUVgFjW8Y5PIDk28xD
	 c/24joz7o2M1FAk4kMXUYjbst7Pe9t44tTCbuIKVXDNtR/nBh0MLYN9t96sXGTy1Bkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OGQfl9Bm;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1655D606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 10:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1655D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OGQfl9Bm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798885390; x=1830421390;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=H2wRcS+0x448IULYOkvH4QYJZmmWl8fhB3kSF6YSlVE=;
  b=OGQfl9BmnvCKc5EoZP+3hAKdcsxE1Y9K/5/1nl7iollLwRI9Q3WAMYgK
   Yhg6tR4iX0k3H7YW0VzZY4C5uzxsXuzpWiuv1zR7QXsjOWmfojZlC67bf
   2+9ERANRNSC8vQk8W5F6p9+Wfx+8wkaE3O5xIInp+Zh+o4Nq8lXLBoQMF
   jyFvW6QMZvHMU33oZVWvL68F+QGETtV2qY0BDLZXZNs4kuQiiyEmegwLG
   1kE6uWIEIH0UdXkJSHnmOUJbGwmjuF0W7MUIga3/wkZUE+PWsXYG7uySh
   O0tzxfaUPEfMRgpQmZMgFMlflCAK74uTYmojxLSNkxRdPWX79KKC8m1EX
   g==;
X-CSE-ConnectionGUID: F1ug26gwTnSvXikBZGsJUw==
X-CSE-MsgGUID: bOuRmRntTZO5QcrCMbxWcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7616935"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7616935"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:23:10 -0800
X-CSE-ConnectionGUID: ezXDxDmUQb2Kg7d1+yzd5w==
X-CSE-MsgGUID: svg7l7p+SOGOFDEWqiLZtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="23155758"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Jan 2027 02:23:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwGQ-000000001ET-0cpi;
	Sat, 02 Jan 2027 10:23:06 +0000
Date: Sat, 02 Jan 2027 11:22:48 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 71/154]
 drivers/spi/spi-zx.c:429:5-11: inconsistent IS_ERR and PTR_ERR on line 430.
Message-ID: <20270102112056.MDhaggAI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   e670c28bf33fb8a93621dd2537cffbcac687087d
commit: 1382bdbf125f42b68a5a22fc58754196e31368de [71/154] zx29 qspi driver
config: csky-randconfig-r2107-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102112056.MDhaggAI-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102112056.MDhaggAI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/spi/spi-zx.c:429:5-11: inconsistent IS_ERR and PTR_ERR on line 430.

vim +429 drivers/spi/spi-zx.c

   391	
   392	static int zx_qspi_probe(struct platform_device *pdev)
   393	{
   394		struct device *dev = &pdev->dev;
   395		struct spi_controller *ctrl;
   396		struct zx_qspi *qspi;
   397		int irq, ret;
   398		u32 reg;
   399	
   400		dev_info(dev, "ZX29 QSPI Controller driver initializing\n");
   401	
   402		ctrl = devm_spi_alloc_host(dev, sizeof(*qspi));
   403		if (!ctrl)
   404			return -ENOMEM;
   405	
   406		qspi = spi_controller_get_devdata(ctrl);
   407		qspi->ctrl = ctrl;
   408		platform_set_drvdata(pdev, qspi);
   409	
   410		qspi->io_base = devm_platform_ioremap_resource(pdev, 0);
   411		if (IS_ERR(qspi->io_base))
   412			return PTR_ERR(qspi->io_base);
   413	
   414		irq = platform_get_irq(pdev, 0);
   415		if (irq < 0)
   416			return irq;
   417	
   418		ret = devm_request_irq(dev, irq, zx_qspi_irq, 0, MODULE_NAME, qspi);
   419		if (ret) {
   420			dev_err(dev, "failed to request irq\n");
   421			return ret;
   422		}
   423	
   424		qspi->pclk = devm_clk_get_enabled(dev, "pclk");
   425		if (IS_ERR(qspi->pclk))
   426			return PTR_ERR(qspi->pclk);
   427	
   428		qspi->wclk = devm_clk_get_enabled(dev, "wclk");
 > 429		if (IS_ERR(qspi->pclk))
 > 430			return PTR_ERR(qspi->wclk);
   431	
   432		qspi->rstc = devm_reset_control_get_exclusive(dev, NULL);
   433		if (IS_ERR(qspi->rstc)) {
   434			ret = PTR_ERR(qspi->rstc);
   435			dev_err(dev, "No reset? ret=%d\n", ret);
   436			return ret;
   437		} else {
   438			reset_control_assert(qspi->rstc);
   439			udelay(10);
   440			reset_control_deassert(qspi->rstc);
   441		}
   442	
   443		ctrl->mode_bits = SPI_RX_QUAD | SPI_RX_DUAL | SPI_TX_QUAD | SPI_TX_DUAL;
   444		ctrl->setup = zx_qspi_setup;
   445		ctrl->bus_num = -1;
   446		ctrl->mem_ops = &zx_qspi_mem_ops;
   447		ctrl->use_gpio_descriptors = true;
   448		ctrl->num_chipselect = 1;
   449		ctrl->dev.of_node = dev->of_node;
   450	
   451		writel_relaxed(ZX_QSPI_EN, qspi->io_base + ZX_QSPI_EN_REG);
   452		ret = readl_relaxed_poll_timeout_atomic(qspi->io_base + ZX_QSPI_EN_REG,
   453							reg, reg & ZX_QSPI_EN_BACK, 1,
   454							1000);
   455		if (ret) {
   456			dev_err(dev, "SPI controller failed to start: en_reg=%x\n", reg);
   457			return ret;
   458		}
   459	
   460		writel_relaxed(ZX_QSPI_SCLK_PAUSE_EN, qspi->io_base + ZX_QSPI_CTRL0_REG);
   461		writel_relaxed(0, qspi->io_base + ZX_QSPI_INT_EN_REG);
   462	
   463		reg = readl_relaxed(qspi->io_base + ZX_QSPI_SW_REG) >> 16;
   464		if (reg != ZX_QSPI_FIFO_SIZE)
   465			dev_info(dev, "Got unexpected fifo size %u\n", reg);
   466	
   467		ret = devm_spi_register_controller(dev, ctrl);
   468		if (ret)
   469			return ret;
   470	
   471		return 0;
   472	}
   473	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

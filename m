Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894815;
	b=kjg6X+cBsW7xVKxKQqq8Z5KvSJgtoGEVHPuefMhKS/ij0ZjsMZNIybOljkb/orEUJB6n
	 QzToDRMb6FqNwmXgew95NDinSZncRGW6/teHKgm4IwwSgp+EtA328TEfgWprp6Mo2kHmi
	 HOvnipaTYSL2Iegoz8AuipHhcmRDW8CQJmvCK1FZYpWP/GwWpDkXPUwRsfb4nFaFK6wdz
	 pf/2U4tdIgBB+vKFWArtk9xG7mq/y1bHpis5HK2Wg1LowpSvT8cVfg4PcNtHneyYkue8X
	 +cuIRGSO5A/JazculI5rtL0wDDqx04t5uAekQMmrPeqpHyjoGCAtlSgQp/o9RvL8Q2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894815;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=IJ6XCGhDag8cGfWOlm6GBT0i+zWb6skmcQWne8AdD6E=;
	b=ZYQ3myqu1ULj8fXQdhOvCDtvh4UzV6/YZ9Z3n40kXJqXUC458g2icodSxl88o3kq2yXf
	 haSj68m7M2SRcwqpxH8VrX/46bwta3vqqnK6Ezi9KR/hEQRuDRajCuzMs8A4H9aq+XIX7
	 JcDr+XlkyRcV8IQsS+wj4Izj8QQjcNfZKKlz9AsStXsPFWvc6a7gP8qTUDieE0Z0z8uNL
	 1oPZy0g+/D5Lmxff9Fu/iyI0dWNUswVo/LVnx/WeWWOH+hwetb6Vky80Lokna4SnwJqZd
	 4un2RwTFKPPCMTTHOT6vjL6BS5aZPME17vxl+HjBAJMWRHh6YBXGTxRuNmpxeLj1OMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDokMvb1;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8D4606A684
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 13:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDokMvb1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798894814; x=1830430814;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=IJ6XCGhDag8cGfWOlm6GBT0i+zWb6skmcQWne8AdD6E=;
  b=iDokMvb1Nlo8SblcCqT7K953o4gJnqVmFuefzCKMzIpZxXFXw+vgQRcf
   j5u4FQoVZonLX5xRTLPXaid1oGWqLJes4pPjRs0jmGw0djk+zjoqs3pT/
   nQ9BQlHMsSxb/GQgz9ZyHrAWtr3BcEqts0b603DYHfL82c0wCFU92b1B8
   oqvPfU94Ih8xyfXdYFXIZzfNasIyXagwTMWNXYhFZ/2E51xeaXBQKlPqy
   9Oi4l2bf75GeEzt5JKQbtWjGEth1CMFVwhIcntA5ORxVUFwG1w0wPq+FP
   xM/1WXz72VRo/6pPFWykLkTwp1GaatF54gE+MrvnTmkZQIN2xoUxkeuHp
   g==;
X-CSE-ConnectionGUID: NclUMGlwSN+KAMmc1Ferow==
X-CSE-MsgGUID: VDRMJEd/Trapv88CKsuuMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12013"; a="7624659"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7624659"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 05:00:13 -0800
X-CSE-ConnectionGUID: IO72CEMNSHK8K6gnnqPwTw==
X-CSE-MsgGUID: MnB0F146S1G9PgvEi5NIKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21189110"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 02 Jan 2027 05:00:12 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjyiQ-000000001Hd-0nWm;
	Sat, 02 Jan 2027 13:00:10 +0000
Date: Sat, 02 Jan 2027 13:59:21 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 71/154]
 drivers/spi/spi-zx.c:477:17: warning: implicit conversion from 'unsigned
 long' to 'u32' (aka 'unsigned int') changes value from 18446744073709551614
 to 4294967294
Message-ID: <20270102134851.Ux57UPYc-lkp@intel.com>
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
config: arm64-randconfig-r2301-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102134851.Ux57UPYc-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102134851.Ux57UPYc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102134851.Ux57UPYc-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/spi/spi-zx.c:477:17: warning: implicit conversion from 'unsigned long' to 'u32' (aka 'unsigned int') changes value from 18446744073709551614 to 4294967294 [-Wconstant-conversion]
     477 |         writel_relaxed(~ZX_QSPI_EN, qspi->io_base + ZX_QSPI_EN_REG);
         |         ~~~~~~~~~~~~~~ ^~~~~~~~~~~
   1 warning generated.


vim +477 drivers/spi/spi-zx.c

   473	
   474	static void zx_qspi_remove(struct platform_device *pdev)
   475	{
   476		struct zx_qspi *qspi = platform_get_drvdata(pdev);
 > 477		writel_relaxed(~ZX_QSPI_EN, qspi->io_base + ZX_QSPI_EN_REG);
   478	}
   479	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

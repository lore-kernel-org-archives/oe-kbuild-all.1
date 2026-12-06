Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556604;
	b=hRV05RxERp/rpvf+Tn9H+nvvg+ZkrDhM4sManF/2a2jATOFifCq49ciaxxBU9IAi2z7j
	 vGXFtsP1vChMvlfL24HFBhc9bqdY+yNApkaXBEzQYe/ytqgHR90Y77KQAe+eLGNDoKgcD
	 fvaIFUNQ+ktMFYziD9YMXqEMBH2EEy9SwjCxTVz+LLXqO16LP67+/JyFmx+TdJ2jcZnpa
	 S1V2JvoYFMl+mvvzeKRRVQYkH8aMBCmf5Z3CJWafCy5XuaXoAIaC23PedM/o4ZC3Dj3EK
	 kx+csMP6OtrVI3U/VEu8w1tVAIcncNBzhtgzbzSjtaPL/dqo5LoigAnBCC+DpYeyW+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556604;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0C0JAQDTGu2U1zQE9sgm+DoVNk2fSgpQFzmM/C9mYMc=;
	b=jXlO3eb3+UrdF4+wtDotH865nnkWBLGFJsbBWMsvQMn412EwYsO/xLmxIo9F9uT+ksfR
	 OqjmLgYMuQNs+sO0OMYGwzFAtdqRG2cr+ckm+MNTcYjCH1i4asBOPRmB5jrMt/lgbBOIv
	 VPG/e5wb/mbW09k58YVJ32hXDpaz2BQc5A7LOuKnVaZlJ/k/VvSyrW7Ohep+F5vjDODn2
	 HiYoASnBW4ENM2cNSosWoTF4yQTol7okMqxAxk3fEmQJvkcGyaK5NgvkyX1OPnEhl5Gnz
	 q7JKfgbTZbWLDwiOfX9EsUNQ+TNUV+hUalUAcPhn1vQU6yikAQxU+kqIgBKjsSQj/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRsKNHjt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1E1606A688
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1E1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRsKNHjt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556604; x=1828092604;
  h=date:from:to:cc:subject:message-id;
  bh=0C0JAQDTGu2U1zQE9sgm+DoVNk2fSgpQFzmM/C9mYMc=;
  b=eRsKNHjttfTgBKtNSD3eDUko0OwBndZOwHxjKRLF1LLYcWEc507Wxrgj
   5Df08uXgKfeP+hd1KRiaPFcpg7iL6HsKZb09uU5d0B7h7/TSe0l4WS/Da
   myhmY0pj0fFaIOQfIk28c8HMhfyt1AgEIP8Teoq65j5z8FYQ1/9oOwBMw
   u74m1TRYwOvivE98PZzEWGwb772a1PDtcjd8DLCGZbIEJlwrRJB+1NZ2C
   6+FrpuQRdf+TAM5pmYpnKYtLw0AkuqVABUAx+jg/IMmBkjABReFEfxoFU
   w9rozgChgcs/7CTbo04O0HKapcOdK+Y3Rvpt4aEibX5jyD++eznP916Rr
   A==;
X-CSE-ConnectionGUID: YDxKjJ8CTDCNKEmBIBiAag==
X-CSE-MsgGUID: 1I1t6z81QkadDZaadcFUgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455624"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455624"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:59 -0800
X-CSE-ConnectionGUID: NT0HP9V2QVereRohP5DNQw==
X-CSE-MsgGUID: x1NidHnhQKiitjXr/pJZ0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693676"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARH-000000004zv-1hWq;
	Sun, 06 Dec 2026 11:29:55 +0000
Date: Sun, 06 Dec 2026 12:29:24 +0100
From: kernel test robot <lkp@intel.com>
To: Swarna Prabhu <sw.prabhu6@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Martin K. Petersen" <martin.petersen@oracle.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Pankaj Raghav <p.raghav@samsung.com>
Subject: drivers/scsi/sd.c:4493:2-17: WARNING: NULL check before some
 freeing functions is not needed.
Message-ID: <20261205221937.31yCVBGD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   8e5ca834ee396006ec90fb3b9e404bdb5e3357d7
commit: 7179e626b76eb42f2529c6f6dd6ba88ea2445372 scsi: sd: Enable sector size > PAGE_SIZE in SCSI sd driver
date:   9 months ago
config: x86_64-randconfig-2103-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205221937.31yCVBGD-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7179e626b76e ("scsi: sd: Enable sector size > PAGE_SIZE in SCSI sd driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205221937.31yCVBGD-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/sd.c:4493:2-17: WARNING: NULL check before some freeing functions is not needed.

vim +4493 drivers/scsi/sd.c

  4478	
  4479	/**
  4480	 *	exit_sd - exit point for this driver (when it is a module).
  4481	 *
  4482	 *	Note: this function unregisters this driver from the scsi mid-level.
  4483	 **/
  4484	static void __exit exit_sd(void)
  4485	{
  4486		int i;
  4487	
  4488		SCSI_LOG_HLQUEUE(3, printk("exit_sd: exiting sd driver\n"));
  4489	
  4490		scsi_unregister_driver(&sd_template);
  4491		mempool_destroy(sd_page_pool);
  4492		if (sd_large_page_pool)
> 4493			mempool_destroy(sd_large_page_pool);
  4494	
  4495		class_unregister(&sd_disk_class);
  4496	
  4497		for (i = 0; i < SD_MAJORS; i++)
  4498			unregister_blkdev(sd_major(i), "sd");
  4499	}
  4500	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

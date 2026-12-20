Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795215;
	b=HlflHNYN6FFVXGLI29YKpHVd06LwCpvATMHIyTFeyAN/qcorZpukXXEB4hYwgnUnIfP1
	 InfTqu+3BiVuVI+8QuCgqk91rotrFlkQLIPk0zD4syfZazrZTirUG3892JSw34tc6v0+1
	 zbamBntZ/TMTUwRkqgQ5oLMNUPt0zp/o1FoXayNpBuxq0xWC6q7EclipH5so8Dlxzvjv8
	 SYbrMFYSIGsIkTOOhNIM2L5iubkD+LnTWcj/+2vdBVMTtc5dfEVB+NjUFSVldlDMT0TIG
	 YpWNvS0XD4mKF5YR+YnpK65u6LhUhdVTDmuKcKCyVwdMn6enhCWlC/eIyv0YOtkL8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795215;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lCk1IU7ss/O0cTOdJ68lhmzwhLa6IEKiylD5HVg5sIw=;
	b=Wrsa0KEOiG6CWHXppVI29vx0OHAATsBzDItGHso79aqrtM+OkmMafFuAxjEiFdZp/LVw
	 FUuwNbmSMwCz3xYqcJvAfHxUrMgpA8TTKeRpq5m8Az7k3htXfuJJ+jU2HbBZ1jaALHIQe
	 73ZYyLnUjCVE6xNsRgKOygBp+iacW3JDC0rvmQJyXJwE5qpNRlFZsCwjgfZRjmqTmA+K+
	 c3DkMqVaX0jp/vcMMsOgyt0XdB1C2IJleIQpBwXQLQZo2iY3QyOzi82g16cLqqWbhZMB2
	 jbEmYQYNWmOOEjUVZSqYRfqcRXvrz2FsLCx/s57mYczzPm+LGIvuqf/uZQO6NSjg15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgEwLzXE;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219F7606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 20 Dec 2026 19:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgEwLzXE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797795214; x=1829331214;
  h=date:from:to:cc:subject:message-id;
  bh=lCk1IU7ss/O0cTOdJ68lhmzwhLa6IEKiylD5HVg5sIw=;
  b=EgEwLzXE10uy1+SoWJxlPjyMVyjWpbP65dAayjCEal+aBM4sGEZwy2+y
   mbXRfaoC7nh9GMrmBS6A0VMhZVCMw3oDVH1pvQmITI44p0jW7+/J2bBoE
   Ah9KoOZ6l6MFXlfbgAipDytAWrdsrWZ4ubpEMlwxQV1OnuD6NnGCt/YyT
   pzWcnRVFDnGOM5qKXziIURgENjo2zfrCn+wXxkGhb9F9yHt3aoDaNeTTQ
   aPUIwIvOn7cnI4albU/XenVIyWvMjTEtBMk5Zb+8qbi5hloZUj2HeZv62
   +G7RDeVEJkBi17OcveS0fOQxMdKnGwTY/AtMSTZF+4lkMSXbl0Rnu0kyo
   w==;
X-CSE-ConnectionGUID: Fw2p8cG0R/aLnBej9so/rg==
X-CSE-MsgGUID: 1UyXqJgTSrS3lBmeNJCKWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6861859"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6861859"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 11:33:34 -0800
X-CSE-ConnectionGUID: j2Kczv7RTwSx4LOXV079kA==
X-CSE-MsgGUID: 0QdBrOnNSXOaShrneD7NNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18662008"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 20 Dec 2026 11:33:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfMev-000000000BL-2pUC;
	Sun, 20 Dec 2026 19:33:29 +0000
Date: Sun, 20 Dec 2026 20:33:14 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: oe-kbuild-all@lists.linux.dev, Vinod Koul <vkoul@kernel.org>
Subject: [linux-next:master 21606/23168]
 drivers/dma/ppc4xx/adma.c:1362:1: warning: no previous prototype for function
 'ppc440spe_async_tx_find_best_channel'
Message-ID: <20261220202817.HKodb7wz-lkp@intel.com>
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
commit: b83170c136094051e8a2838129d57cb039884149 [21606/23168] dmaengine: ppc4xx: adma: remove unused async_tx.h include
config: powerpc-randconfig-r2110-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220202817.HKodb7wz-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220202817.HKodb7wz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220202817.HKodb7wz-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/dma/ppc4xx/adma.c:1362:1: warning: no previous prototype for function 'ppc440spe_async_tx_find_best_channel' [-Wmissing-prototypes]
    1362 | ppc440spe_async_tx_find_best_channel(enum dma_transaction_type cap,
         | ^
   drivers/dma/ppc4xx/adma.c:1361:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1361 | struct dma_chan *
         | ^
         | static 
   drivers/dma/ppc4xx/adma.c:95:21: warning: variable 'ppc440spe_mq_dcr_len' set but not used [-Wunused-but-set-global]
      95 | static unsigned int ppc440spe_mq_dcr_len;
         |                     ^
   2 warnings generated.


vim +/ppc440spe_async_tx_find_best_channel +1362 drivers/dma/ppc4xx/adma.c

12458ea06efd7b Anatolij Gustschin 2009-12-11  1360  
12458ea06efd7b Anatolij Gustschin 2009-12-11  1361  struct dma_chan *
12458ea06efd7b Anatolij Gustschin 2009-12-11 @1362  ppc440spe_async_tx_find_best_channel(enum dma_transaction_type cap,
12458ea06efd7b Anatolij Gustschin 2009-12-11  1363  	struct page **dst_lst, int dst_cnt, struct page **src_lst,
12458ea06efd7b Anatolij Gustschin 2009-12-11  1364  	int src_cnt, size_t src_sz)
12458ea06efd7b Anatolij Gustschin 2009-12-11  1365  {
12458ea06efd7b Anatolij Gustschin 2009-12-11  1366  	struct dma_chan *best_chan = NULL;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1367  	struct ppc_dma_chan_ref *ref;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1368  	int best_rank = -1;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1369  
12458ea06efd7b Anatolij Gustschin 2009-12-11  1370  	if (unlikely(!src_sz))
12458ea06efd7b Anatolij Gustschin 2009-12-11  1371  		return NULL;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1372  	if (src_sz > PAGE_SIZE) {
12458ea06efd7b Anatolij Gustschin 2009-12-11  1373  		/*
12458ea06efd7b Anatolij Gustschin 2009-12-11  1374  		 * should a user of the api ever pass > PAGE_SIZE requests
12458ea06efd7b Anatolij Gustschin 2009-12-11  1375  		 * we sort out cases where temporary page-sized buffers
12458ea06efd7b Anatolij Gustschin 2009-12-11  1376  		 * are used.
12458ea06efd7b Anatolij Gustschin 2009-12-11  1377  		 */
12458ea06efd7b Anatolij Gustschin 2009-12-11  1378  		switch (cap) {
12458ea06efd7b Anatolij Gustschin 2009-12-11  1379  		case DMA_PQ:
12458ea06efd7b Anatolij Gustschin 2009-12-11  1380  			if (src_cnt == 1 && dst_lst[1] == src_lst[0])
12458ea06efd7b Anatolij Gustschin 2009-12-11  1381  				return NULL;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1382  			if (src_cnt == 2 && dst_lst[1] == src_lst[1])
12458ea06efd7b Anatolij Gustschin 2009-12-11  1383  				return NULL;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1384  			break;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1385  		case DMA_PQ_VAL:
12458ea06efd7b Anatolij Gustschin 2009-12-11  1386  		case DMA_XOR_VAL:
12458ea06efd7b Anatolij Gustschin 2009-12-11  1387  			return NULL;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1388  		default:
12458ea06efd7b Anatolij Gustschin 2009-12-11  1389  			break;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1390  		}
12458ea06efd7b Anatolij Gustschin 2009-12-11  1391  	}
12458ea06efd7b Anatolij Gustschin 2009-12-11  1392  
12458ea06efd7b Anatolij Gustschin 2009-12-11  1393  	list_for_each_entry(ref, &ppc440spe_adma_chan_list, node) {
12458ea06efd7b Anatolij Gustschin 2009-12-11  1394  		if (dma_has_cap(cap, ref->chan->device->cap_mask)) {
12458ea06efd7b Anatolij Gustschin 2009-12-11  1395  			int rank;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1396  
12458ea06efd7b Anatolij Gustschin 2009-12-11  1397  			rank = ppc440spe_adma_estimate(ref->chan, cap, dst_lst,
12458ea06efd7b Anatolij Gustschin 2009-12-11  1398  					dst_cnt, src_lst, src_cnt, src_sz);
12458ea06efd7b Anatolij Gustschin 2009-12-11  1399  			if (rank > best_rank) {
12458ea06efd7b Anatolij Gustschin 2009-12-11  1400  				best_rank = rank;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1401  				best_chan = ref->chan;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1402  			}
12458ea06efd7b Anatolij Gustschin 2009-12-11  1403  		}
12458ea06efd7b Anatolij Gustschin 2009-12-11  1404  	}
12458ea06efd7b Anatolij Gustschin 2009-12-11  1405  
12458ea06efd7b Anatolij Gustschin 2009-12-11  1406  	return best_chan;
12458ea06efd7b Anatolij Gustschin 2009-12-11  1407  }
12458ea06efd7b Anatolij Gustschin 2009-12-11  1408  EXPORT_SYMBOL_GPL(ppc440spe_async_tx_find_best_channel);
12458ea06efd7b Anatolij Gustschin 2009-12-11  1409  

:::::: The code at line 1362 was first introduced by commit
:::::: 12458ea06efd7b44281e68fe59c950ec7d59c649 ppc440spe-adma: adds updated ppc440spe adma driver

:::::: TO: Anatolij Gustschin <agust@denx.de>
:::::: CC: Dan Williams <dan.j.williams@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

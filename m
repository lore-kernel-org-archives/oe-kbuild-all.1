Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804609;
	b=aKauri/4oZhjoIHfhAPtf5A17PL7WeQLnqjAtOg65u9LaECY0KUK/z0hC/OFb3FE6KeM
	 7+3rM+QT5GTyeLcwDbGdnwhTg8U2H9QkWFtL/yUyy6TzsyHNIjoyqIjQuLbngh9AV73rd
	 QnDNbMRVV7CtkoZFyfau0nmkGwDkVZDbHy+spmc6HwVzmso/slxfxGbgbaaDgo8bYSyKS
	 U37663L/Pmam88vtVZoj2ZeDtE3rK/u7LhMv2+lEz0oy45UJwzrrVapkjqZfsJ/7KhPNU
	 UHil+4XWwwhDkw+8T7V3O7vt5Vi1+Ay03FHe4JPr6vJ98u7dg36Jul8BDvogWJ0WnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804609;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8eD3a5T+j1qP1hBipp/ebKuDTKcNujwt8F13314qKKI=;
	b=hnWY8RgLAaWF08XlK2klKFDqkqkdbiyRxioRpxajwxO41syyiGBs3uvJ6GsPKEWPjqez
	 d3dTPH6qJwyLSBuFl0JO3MnM0MgO9WOtcCCkvnlFaiA8e0q3p7j0rjI4AqA/UqjRIGZuN
	 IpIglXGopOgzryFcJIL6QZgZ8yZlYbUvZPpvcljlAFisaa3IEUhLwEf9gqQlXXWsEV+jD
	 vqAm3Uy+VNSlUUTjb4cHidccCPpRqdGF13D/Cv0zctX4XA78uSaMkjUla8hIedAzPc3Sr
	 UzrytKgNTZ/u+ga8eJ+45YdpFKdIv77eJkjomwU1LDvcPSKVNrCe2fvPSoJIWOJgZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WlWJFvZ6;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428D0606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 11:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WlWJFvZ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798804609; x=1830340609;
  h=date:from:to:cc:subject:message-id;
  bh=8eD3a5T+j1qP1hBipp/ebKuDTKcNujwt8F13314qKKI=;
  b=WlWJFvZ697m2cAg9zb2JyRyR2mUexjXkHdcxMm0+caQDUC0YuZDDm8XN
   8Wh5wPjKMBfr+f9X+NYUDPHd805ljnUOzYeilzvuSxzNPfcj4MGWNbAh1
   w6Nzb1HmvAoUzXFz1PmLZH63Dvc30f1oi6vFPIVat2DgZbPVfEyNxNTPc
   6AqKNBc+AUrKbFGsuyLn6r/TYTGtP/Mm3apaMEXyJVzYWKL9O1G+r5NrN
   Tw88O9D2Lg46zpRI+IjbXnFVoixatLg2uD0srq5+SKA7nZEGF/AJh82QP
   kO6A2Bj4vI54ZfP7k4SCB3EecnQPVaoU6fH3uFRyJuBA6bTgWv3PnGgJD
   g==;
X-CSE-ConnectionGUID: u4oMBeW8SF2YCJoUl3Oj2Q==
X-CSE-MsgGUID: owxAI0/qSD6Htc8oWuHhkg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7531379"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7531379"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 03:56:49 -0800
X-CSE-ConnectionGUID: +GB0vqcJT5e0AE+lSu1rqw==
X-CSE-MsgGUID: Q8Zf/858QNepRIFuyrILOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21392817"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 01 Jan 2027 03:56:48 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjbFV-000000000vr-2LrC;
	Fri, 01 Jan 2027 11:56:45 +0000
Date: Fri, 01 Jan 2027 12:56:34 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:pr/239] ld.lld: error: undefined
 symbol: mtk_xfi_tphy_valid_ctle
Message-ID: <20270101125402.DtE5jIxK-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: 4771e928e71f73a8c7bdc4f74a8d6ec4945f42f0 net: pcs: mtk-usxgmii: check link status and phy ctle before reset
date:   8 weeks ago
config: i386-randconfig-r2101-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101125402.DtE5jIxK-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101125402.DtE5jIxK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101125402.DtE5jIxK-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: mtk_xfi_tphy_valid_ctle
   >>> referenced by pcs-mtk-usxgmii.c:387 (drivers/net/pcs/pcs-mtk-usxgmii.c:387)
   >>>               drivers/net/pcs/pcs-mtk-usxgmii.o:(mtk_usxgmii_pcs_link_up) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292656;
	b=b9UZylkAkgvusqJCVvfhiG9GUNM0Oo7Ew57/DGV4Wiayo20T3T6vPBgm6G1wJQ/Ql4cQ
	 kDPVf8XY+uuHY822FN7MraTMkWmNke4zyOcVQWyXYW/uN692eNv3y75JZCG1xn/rQnW54
	 UCfVS2QsaO0dgXgoEdvOxvfpHBsvDOEN9a0PKIKfrv/XSt8Nw+NQb9TZflbIPzNzjpeUw
	 r1VL/sX+8Dcbg7yejJiXTcvUXU+osp+S5eOWHWnGUm1TsXuDjSwiHBt0Q+OpWHjBaomiC
	 99sEoaH6zthS/j1579JMuggwPXKeCdwlZv7kHXVyN+lb4Ma/r/IhXnM0n6V+SQY45Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=woTZbn6GMDBAM75c9VA2D4mdcERv/Af3SJYCFAuqlOE=;
	b=2qzhq9qxR7jhFfrYoheTRSTRxrP4nmRI9Au2VFKGcrJkprMurxJXuJHtYZI2IX7xM3MF
	 omTPSxsc5/g6obU0cey09yD1PqXZC6ALXGLO+LF+D60pCr009j1MiSdVWVZfaKh56EzVI
	 1pcFqIjUf2Jww50i6XFVrTcMerwVXmbuHS1SCg+rGsPw70wGPAwzKjfErM+leow1C8bhO
	 wa/QHu3debsIx4xQbjS3YSmKCf2KztBwBc/Ez7iC5U1HKKK4bLigjIFBnkviNGkWYeWhV
	 eUjr7qHBV1IXEzAkoFYI4pPnEfSK8F1kqrercclRmDREAnaX3OwSEccKPmWtqmupKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f1EA1x91;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED9E606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 10:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED9E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f1EA1x91
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796292657; x=1827828657;
  h=date:from:to:cc:subject:message-id;
  bh=woTZbn6GMDBAM75c9VA2D4mdcERv/Af3SJYCFAuqlOE=;
  b=f1EA1x919mlJ8/g0VaVrV0q4xWUBnwNzAJXjsGb1jDUto5djA60zHuLL
   UMo06XrU6BgpCEelU6ZVMNeExBDtybJJEzJXaQ36eWPmGbnlPYLNgaG2y
   NhB2nHESmVclcLtRZa67bLhoji2PlAD2VFtflpVaTlMOGtUXENqC8X5tU
   Kr0p4adwyxpXwDAvDB9EvYr6Zln/c1LdOBKdfyYnJnPS6MPhps6tdAFzy
   +TOp26Co6JTEgjw/1ei9c/FIDZ1t0VtJNoxGSKTOr6k7ztdjAizG6k+R+
   Uyz3hB6B7njWRgcBtj9qRio5jHtk856FFAnajz5pPWoCWhIXx+86HtgaW
   g==;
X-CSE-ConnectionGUID: K5MtnHBUS2Wdwhon643/Qg==
X-CSE-MsgGUID: XT5wF+BqQzKxjilonYxKsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5253137"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5253137"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:10:56 -0800
X-CSE-ConnectionGUID: cDIdIyIPTM2IpcfmD5gBUQ==
X-CSE-MsgGUID: xHox636IQ0Sh5xYfAI5f/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15531361"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 03 Dec 2026 02:10:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3m8-000000003fY-3Xh1;
	Thu, 03 Dec 2026 10:10:52 +0000
Date: Thu, 03 Dec 2026 11:10:37 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 44/91] drivers/uio/uio_hexagon_vtcm.c:68:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203110311.9eocjmHt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   759b718a4cefd3c5659c620e673e1b19ebff9b12
commit: a27821988c206668bec3f2faf1a236f5a68b4af2 [44/91] uio: add a driver for the Hexagon VTCM
config: hexagon-randconfig-r2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203110311.9eocjmHt-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203110311.9eocjmHt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203110311.9eocjmHt-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/uio/uio_hexagon_vtcm.c:68:9: sparse: sparse: Initializer entry defined twice
   drivers/uio/uio_hexagon_vtcm.c:69:9: sparse:   also defined here

vim +68 drivers/uio/uio_hexagon_vtcm.c

    66	
    67	static const struct of_device_id hexagon_vtcm_match[] = {
  > 68		{ .compatible = "qcom,hexagon_vtcm", },
    69		{}
    70	};
    71	MODULE_DEVICE_TABLE(of, hexagon_vtcm_match);
    72	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283171;
	b=QfnnCOX8Dj82ZIyXdlo3LKGT3Wr+SzMkYqDECpsKF/OF3aLIxHYvqSasAXZPetPNDhtr
	 pQMPAzUQ8l2JQtZmuEfw9EM7VG4+Ejn0nbd7vo/NENajfc6nJJ5XbeAaF8S8NP9+tDkFj
	 nFOqJO9KKraVAYq0hw2tx9j1xOcphlcywXBGS3MkEALZIhT5j/ZB5iQHK856BCKOxK7Sb
	 Ny77g4VW16BQp17U5u/nBc/RE14hffo2dQikyusZg2YHfmULthjrfNpDm1Y6HYWoESDsn
	 czRkeyfPRdXEQg9MAsrMN9ZgdhA8uTkyEJr02DD9WkdwzK3jwnLv0w0EiqiOn6M+DdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4xX6uT6id1A77WjMhEsvE0UElDDXh7aZq40SxcUjcUA=;
	b=1QfQFKlnPaQM7QKti4corTGqWXJL5Wf520uwXMaMmQOQIUI2Wr8E97OBheJAfkcstpx4
	 L5f9yheIaHbtlvbJuT5HPJXU10DSdHERLyU7hR2lT9rhUILCEXQyoW34CI4c1sm/XZFDo
	 PlSpJcgCUd7zNHIOPEj4RFnPRk8+FlamIDPLXLUcZHErdB268h5/VsHq2082jl7/TpPRI
	 YJk9AZLocZEp+Ux5kZr3NOej01HPgY4RvXSTNVO0gCZS38zkWMMOk85llz7NmhgGtwG07
	 4HGWq6nn6Y/0iEYFb031jg+F2WHlG5YD0goppgDKkA5HtQyWLaLR0dRqSmfePpQW1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=moRuTJzQ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC238606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC238606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=moRuTJzQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796283171; x=1827819171;
  h=date:from:to:cc:subject:message-id;
  bh=4xX6uT6id1A77WjMhEsvE0UElDDXh7aZq40SxcUjcUA=;
  b=moRuTJzQSBKEtgmujVlrSdFvsrJYjLyJQ1VD5hYPnJQCyfzPGzk2wehN
   OFOB5hlLaXceCY2XuhksDSxLtu0VSXDIMm24XIPdmMSg8Dn3zwdl0PWfQ
   uCW4XaaMGEEBSf1ESUmQiSsUCNRAOUFR4s53d15/RUYTjWQfwVQDDXXsK
   JRBwneWxZ5nVz08jE8xuGpI8Jl8Syyyiv0AhDRObZn3ICpEPqx5e9Kroo
   c2dEtTbM1BNH52trs8GerORVwklk1ysGWLCbSsHinitk0gOix2Tmg6hyr
   9Vzmj7SJlqpWC0/wXfy0l3DQ+gK8ZAMVKXhRwLIVZy7cB0M5uPYv8B+em
   A==;
X-CSE-ConnectionGUID: AhRWzzrsSvK3j5rvGZz9PA==
X-CSE-MsgGUID: P8s+yICRSLy1Xlgczi1kcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5244375"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5244375"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:32:50 -0800
X-CSE-ConnectionGUID: lGRNOetITi6C1bhvnKhNyg==
X-CSE-MsgGUID: vTVREhLYTLOBB/rn2+piZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13983951"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:32:50 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1J8-000000003ao-3Nac;
	Thu, 03 Dec 2026 07:32:46 +0000
Date: Thu, 03 Dec 2026 08:32:05 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1] Warning:
 drivers/dma-buf/dma-heap.c:59 struct member 'has_ext_ops' not described in
 'dma_heap'
Message-ID: <20261203082805.UZip6WMI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   78bc5f2de11f858814b20ace452a283cc9f52f68
commit: f92d53d5ce01ece5542a4943944d1d644eab2872 [1/1] ANDROID: dma-buf: heaps: preserve KMI for DMA_HEAP_IOCTL_RECYCLE
config: x86_64-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203082805.UZip6WMI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203082805.UZip6WMI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203082805.UZip6WMI-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: drivers/dma-buf/dma-heap.c:59 struct member 'heap_devt' not described in 'dma_heap'
   Warning: drivers/dma-buf/dma-heap.c:59 struct member 'list' not described in 'dma_heap'
   Warning: drivers/dma-buf/dma-heap.c:59 struct member 'heap_cdev' not described in 'dma_heap'
   Warning: drivers/dma-buf/dma-heap.c:59 struct member 'refcount' not described in 'dma_heap'
>> Warning: drivers/dma-buf/dma-heap.c:59 struct member 'has_ext_ops' not described in 'dma_heap'
   Warning: drivers/dma-buf/dma-heap.c:59 struct member 'heap_dev' not described in 'dma_heap'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

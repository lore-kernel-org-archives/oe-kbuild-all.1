Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293318;
	b=RUA7bbT9OPvb4gVtwOhrRtE2K0ebuJNaKeEYnBGPv8yUC0U4TWFL7LEW8VuFbXRBJXGe
	 VuUDe/B+BuSHmmOVZmb6DqlcQK+s9wuOX6gzrDXpUuAF4EGuoLGdrYsiGtICohMOyYt1I
	 OuTLhImQlAZinbueYG+JhN8ajH1Da5/oac5X4KIBXpmHqKNmtIS1ZMlnn6uoQMEaGshP8
	 lRTZ4LhEtEveIbWGB0N64bAaerQGcb8gB14vvlLzg2xwrRmH9ievHOaEN32h2SCX8CgFz
	 zO+jMhhm2LsFZu562ntoVigrLA/dFZidc1sWb/1gUHEw2xvAhWHV6SXDJuuV/ftfKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=00zWv50FpRg8zce+Dd8Tuy0AP+DQ2McSqjvFFK2Jslc=;
	b=1ftJNoa0SYm5aN5053NZ9o2BcYMb+CtukR5AlGIJY23xocDaWCwuMvTCN7t/IF3mfyM3
	 oV04GeLu+McL50/VOf3XvhiI/hc92jLVNuFiJqvi4kEsyG4hNtzRfZ4gYK1zm/Pkx/msu
	 he29ZQxNH/lpwpQQIR+/KqRsN142nFN9HFKLtuQI8GZTKNn9T21Eyhu1ttqgj+vEwB/Dq
	 feCKPleO3sBn0Tjb6KeU/qeVeEwX3jfCHPYlkuNltxR5xsXmA9mWFp8dQLPWYq1p3pT+j
	 V7zL21Rwooesnm+WE0oiLx+bzXhE1zCw3+14gbT4Iz5IvB9pn9RjG83g2MEtQky+5Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="V1HjQnd/";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1ED606A338
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 10:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1ED606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V1HjQnd/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293318; x=1827829318;
  h=date:from:to:cc:subject:message-id;
  bh=00zWv50FpRg8zce+Dd8Tuy0AP+DQ2McSqjvFFK2Jslc=;
  b=V1HjQnd/vuVDCO9nrUjSAVCUw3NWf4SbDRfnOKeKv8re6yxJTGd0Cb12
   YDQ5mM4Z4kPvjW3DuRoqc0Hf+8Y9iWQoianKL/jcKzkFBh7I+G/RyA+bU
   oNTNGh49uAVgJ/K8Qk/w9Mwlne7E8eBSx7mAmO8H5pYb4nb522bk2x76Y
   TUmwPaOsVoCBGVWSTqAtKJPISYIPMyc7013Tkb/X4SmSXNOqfXzNvfRki
   DH2HjFXupDcclZ2LvIyeM+1zbH2LX1Ek7JMpYJGgLLDT0/EvR+YWv50jl
   6eFtCzExzZCp1xfd0d3Dw9sDN1IX3fGLrzGF/ELZXzq06etqTrBBzP3+q
   Q==;
X-CSE-ConnectionGUID: F8FvARezSReQsKeL7MhcZw==
X-CSE-MsgGUID: C1DE/4D5Tp6Zu+UiXX0jww==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150852"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5150852"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:21:58 -0800
X-CSE-ConnectionGUID: vTcstxGcS8GJR0+VSpaw/w==
X-CSE-MsgGUID: g7d+YBrLS/eM6+rAUbN9Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13911149"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 02:21:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3wn-000000003fx-429N;
	Thu, 03 Dec 2026 10:21:53 +0000
Date: Thu, 03 Dec 2026 11:21:17 +0100
From: kernel test robot <lkp@intel.com>
To: Radu Sabau <radu.sabau@analog.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>
Subject: drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203111302.ktkJAvh1-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 40850443aa1239f71fc65b870a0f0ecd54e42c9d iio: adc: ad4691: add initial driver for AD4691 family
date:   6 months ago
config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 40850443aa12 ("iio: adc: ad4691: add initial driver for AD4691 family")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203111302.ktkJAvh1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/adc/ad4691.c:758:9: sparse:   also defined here

vim +757 drivers/iio/adc/ad4691.c

   752	
   753	static const struct of_device_id ad4691_of_match[] = {
   754		{ .compatible = "adi,ad4691", .data = &ad4691_chip_info },
   755		{ .compatible = "adi,ad4692", .data = &ad4692_chip_info },
   756		{ .compatible = "adi,ad4693", .data = &ad4693_chip_info },
 > 757		{ .compatible = "adi,ad4694", .data = &ad4694_chip_info },
   758		{ }
   759	};
   760	MODULE_DEVICE_TABLE(of, ad4691_of_match);
   761	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

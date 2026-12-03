Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280049;
	b=zsfJAEKkZ8DeX6WU0g0wNZkr0/0KlcLSGjJJejMsSyEAO1YdY+gILFmxUm2zRL+1zL8n
	 +W9BUGVz6kaCUT5YCzUYG7kY2HwhiHSEZhDVgl0j/Kj515NJXi++Uxs4yCtxLTiTWRvD1
	 Y/FJZ1PYeMKA+rt8DmbQdehp7+4m8n3w3R99L3n7X941u20MJ8jrxaRa89Tt45v22yEBH
	 MHMcETGsbTj4ZfIuETtA5XqDDNCTQo18iAjneiod8p/FpcBg5JzMdkjGbtBKDpuE8kIGh
	 8DPGCfhbscZwd0zSht+HaTQL28UwjRzznott78kIzOic/s5Vg4ROZ7HIWEBkfmEMoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280049;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JA8m6+n/tWJYGIhkVL+nDBls02QQKltqbuuIpo7dJFA=;
	b=PG2Goj8PbVTnHAzI+rjc5MAOH8Ms3BXMXtLKXslJlC4s/MWV3GH6Rwd7E58IVcqUTn0g
	 RySFSbch3NLcsfIYqVLpXJLuYlhDWB9OzNX+wju3qfg6knP5cq+A0pjfGveeXmylM+9io
	 Wac6Xy0CbMdX3fn8btptLgwdBnLyOkjaE7Qs2Q7RIYD0yAnODExAHGhCLojyu+NnLJDQS
	 lZtLqgOJYmWxpoyVyQLsKA8OuwJCVvxRXOHs6MXQdb5ne22H5LLe9k+C3QIK1ERstrTQE
	 KPIfmnfwrLmt4noqcjtO/eKW94bD7+4og/Tn2uRNT78vdefeKdlkgKheNcXixiqq01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dKJYZkRu;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB18606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 06:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB18606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dKJYZkRu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796280049; x=1827816049;
  h=date:from:to:cc:subject:message-id;
  bh=JA8m6+n/tWJYGIhkVL+nDBls02QQKltqbuuIpo7dJFA=;
  b=dKJYZkRujFM6qXjlrhmghNpPIi3/19SyzKlJjfI5rRH1Khh9ONT7Cf5K
   pEr7k2Q3RXttuXvh7kUAIKFHcFFFMBOfaZHI989d8AEcuAIVVOIJsYs5r
   ltug9iVGCmbOyIW0BXU2RaREimu7iGaktEIe+vgzP5j4qhkfEyIkDDELP
   Rwhk7Cf2nZyVw8WdjE1cw5pZBMEJDS9zxSbEXySD7tVpkQX0Pd1tyk5iU
   9ehRLy20lifdy40/nApnOAScqEp3AIGnfxHHbBOyD71Gdl9Ue6KDTG81U
   aqWhy86LJYD+iNp27E+RsjnJWrNhyywbvS1C/RSrr0ctP9UGNzlCLqsoi
   w==;
X-CSE-ConnectionGUID: /ZKA83KESz6FJg1ZFcTMyA==
X-CSE-MsgGUID: AftsC3JEQaG1yTbNOrbyOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234588"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5234588"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:40:49 -0800
X-CSE-ConnectionGUID: JOwtEnnGRpCuUH4arzTGCw==
X-CSE-MsgGUID: j9fm5bsXS26+0WA/oXeg+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14054531"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 22:40:47 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ0Um-000000003Z0-3Qiq;
	Thu, 03 Dec 2026 06:40:44 +0000
Date: Thu, 03 Dec 2026 07:40:24 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64 1/1]
 drivers/iio/adc/ltc2378.c:346:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203073554.8Z2Ivehl-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   9926e8117c0d11bab862d3b579195a8c12ced61a
commit: 469eafdc69a41d7edb5c957638865f9943a37a83 [1/1] iio: adc: ltc2378: Add support for LTC2378-20 and similar ADCs
config: i386-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203073554.8Z2Ivehl-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203073554.8Z2Ivehl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 469eafdc69a4 ("iio: adc: ltc2378: Add support for LTC2378-20 and similar ADCs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203073554.8Z2Ivehl-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/ltc2378.c:346:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/adc/ltc2378.c:347:9: sparse:   also defined here

vim +346 drivers/iio/adc/ltc2378.c

   326	
   327	static const struct of_device_id ltc2378_of_match[] = {
   328		{ .compatible = "adi,ltc2364-16", .data = &ltc2364_16_chip_info },
   329		{ .compatible = "adi,ltc2364-18", .data = &ltc2364_18_chip_info },
   330		{ .compatible = "adi,ltc2367-16", .data = &ltc2367_16_chip_info },
   331		{ .compatible = "adi,ltc2367-18", .data = &ltc2367_18_chip_info },
   332		{ .compatible = "adi,ltc2368-16", .data = &ltc2368_16_chip_info },
   333		{ .compatible = "adi,ltc2368-18", .data = &ltc2368_18_chip_info },
   334		{ .compatible = "adi,ltc2369-18", .data = &ltc2369_18_chip_info },
   335		{ .compatible = "adi,ltc2370-16", .data = &ltc2370_16_chip_info },
   336		{ .compatible = "adi,ltc2376-16", .data = &ltc2376_16_chip_info },
   337		{ .compatible = "adi,ltc2376-18", .data = &ltc2376_18_chip_info },
   338		{ .compatible = "adi,ltc2376-20", .data = &ltc2376_20_chip_info },
   339		{ .compatible = "adi,ltc2377-16", .data = &ltc2377_16_chip_info },
   340		{ .compatible = "adi,ltc2377-18", .data = &ltc2377_18_chip_info },
   341		{ .compatible = "adi,ltc2377-20", .data = &ltc2377_20_chip_info },
   342		{ .compatible = "adi,ltc2378-16", .data = &ltc2378_16_chip_info },
   343		{ .compatible = "adi,ltc2378-18", .data = &ltc2378_18_chip_info },
   344		{ .compatible = "adi,ltc2378-20", .data = &ltc2378_20_chip_info },
   345		{ .compatible = "adi,ltc2379-18", .data = &ltc2379_18_chip_info },
 > 346		{ .compatible = "adi,ltc2380-16", .data = &ltc2380_16_chip_info },
   347		{ }
   348	};
   349	MODULE_DEVICE_TABLE(of, ltc2378_of_match);
   350	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284433;
	b=wH623Z/sqWq43ATMqT3703SaLUv6HwF/gUFzQ7ZSHCZ6qDX6mtNifJYdKt2BN6wRiwty
	 z3M24BB3n67JekcgazL9zVp9njvQKJGTICHo/WU/SljLQs9DT4zZkLEqo2xvAdlvFLtZn
	 D7bO/kFTweeeMLxKLsqgxxXdENJlL+ayS1zBjpMpOkD3HyorxNgkxaZVJuZEwn+yRcWUj
	 SX+nfqUqrYetbi1cLGnaYRlHBpLR+9GrVMY4UfMmYk1BjhO88WCcACkJveBBCtiCuPUBp
	 4PwzEK+s9D8j6wPK4zHLcHa0cZ1k+CdZeVWTf7uT4xYhuiCuhKIniHdwmE+KkYAnoaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284433;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hyxfOVaqGOLLIJQjZHRfHUD6lyqw31RUyB10Whr8Fk0=;
	b=M15T7U4NFGj5BrrtBuJ13ZX+Rt5zde9v9YNVyMKh2GpXuKGq+ssFPL4sLtCdOHaDq2Mi
	 s22nceJDWAbMoxoFOkN7LX9TO4RzUStHNNGhYzK+oRhpIun6PcNzcOQvOVzWP0jRs8Vuo
	 IVYXXDMBZnqlBaCrJUdYoc7Xwb7gzCouSCHKsh3bALWxKog/fPX83tdqYU0Rc5MbeZvTn
	 rhTN8GDoEZ533bdkFr5w/ZQcPUL9V72QX80w0ujaQKfGWyZ8qdVh7GkULO/WhrkloxDuB
	 +O2SWUR/nt44BrKjKViHosaUV5sVFYDuFP1hnan+X/mE1mABdtKSyrYR31+AIKuR3LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCX4uZGM;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A4B606A333
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A4B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCX4uZGM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284433; x=1827820433;
  h=date:from:to:cc:subject:message-id;
  bh=hyxfOVaqGOLLIJQjZHRfHUD6lyqw31RUyB10Whr8Fk0=;
  b=CCX4uZGMgwcRDNff0kPHwnAqs6ZezGJkWwGtux5gBNMy/aVuqLuS7QpB
   QB0kxn45IoaDzb+BfnEAGnK+Lb5bnoYzjYAvyMvPz3Y9fUWOJd1RPAEKZ
   sK5BXu3nF+O3ImBqU+3ammDvVQf+HMFz4PbOH4MNj1uZQT2j48oZET3RD
   UrlFUHcvKR3CxynUzqq/0qJ8fu8Vidfi32YQe1Y+UvF7kza9UqUpRRlE+
   B1iM4oJDQ6VUaRZvpYYV1Ramg/+uZfDdTT+SYuD+0BTqugeAPd+Ilk7k8
   /pQ/1RL/C/eIRMi3MyyjE3QRj0gjJFnCoKttIEiFZaZlwdRq3yDb060YM
   Q==;
X-CSE-ConnectionGUID: kS9aLfHaRMO2yvtRLoHBPQ==
X-CSE-MsgGUID: 2EXvXWnYRt+HRD8D3OsfGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5239304"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5239304"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:53:52 -0800
X-CSE-ConnectionGUID: tyhPqCzgSOWBrslG/A9RFA==
X-CSE-MsgGUID: FHrnvaaxSNi7xmPaT7KlFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13989432"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:53:51 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1dV-000000003cY-24bo;
	Thu, 03 Dec 2026 07:53:49 +0000
Date: Thu, 03 Dec 2026 08:53:43 +0100
From: kernel test robot <lkp@intel.com>
To: Nikita Dubrovskih <testname142@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Guenter Roeck <linux@roeck-us.net>
Subject: drivers/hwmon/honor-fmi.c:26:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203084333.HcWdHxfL-lkp@intel.com>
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
commit: 9d5443e2cdaaff3df7c4c383b8656bc7fc9f4144 hwmon: Add fan monitoring support for HONOR FMI-XX
date:   7 weeks ago
config: x86_64-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203084333.HcWdHxfL-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203084333.HcWdHxfL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9d5443e2cdaa ("hwmon: Add fan monitoring support for HONOR FMI-XX")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203084333.HcWdHxfL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/honor-fmi.c:26:9: sparse: sparse: Initializer entry defined twice
   drivers/hwmon/honor-fmi.c:32:9: sparse:   also defined here

vim +26 drivers/hwmon/honor-fmi.c

    24	
    25	static const struct dmi_system_id honor_fmi_dmi_table[] = {
  > 26		{
    27			.matches = {
    28				DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
    29				DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
    30			},
    31		},
    32		{}
    33	};
    34	MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
    35	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

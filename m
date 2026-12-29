Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565466;
	b=K26tCsHQEJ6Rhmfv2uhRruRsHKrkgXYItkmYYt1eA3rl+FPYaSCBqoCne2cypNxjAyY3
	 FLltM4r50IkOZREE1Y/0tkOt0v++qTW3KAVT4Y8G6ZWJ2zGYtT1OOf48QGHtNDtTo3S6o
	 ToUTFVfvG6mGYLctq7QFIXXJdxd8hzX651TmbI5Z2TmRzHDAXuhpnclhboi/gNPvC4fwA
	 IZDyBoNgyuNjlj4OoeIYjxU1OqSx7OsjX1MFhE8MCH2lH+aFidpoqER9LYtqn/ViRMWOg
	 ozP47IgbLqxl+qIfGqDChObPW+a3LsLZWsoNQYnUs00Bma+9jyeBspVTqePHPKxqwpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565466;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=du2zt2ix21u4T1vK0SBbLWQ2PK9y47jJqxdSGf+fwdQ=;
	b=STYtoREiP33557LKVP0osa/iRoEKx115E+veOXTAtgbGK6CjmFMsk0gcirFrwbKW8Rwh
	 eoczFJSuLUSQ6/Cyq/+evRlMDVMpSHq9iQ9bsbYxn9+KZI4ZGIlWJGUxb6ETLMrbBoMCI
	 1FPEgtr+yqozB5qiM+5lPukFoKvrQZkNLqrksj5ow7p2CF4qjTbbIfMYCrRkgPsS/pAC/
	 Ikwcjxp8oRXZGFAODpXvx+eYZUfLfeON9aEMh/FV68mhc7qakGQykYK462khNscjJlP5s
	 XQ6sZWQD/xzWX8RjUUlGnhEiTRhS/ZvRLTW2WK3WiIZk0IS6KQPPYnfrjfjkjPy6ZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Inqf4ZFC;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF1E606A335
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 17:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF1E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Inqf4ZFC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798565465; x=1830101465;
  h=date:from:to:cc:subject:message-id;
  bh=du2zt2ix21u4T1vK0SBbLWQ2PK9y47jJqxdSGf+fwdQ=;
  b=Inqf4ZFCWGzTr+QQEpt1P3e4Vhhtqf692yDSUprKlRe4LhoaaH1SVt8d
   9Md9WDSEz1P+V0q5dIXF6XkNe6kbrcMmBc9/7JGBuS3irnYjxauqWB12X
   AqRFIrjoOT17bBJxZFyAsoIuYDNxIuwdTUXZzVO9dUDDYtNYuWrvm6hXx
   tfWA/gJTOcexaEnlTqZKoABIqek1NNP5ia5lM4m7oiuvFViUJH1O99mcg
   aVKfz4//EYHETtpNgEHtb2hGzn/l0kUIregranZNA4FWUa0Tsmtpb2MgD
   LHSvRnPMUxlZWBHo0c96bFvgj2tuUtsBkButp8THspSuKXrsmoZ7/mrYi
   A==;
X-CSE-ConnectionGUID: L/M4HgBsRqetJ9NHUPEV9w==
X-CSE-MsgGUID: o9DM3EEWSnSSPTFBXtFW+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7096029"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7096029"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:31:05 -0800
X-CSE-ConnectionGUID: YWynh1jrTwqtdRccH1+DBw==
X-CSE-MsgGUID: dqjzYfW8T7GJEjyYBs5nPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="17311077"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 09:31:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xib2L-000000004Ht-3fe2;
	Tue, 29 Dec 2026 17:31:01 +0000
Date: Tue, 29 Dec 2026 18:30:47 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64]
 include/linux/pinctrl/consumer.h:110:10: error: 'ENOTSUPP' undeclared; did
 you mean 'EOPNOTSUPP'?
Message-ID: <20261229182744.1vs2yCGJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Mehmet,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   b005a88f9e27bddf428602c3d55996b7e80d04d6
commit: b44aec87658e5d1882503ad1208ebf0b052f0ac0 pinctrl: make the CONFIG_PINCTRL=n gpio config stubs return -ENOTSUPP
date:   3 months ago
config: arm-randconfig-2001-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229182744.1vs2yCGJ-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229182744.1vs2yCGJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b44aec87658e ("pinctrl: make the CONFIG_PINCTRL=n gpio config stubs return -ENOTSUPP")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229182744.1vs2yCGJ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:9:
   include/linux/pinctrl/consumer.h: In function 'pinctrl_gpio_get_config':
>> include/linux/pinctrl/consumer.h:110:10: error: 'ENOTSUPP' undeclared (first use in this function); did you mean 'EOPNOTSUPP'?
     110 |  return -ENOTSUPP;
         |          ^~~~~~~~
         |          EOPNOTSUPP
   include/linux/pinctrl/consumer.h:110:10: note: each undeclared identifier is reported only once for each function it appears in
   include/linux/pinctrl/consumer.h: In function 'pinctrl_gpio_set_config':
   include/linux/pinctrl/consumer.h:117:10: error: 'ENOTSUPP' undeclared (first use in this function); did you mean 'EOPNOTSUPP'?
     117 |  return -ENOTSUPP;
         |          ^~~~~~~~
         |          EOPNOTSUPP


vim +110 include/linux/pinctrl/consumer.h

   105	
   106	static inline int
   107	pinctrl_gpio_get_config(struct gpio_chip *gc, unsigned int offset,
   108				unsigned long *config)
   109	{
 > 110		return -ENOTSUPP;
   111	}
   112	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

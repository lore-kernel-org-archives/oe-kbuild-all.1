Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285736;
	b=z2p0X6Sj0DZpK2jwWAzQIpycwddl+t/o9Du7eajMzayM8z9MRgL8SF66paDoD9809jqX
	 1LwpnRxcuVHuTjIm1mbt+buAaWVnSCtllbRdTpDWu9W79Thgvxkldm9kNLg4R1ec5Q3Z2
	 +X/C5dOyK+5GLKn+aYBLroyjpZmYiSM15GDTKlBVmPSHB+bhaSbfzES3iZppSwl2YcuGB
	 pBbi8l34NPuaHjBaquCTjxdp9RpI0kYV13HDemDOs/F+5P3OM63/l23PAaf8iGxQ76AnP
	 seTsqhUSeYdUa3HO+kvpaFXZwVdcduMr+HMJeZezRdiCdaoCIKl4UHzJVGOI7JTKE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285736;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9BnoiTQv7uqhpUqfGESaxZpQB7MwOPmVc59IcJEusAY=;
	b=WY//kpDzn/wYXA21W69DfSTUB3gFQdYiaXNfPwHeU4SEh/kJEd44JDGQKeaGmWsc34+h
	 Fp17vrU5VGQqkZJDJyRit4/L4RUzLg+l1fcclQGyMhB2UOe1MpZK08pkclzaH4m+FBten
	 0OrxJaKHHwSq+Eun9T3Sz7rtvt2Bx1BXZbI3x4FwrHXiM+ieZr7Fcg5mH+5SWPHm7EJgO
	 2yVVbU1x8Nzrge2I8qQLErGvUa5IfORXh31bLE9FY3mFx8B8z+iiaC3qMX/szklXkrF8K
	 z44Y8Hb+DdMGAg8iYl1nyyu3qH8BxaS0WQcX5fwuuX4vZWWuukgfq189g7rfgU3Zbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CwVSxhDM;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2908D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 22:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2908D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CwVSxhDM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797285736; x=1828821736;
  h=date:from:to:cc:subject:message-id;
  bh=9BnoiTQv7uqhpUqfGESaxZpQB7MwOPmVc59IcJEusAY=;
  b=CwVSxhDMvb7pd7GqAU4/C+Q6Ymbw75mXz2lbYzre/F6+vOBge9U1emF5
   UNE9WVA2DMjqzVSL7vJClsI/DfQrD2AqK/w7Sp1ofT70H0TFlbIpyP3pP
   8qknGAYLPLSEFc2Mc8sM+32XOsQ+poLLMgvYr681EWbUIxsf9DbIZzhk1
   gu+EYQPSqIU7ZQ6k0TDmfX8lkScl7cbCCb+cJLK6ctZGpFNMu1bzs+N5N
   fEZRZ4Qq7R7Gb3bNEPzvo9Ku98x3a3+wMg97YUWhX3mN9T8JDI7Vf3gue
   LfHYwcWGGLVD+MCWBIRWhpmiYRVRk44+dkVflg//NrhZJZNsz5rnmfDh5
   w==;
X-CSE-ConnectionGUID: ydHFrAJnSJyXNba6TtUFRw==
X-CSE-MsgGUID: 5yPIUdgcQvWYMTCVmp6beg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6241872"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6241872"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:02:16 -0800
X-CSE-ConnectionGUID: QnwaNHPnRQ+rzMLw5xp4DQ==
X-CSE-MsgGUID: 9WKMd/CdTR+hUYkytpS+9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16707239"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 14 Dec 2026 14:02:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdE7W-000000002yT-3Mfk;
	Mon, 14 Dec 2026 22:02:10 +0000
Date: Mon, 14 Dec 2026 23:01:40 +0100
From: kernel test robot <lkp@intel.com>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: oe-kbuild-all@lists.linux.dev, Guenter Roeck <linux@roeck-us.net>,
 linux-doc@vger.kernel.org
Subject: [linux-next:master 20011/20828] htmldocs: Warning:
 MAINTAINERS references a file that doesn't exist:
 Documentation/hwmon/razer_pwm_pc_fan_controller.rst
Message-ID: <20261214225125.Wpb6sUs6-lkp@intel.com>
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
head:   18bc3012f24ca15c0650f707cbaf55e49d3d64f8
commit: 912abfdbb5a94413758371488dbcc66a8caabd78 [20011/20828] hwmon: Add Razer PWM PC Fan Controller driver
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261214/20261214225125.Wpb6sUs6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214225125.Wpb6sUs6-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/translations/zh_CN/how-to.rst references a file that doesn't exist: Documentation/xxx/xxx.rst
   Warning: Documentation/translations/zh_CN/how-to.rst references a file that doesn't exist: Documentation/translations/zh_CN/xxx.rst
   Warning: Documentation/translations/zh_CN/networking/xfrm_proc.rst references a file that doesn't exist: Documentation/networking/xfrm_proc.rst
   Warning: Documentation/translations/zh_CN/scsi/scsi_mid_low_api.rst references a file that doesn't exist: Documentation/Configure.help
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
>> Warning: MAINTAINERS references a file that doesn't exist: Documentation/hwmon/razer_pwm_pc_fan_controller.rst
   Warning: arch/arm/xen/enlighten.c references a file that doesn't exist: Documentation/devicetree/bindings/arm/xen.txt
   Warning: arch/powerpc/sysdev/mpic.c references a file that doesn't exist: Documentation/devicetree/bindings/powerpc/fsl/mpic.txt
   Warning: rust/kernel/sync/atomic/ordering.rs references a file that doesn't exist: srctree/tools/memory-model/Documentation/explanation.txt
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: Documentation/virtual/lguest/lguest.c
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: m,\b(\S*)(Documentation/[A-Za-z0-9

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

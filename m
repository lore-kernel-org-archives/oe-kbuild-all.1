Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935273;
	b=pCTGlRWh8oHkJBBaqQZKZJTJRwJkPkIwqXe6c226tEXPaORnKwQaaaxlz5RqTOftxIcW
	 blI6GlSbu/Qh+srjozVl6awgCRAUQbOeBlB8WjBsUDS6ZsfxAkdgw/sw9HWAhez8bKIU5
	 88YRFqx3uo9uZblHvpkAjbXsjVDi2CVwP/yJTyAgzzxYX8QzgVtwU7qNpKtZQaBbMUVld
	 ZMRApE3BczGvTknEb308eqR1LTz4fQEvJnI4SOor4GTNLJWWAUhccndG+eRzSCKDZLoMf
	 +5eqB5OZTnblI/ov1EnFsCNLfZZ9drQKYFpRuJYm5ZOAhxf/GeTEj7ooZmaI6c2FByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OQOvYNTNnI8i4qlQIIDt89V9JdUBR8g8ZXG0oJsZmPM=;
	b=xZ11fW7/taJrplraX2P56zPuAtK0QeZMy5vCCNkY+aUUvmX33t1m2xDgV58uD7IVlrqU
	 M/HmOtV209SXoIU8OLGB6r9XmrpDjdR4DlfvCBbXxVIuZlHxcPIqUyd767aYre3v/nkKf
	 5blTsMvi2tbOE5rwczlZ7y1gcAdqdAWHUuHN0xSCi7BQXqG0JkahKCLULQPLJ9uhSJxy1
	 4ZmjS/tQQtl7gzz87oguv+S7fyQ39mvFW35vInqn+7+XdhKNLBmz7dfpmgi3qR7N8xccW
	 gztoWbYyDjAc5x87aIAl3pJzvAK48cTZ3XmxdgWvUIJVu5qkkXm+trei0TOrX6AdcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AtgKz0Il;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5432D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 10:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5432D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AtgKz0Il
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797935273; x=1829471273;
  h=date:from:to:cc:subject:message-id;
  bh=OQOvYNTNnI8i4qlQIIDt89V9JdUBR8g8ZXG0oJsZmPM=;
  b=AtgKz0Il1OSiP77+SPJ9ZLnH4lxMSD/Jf4BnerpvZDt/vH3XzfVx1LC7
   cP/zz3nqP9CAvjEgLkRuvZZxRGR3HbTKYFjblJ8HtfN5tCUcz5sVovcj7
   pta4h9B9mxF+BxsPVxFV7LHxYUQOVl6qprLh5TCQPGGDNPiABDYujJeKG
   jjp8krBA3BWOU/rbZ3AOBmR7MDPLbMWI4FJ3Nq5odsz7Jfe1tHPPXtfxB
   JLy13IrIKLHyZ1u49PGIhz5wd2D2cxJI0o3mZ+DG/jc7b4oNm5oe/WVYt
   iGP4btfqJED2cNhFTLBJEzi7dQJMke9cT4mJyEMV7n2W8tZFqPExdrS9j
   A==;
X-CSE-ConnectionGUID: Zt161U+lRzi3CcUt5C0fdA==
X-CSE-MsgGUID: qweercIoQJ29IQlwnX96bA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6951566"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6951566"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:27:51 -0800
X-CSE-ConnectionGUID: TA6dwdliSGWHJrrztUwv7A==
X-CSE-MsgGUID: 2s7ISGCvQJCncPusnT+2KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19100398"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 02:27:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfx5v-000000000mL-2SsU;
	Tue, 22 Dec 2026 10:27:47 +0000
Date: Tue, 22 Dec 2026 11:27:01 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 109/198] htmldocs: Warning:
 drivers/net/dsa/mxl862xx/mxl862xx.c references a file that doesn't exist:
 Documentation/networking/devlink/mxl862xx.rst
Message-ID: <20261222112338.9Vle2Qfg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Daniel,

First bad commit (maybe != root cause):

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   7cd38be6ab23e7f2f816164cc05153570e6a8f33
commit: 4798b3874047ed5fac51d1dab92f1dd2f7453007 [109/198] net: dsa: mxl862xx: recover switch stuck in MCUboot rescue mode
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222112338.9Vle2Qfg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222112338.9Vle2Qfg-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/translations/zh_CN/networking/xfrm_proc.rst references a file that doesn't exist: Documentation/networking/xfrm_proc.rst
   Warning: Documentation/translations/zh_CN/scsi/scsi_mid_low_api.rst references a file that doesn't exist: Documentation/Configure.help
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
   Warning: arch/arm/xen/enlighten.c references a file that doesn't exist: Documentation/devicetree/bindings/arm/xen.txt
   Warning: arch/powerpc/sysdev/mpic.c references a file that doesn't exist: Documentation/devicetree/bindings/powerpc/fsl/mpic.txt
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c references a file that doesn't exist: Documentation/networking/devlink/mxl862xx.rst
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.h references a file that doesn't exist: Documentation/networking/devlink/mxl862xx.rst
   Warning: rust/kernel/sync/atomic/ordering.rs references a file that doesn't exist: srctree/tools/memory-model/Documentation/explanation.txt
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: Documentation/virtual/lguest/lguest.c
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: m,\b(\S*)(Documentation/[A-Za-z0-9
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: Documentation/devicetree/dt-object-internal.txt
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: m,^Documentation/scheduler/sched-pelt

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

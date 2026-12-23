Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056939;
	b=FhMxZxcjwh9R/fJ9imSPUhXCGJ/RGs+Hle83f+B1LJd5E6iyb3KIrWjm/u1QbgMPuA2j
	 DOEPxGT4YgiomzAOrtt9x3bXeZ6zRBDcaLSP7mVaOQqgjq21KgeoE1p3qSiyamN6wegnd
	 lVDOL/s5dQLaTvP9L1x1cIVB6EsjpwTMa2UzljhY0z+et0kPP5nYIKfqUf/y6yKQ1pMDd
	 iD7nQcunBcwX+Dz4K1EUPR/QoipTE2GiGblNVGDdnp9eC9Yogp4WCxeMUzqfpQhYQj6rx
	 dbThA4plJMwjDUU2uhbHO7N2yWQRVFHhIQQSQOGRNF2PR4MrPotH/VmMVBI4fQ4Nv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056939;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Og5tzc0krrBj22ZIvqnTIFebtolccSghYHCCE0cG2CM=;
	b=lMVQu11PxF7ZY4kkSd8MpTr72B2/bxLPn0+WFwiF0/BUerw+Vv1FNSWnk9FvYIsvKHDT
	 ve9DUfW5V2KERvHXnVjQuBH2Mr4rB2elykqP/W94bW+j6b+/ph2oDrJgaHpJR445wLoEg
	 H2ueqD4Z3CDiH9jVr5hPVBs6SeR27cdSSlvOPyvIL2r4qL3RvO80tuGkqKMg17v/2wJj7
	 hBD/ZH/s6RH3SR/yYzi4XYBGFDvhuhPoWfqnfDJxF4l0L4nN5U1zl6BjP43y0Wii1N8jT
	 7Vu/MHXqTQN7Tn7D71EYT7cBxH4K7hKdfg03fj/2N4zDh4ynGBMaKlFvo1BEaunRP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K5ze4G7d;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F16606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 20:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K5ze4G7d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798056939; x=1829592939;
  h=date:from:to:cc:subject:message-id;
  bh=Og5tzc0krrBj22ZIvqnTIFebtolccSghYHCCE0cG2CM=;
  b=K5ze4G7dgZVNGa+CVxHybQrhgY7btEKUBIW4ol6r19ERy63sxFb806KK
   jrx9YRefjuuRA9ym1ISc1sjUZarjHSjFBPEEf8C+Lzys13sgLbrr6DXOR
   sfgl0WpFLNetXAJaJZsgWdVVkP36AB6Ac+ROJY7gVgg9+bMROnL4UcWDN
   mU/2RstbqEgh27UiTC5LKsuKGN3Kd4T0CgsST606ieGOoWeXkTm9EGFPC
   c6WcxgZk6sraV4nsOFBENogxbdobu6lB0vp5hE62bhGIXV2hucId5R2M5
   WvK0xI25DhmEf+Lao4JEVOFoBKNx7TAm50Npnb06f7k6+hRMDiTeVsxmz
   Q==;
X-CSE-ConnectionGUID: c+/3kkwyRzy4tzE5w7n96g==
X-CSE-MsgGUID: fetuPD4XRVKKCNJQzuEuqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7039259"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7039259"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 12:15:39 -0800
X-CSE-ConnectionGUID: V7f9kAfVSRmtpsA1F/mweQ==
X-CSE-MsgGUID: SnX59ArASh2tyWjmU9ygmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19280684"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 23 Dec 2026 12:15:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgSkI-000000001SR-473p;
	Wed, 23 Dec 2026 20:15:34 +0000
Date: Wed, 23 Dec 2026 21:14:50 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/18]
 security/apparmor/domain.c:1350:12: sparse: sparse: symbol 'stack_msg' was
 not declared. Should it be static?
Message-ID: <20261223211128.xPB8SZKr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: e529ba349dee85d501dd2a509f2a676b922edc74 [0/18] apparmor: allow restricting unprivileged change_profile
config: x86_64-randconfig-2302-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223211128.xPB8SZKr-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223211128.xPB8SZKr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223211128.xPB8SZKr-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> security/apparmor/domain.c:1350:12: sparse: sparse: symbol 'stack_msg' was not declared. Should it be static?

vim +/stack_msg +1350 security/apparmor/domain.c

  1349	
> 1350	const char *stack_msg = "change_profile unprivileged unconfined converted to stacking";
  1351	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985377;
	b=ns+IJRI7XKSVnw5AIDQaYPToSwNoGtchqfPNDM9GGA4hoQURyJEgxJbRM5qxyiXZqwf3
	 j6jIZjSbc4xkkIaYEkSqMM4ShFCpmOLaMG7FbSADZrtbZmuqUW01x13B07kc013ArXvLe
	 X9/sTZe3blT/eE3KOVX874BqcRlP9DzC0MXr51GSJSgOi4QQ4cSCthrppyTN7e6v+sqOT
	 rIXqadVQL6xeELojCAcjlyeelctPydqpka+ZUyvPUm7jtGF3rBlUaRPa2SJjcL7wbLApo
	 IWhSocXxqfVbBQmdolipM/HwbvmUOiazlAKTk495/kroFpCllj/FGqTlDZ7D2wHcbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UmaEupKZyroLa6JwENGXGkFGMJ4XC3fbFnWiqkhjw9M=;
	b=AX5OUeeH5qpsMHC7VaD94qz197taZpWPuDMNMQvWxiKwjxVzjKjubvAjD/aREDpUMcZX
	 UtvpyQ1X/TS/F2NhzF5qwr6Cocaz+AilymlTh7KrLjXHJ01m6CcDwx7QV6Adv+aftt9CL
	 MEG+aUUul72mYXsWdCd6h5wZb6DzFYvRH2fhD4hFe38pGnTArH719Q/Mi6WZWfXT7b6jg
	 WjHOSWa4mQ/loEe3vX3/X4tHOgHlmm8hyvbkp9ZoNRnrIoGvCC+JZjDzA7h0aAB2gDwH/
	 JZXZXOrrI5zwd7Sr771ckG255eguWlMIDNOP+ZUT+FUQ6CQylbUY6yNERNkHbNpqgJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eCe4do4Y;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C005D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 10:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C005D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eCe4do4Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796985377; x=1828521377;
  h=date:from:to:cc:subject:message-id;
  bh=UmaEupKZyroLa6JwENGXGkFGMJ4XC3fbFnWiqkhjw9M=;
  b=eCe4do4YBFtOlMsfotOwvpdWjs0GCnHLt1+U/TyVf70syNvaqzY5bOnC
   BO5vxdYbJqui8NpJV/Bi3BIWDa+n6DGzhh1YdWack+SqXBU1GuMjm+SaH
   IbL8uDEZGi+3Byh5cWWsGEG7sOSBaonTS9AgzMQreaVA9DjrS/VuSlmie
   7SA6nYESuSyIUk79PaN9YHVmFnJGOzUfiENOCVdAUNtg7hxu7iWya5dLN
   Ken7P/FiXs9g303/QLge2W2pUkTlcLTDImct9iT1AXZTARvPfx//qkFuO
   jGn+55wHxNPpNe8VVzf+v1d/yvPDJp8bqO033IBKSMnQA66dtvER2PEPX
   Q==;
X-CSE-ConnectionGUID: BLTh5m0uTtaoIHdT+H2ezQ==
X-CSE-MsgGUID: MzO+MrMSR16fSfxbeC5LRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5982651"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5982651"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:36:16 -0800
X-CSE-ConnectionGUID: v4cYwG3pSS2fvU+TNA46hA==
X-CSE-MsgGUID: mJm5d2wMQui9YFTiZxEgWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15744369"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 11 Dec 2026 02:36:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbxz2-000000001tT-39gV;
	Fri, 11 Dec 2026 10:36:12 +0000
Date: Fri, 11 Dec 2026 11:35:34 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-p3s 1/1]
 arch/arm64/kvm/pkvm.c:70:3: warning: unused variable 'host_s2_mode'
Message-ID: <20261211113354.3nhlfJyK-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18-p3s
head:   b3012968cb2856f1a46ebaf01a99202369337476
commit: a834e9b6ddb8d401b3ded1fb0bf4906024f99228 [1/1] ANDROID: KVM: arm64: Add kvm-arm.host_s2 cmdline knob
config: arm64-randconfig-2004-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211113354.3nhlfJyK-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211113354.3nhlfJyK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211113354.3nhlfJyK-lkp@intel.com/

All warnings (new ones prefixed by >>):

   arch/arm64/kvm/pkvm.c:1063:6: warning: variable 'pages' set but not used [-Wunused-but-set-variable]
    1063 |         u64 pages, nr_busy;
         |             ^
   arch/arm64/kvm/pkvm.c:1807:9: warning: variable 'size' set but not used [-Wunused-but-set-variable]
    1807 |         size_t size;
         |                ^
>> arch/arm64/kvm/pkvm.c:70:3: warning: unused variable 'host_s2_mode' [-Wunused-variable]
      70 | } host_s2_mode;
         |   ^~~~~~~~~~~~
   3 warnings generated.


vim +/host_s2_mode +70 arch/arm64/kvm/pkvm.c

    66	
    67	static enum {
    68		PKVM_HOST_S2_CMA,
    69		PKVM_HOST_S2_CARVEOUT,
  > 70	} host_s2_mode;
    71	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

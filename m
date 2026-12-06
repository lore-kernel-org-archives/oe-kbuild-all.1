Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=iwWapw3z+Nnxe12itItkcAWcJ8Lmk2BQrb19RJtOK4cpm4meS0VR6GRWWXm+gzpZlx06
	 BdO5z/IjKCILG5/4BGoLcCe9O9yWI5SH17ecQOkW9QzKX93deDKGuKSs/zpZ726tN1edu
	 IE0/9oDr0p9H/lBKB7Rb+UAl1pyqo+hUcMJG/snWLEplJfCwcoaj3lPKLrlpHB8+VHwRo
	 5cYR9xPrFF/wIa/bt7Xaej6Cyevh3SA7sVZvtAI45kKCiRa5yFi+N+DS9xCDfKQqEYjTH
	 O4yzMKMXPwi+BPlhIPvjcqFDPJGZocU99CmUXPDe03WEOaPYucRSbXh+/XDaEqVhNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UOspgCNaiWAZ9SQmorcwa6h4RQgZ62z1V8WeDb4J75w=;
	b=ge3sJy7lEvln9VhTJuxq9BgaBHlJL957zMzmp+irNFLmI5ZyoltTV3BGCaqykucKpHyz
	 W2VaNSftQV4lC+4FoNf2JRtkzeu4/zt8auwdMeAMI8JYqftUH1zwbaSGAs+iUk6PA9qpP
	 OHjyCCLoL8+YjQZa6QFG0WOOJJJ3IdJv5iP3XmY958xUxozyMSUwKVl64WIqPRqJNopno
	 0x8fA/zX/wM71gI/vE27e710xgQWnGEiCWrRFj6MkJaV5KC0R8jdLjf3Nksr9vQHdOVdx
	 q/iNIxLZwUXadbrsTDv28AazcecvIhWpVWddM/UZhp3ahB1I8o4Su4o1DkLgD/p/6nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lWSklajM;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7C3606A693
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7C3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lWSklajM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=UOspgCNaiWAZ9SQmorcwa6h4RQgZ62z1V8WeDb4J75w=;
  b=lWSklajMS7KnmKDboub79+szKKOcMlvpmBTw/etANESCH5L/pdiUcTAT
   MZdOR/2tpQX3T8qn5+h+aHhD7gh+anPp0lBkXwVyYKkBDZXyFcfT7togT
   +vLRyoF23uW5ynvKkcu4RRHOnWJt0VeArfhlFHmXUcw4JIH2odjJ3yPVI
   X8eDx6bN2/Yt5AqHDsLQrFN1p07YBpTvT/ZADXdTdaQdr2+Sm4X257Qpz
   3DoPB76VlkYnYNQeqi9zttpsvS1i5uLLdOnIGDplXbr+EZoc+iIc7ZE9d
   tL4JRba9mPSb8UvYLfgk73N7vymGlDoq05fv5D6gsrWsJ03u1uIVUFwco
   g==;
X-CSE-ConnectionGUID: ASvp+v7iRQamTYeMs/ECzA==
X-CSE-MsgGUID: MEdomONhTUioFLlAGAauJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498639"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498639"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: XOSdnrldSlOBevQ+DuSmPQ==
X-CSE-MsgGUID: NVRTE6VGRF2Lc3a0Mti1rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804004"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004tv-0qf3;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:41 +0100
From: kernel test robot <lkp@intel.com>
To: Nemesa Garg <nemesa.garg@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jani Nikula <jani.nikula@intel.com>,
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: drivers/gpu/drm/i915/display/intel_casf.c:46:11: sparse:
 sparse: symbol 'filtercoeff_1' was not declared. Should it be static?
Message-ID: <20261204134734.brl2VjIF-lkp@intel.com>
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
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 515d1c895ffcd168b7b8b7bec1d6a2ec6edfe915 drm/i915/display: Add filter lut values
date:   1 year, 1 month ago
config: alpha-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204134734.brl2VjIF-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204134734.brl2VjIF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 515d1c895ffc ("drm/i915/display: Add filter lut values")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204134734.brl2VjIF-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/i915/display/intel_casf.c:46:11: sparse: sparse: symbol 'filtercoeff_1' was not declared. Should it be static?
>> drivers/gpu/drm/i915/display/intel_casf.c:52:11: sparse: sparse: symbol 'filtercoeff_2' was not declared. Should it be static?
>> drivers/gpu/drm/i915/display/intel_casf.c:58:11: sparse: sparse: symbol 'filtercoeff_3' was not declared. Should it be static?

vim +/filtercoeff_1 +46 drivers/gpu/drm/i915/display/intel_casf.c

    45	
  > 46	const u16 filtercoeff_1[] = {
    47		FILTER_COEFF_0_0, FILTER_COEFF_0_0, FILTER_COEFF_0_5,
    48		FILTER_COEFF_1_0, FILTER_COEFF_0_5, FILTER_COEFF_0_0,
    49		FILTER_COEFF_0_0,
    50	};
    51	
  > 52	const u16 filtercoeff_2[] = {
    53		FILTER_COEFF_0_0, FILTER_COEFF_0_25, FILTER_COEFF_0_5,
    54		FILTER_COEFF_1_0, FILTER_COEFF_0_5, FILTER_COEFF_0_25,
    55		FILTER_COEFF_0_0,
    56	};
    57	
  > 58	const u16 filtercoeff_3[] = {
    59		FILTER_COEFF_0_125, FILTER_COEFF_0_25, FILTER_COEFF_0_5,
    60		FILTER_COEFF_1_0, FILTER_COEFF_0_5, FILTER_COEFF_0_25,
    61		FILTER_COEFF_0_125,
    62	};
    63	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

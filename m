Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496805;
	b=EOykLdeL7WCU9BhFPZUTz2uH3wRTEadLf9tVI6wtJJsBWMzQQTFeiFM85/sCqhDIX2mU
	 Qg8hbwpczOjFX5oOUo/AUdCOqgmicWugcwskn80+v8t8rqvgyHT5gMYtDmtdBQgS+pyhQ
	 XF+gddiNBQt8wC2JpB2qNGaXp6FeSrB2xb8QIz0/js62IBp6znwVgh/fktT7fJmsPOmTB
	 fvVtivLPe3ili5f776TgNKNmYEciWn5muEhmP9olkoSuLoUJA90BeTpuA7aU9V/KUGyOO
	 AxG/l/M1yWa3it5SNtmI/lCiIwfD0LCZrIg7ZozSNpzfMaGnRnBwi++x6QuIu0uSXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A7Q9mzYFW7hp/KRJ8kOtYaEE8jM2xVnrce0HoUFlLGE=;
	b=w+foMrfIYObTnSjwSNLPKVYrXVF5nmpmAADZkpV7yUQ67dq2QUhFPzr2HU29fOEjUUKQ
	 U9zGxUP01OUGsuftl6E05enj3RSAOCqCjfw1dC8EX4PEytTwQ8Zfe88oE7rvUHBDhPfA/
	 WB71Tp18JfvIE8IYBowQcW4W8A5JxJeEx00GGRlWJrUh/DCMjLqdomTRn80ZXIDCz5QcT
	 dS3CMvQbU/cieyWcfb6sVTvv56UvN6CE/emNYTSGCkbnX6/DAcz/4oeZoNgiWhgYjmjy3
	 1JGDgXhcL38URvirwFO/U6ywI5YQMCobAs5S6MIIK49S3ErXLtL5ZhDJ0S2iefhwR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EWubGz17;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5749D606A331
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5749D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EWubGz17
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797496794; x=1829032794;
  h=date:from:to:cc:subject:message-id;
  bh=A7Q9mzYFW7hp/KRJ8kOtYaEE8jM2xVnrce0HoUFlLGE=;
  b=EWubGz17el9lHlVyfqaH4CCAMZ0K95Fwc2dgyztPrh/HrOCVDJz6Dh5v
   L4+qvdgivYK8Ps/ssGZQrj0LzSHmc2NxCLmPpGlvFxUH3P1TvbMHS0cHd
   C+eRpNEznA11V5a9a/8s8LGcYWgtEKZjO/VTMJOJX4ZzENAoxLOwT3IbN
   pdE96HUj3YQA9pe7TXhpzO5OGV5WrtGApA1p+nr1D7vjdufjMpeLlbqTM
   z4atK3Poqs3ALE+oygG4m/D1DxlPSLjErdMZYlWwTUN2/By3KV7KmLlJK
   w6bfC2KmlgW+6L2Z53vHfczLafLLHb8lk6rCCaA3gFAuxR73BadJ7tkEY
   g==;
X-CSE-ConnectionGUID: hLsk4RHyS1mN54M/XWS6VA==
X-CSE-MsgGUID: SIvv9N2JT+67sgwElPob9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6583194"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6583194"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:39:52 -0800
X-CSE-ConnectionGUID: 6cfZAMy3TSyB3vs9IOrQHQ==
X-CSE-MsgGUID: EvuISVtsRgKXZrZwjAnNwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17365280"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 00:39:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe71g-0000000046T-3jAj;
	Thu, 17 Dec 2026 08:39:48 +0000
Date: Thu, 17 Dec 2026 09:39:22 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/11]
 include/trace/hooks/power.h:32:1: sparse: sparse: incorrect type in
 assignment (different address spaces)
Message-ID: <20261217093532.2H6gzdWG-lkp@intel.com>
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
head:   50bfd40267b36426620a107a6ba52d4c80034fb0
commit: 965301889ae788e9942b8038208a4bde8f3a185b [0/11] ANDROID: GKI: add hook_v2 in freq_qos_update_request.
config: i386-randconfig-2302-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217093532.2H6gzdWG-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217093532.2H6gzdWG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217093532.2H6gzdWG-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/power/qos.c: note: in included file:
>> include/trace/hooks/power.h:32:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/power.h:32:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/power.h:32:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs

vim +32 include/trace/hooks/power.h

    22	
    23	DECLARE_HOOK(android_vh_freq_qos_add_request,
    24		TP_PROTO(struct freq_constraints *qos, struct freq_qos_request *req,
    25			enum freq_qos_req_type type, int value, int ret),
    26		TP_ARGS(qos, req, type, value, ret));
    27	
    28	DECLARE_HOOK(android_vh_freq_qos_update_request,
    29			TP_PROTO(struct freq_qos_request *req, int value),
    30			TP_ARGS(req, value));
    31	
  > 32	DECLARE_RESTRICTED_HOOK(android_rvh_freq_qos_update_request_v2,
    33		TP_PROTO(struct freq_qos_request *req, int value, bool *skip),
    34		TP_ARGS(req, value, skip),
    35		1);
    36	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568046;
	b=f1Kj1liLvk+8vfgrhg6OEgiav3rkbnTAosRwZLooNuFQnDvhF+kSq56bPfjSl4AdRLUw
	 3faasFkVDAzJHqrTIKiSDiC2MQoeT7AsZ+K++0PaAaEI9LONahBz7UWTuLcS/9GKcJyQx
	 cxM0m2SKkd34iU7YhK7lyg4rOZ3b2UriItGc8+GX5aKAdNhrf0Iqrv9mYe7vBC1Q0tZIN
	 xRCPTnHCLQoOe1I8jsJO4wUeynH+bRPROZdkv3Yg580ETiQBb4r46UDMvJSFPwB6yzBqg
	 qlczaPGzmRNk+lqZKV9kW/FfDbEBL03wD5ZB3yxEY46zoiyp5Q8wTrbZdWPa80aolVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=C/KDnulywf29JgvcH5CWvAsSz+gqCho2yskaglqhEI4=;
	b=D1PxX8NghEMpBLxMSSiuCmznZMNfiLndGbqhM0Jj9XNQksiWg476MNlIKEpk4c6c9WJz
	 6jTdzyGvzTA8Qj9TrAXn1C40PYM4CsyHqsSvB+ssbJ5WUYiZaYW7bYQ9BWO6fzGY1FKwC
	 i1ca8XduRvZgv+GdNJDY6Psclrjh5Lc4QvQXpVQhznNHF7a5ftbDcO/R0K+T3wq3PPPsp
	 VOx975bZ0PVAprTe6c5to7DhgfOedb0yGZCIrTgNpZOyt+0oQqO7/pZTuUqeZnyz2gPOF
	 9m6rx5FIdkfo/77tPZhL0D9oCztZGlhe1VKfVTOwR/alJkKMnoC+pJPFWUlFs5awCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eO3NTwZG;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09066606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 18:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09066606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eO3NTwZG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798568046; x=1830104046;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=C/KDnulywf29JgvcH5CWvAsSz+gqCho2yskaglqhEI4=;
  b=eO3NTwZG2sj0ceO+1+/qWVvmucluJQQBxQDKQ8WcWvDz96HBJyqgTioc
   0ygHcIYoIIOOJ5LcLHtKMr2Nw1PH+ec7Kwsh+e7VoovWEPCl+p0I5HhxR
   v9EMdkj7H4himJ+zKhwWp9hsVNNo1ceTR9xVELoY9NNcoPQ8GT9WKQ/J8
   ZglysRp7jgCECR38DdhD4hk3dj9fyC9wQj6UFdbLN/Lao+jeGDu2JHGrn
   RLEDC909rzsAEq7wYwPnON6fdkKlvmlQMmsHKiwCO8ODMyim66lyAiHZz
   DYxlhHrtQb/k6lv838+5kZD+gWXNcmw4TdUaz9/MhdWYormezs1T7UXbe
   g==;
X-CSE-ConnectionGUID: wJ39QgJ5ShGcWwnpwXr4LA==
X-CSE-MsgGUID: WQe9OYWySES+d+kdrh8tfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7417857"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7417857"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:14:05 -0800
X-CSE-ConnectionGUID: qvNdVUZUSNKRyaB1+Sw/wQ==
X-CSE-MsgGUID: D+9IC8wRTj6iO8VtH/asMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20428548"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 29 Dec 2026 10:14:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xibhy-000000004Id-1jNe;
	Tue, 29 Dec 2026 18:14:02 +0000
Date: Tue, 29 Dec 2026 19:13:06 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 62/64] Warning:
 kernel/time/timekeeping.c:241 bad line:     c->mono_base +
 tk_aux_mono_conv_max_delta(c->mono_to_aux_max_delta)].
Message-ID: <20261229190328.tXZpgIhi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   e8acf6dc4eb09f34d55db1fa93a8945f75107db1
commit: e41c948a667ca029e666f966a82abf4979abc34f [62/64] optimize range check
config: openrisc-or1klitex_defconfig (https://download.01.org/0day-ci/archive/20261229/20261229190328.tXZpgIhi-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229190328.tXZpgIhi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229190328.tXZpgIhi-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/time/timekeeping.c:241 bad line:     c->mono_base + tk_aux_mono_conv_max_delta(c->mono_to_aux_max_delta)].

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

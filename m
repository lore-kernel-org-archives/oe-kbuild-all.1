Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798213072;
	b=U6P34h2pRvBTopLxeF4PPVR5kxM0w+X586aC9M5xmfrwxGz8eH+64r+AKR2tQapReJjl
	 YV5SMrU3pqHOmAHowol0GzjHq9j7igw8bNuxf9TRCChxSkUwGcXECrvJY9e2FgXA731N5
	 784LkhB9jtEwcG1jAuHJFTTHakmbI0VgeiJMJ3BWYcZ5ZZzr6lcEtOYMzGVECS0cnIcWU
	 d7M+3M8EjKaC35lOs4hhYndKDyCawwYVwoPBn4H5DUy+psPF7bbo1oYDTBkpPYDQwOanv
	 kAJ4bbIU/o7y085IFcZ6gkx8Cue/PNXexoztYwiSl6993G4iQU3v6fN/eiZcvgIUTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kQES8weB/eVKNuVPvoFaTKEHRt6RFHYyIXonxRMdZ/A=;
	b=UW6Riz3N3Koh3eUMwLkOc1ozyQWxRJcifCdYm+rLVOQU7iJHy45j88k/lY2Ojlx2MCsU
	 pN9tCzgyJZ/fQR/1FOZx4IRVdzqf3wdL323eaUTKQ0o6cLeQWd6OwD9ZlRRE1V+SjHd8I
	 Kq1+lQABf5C+MRrrQo+2vRfhrvl9Nk/mLM1Rswt3Y0vw10fp6QOqyVjcd5NltFOwAcIxm
	 uh38cl1h3Obleno9y0Y/2H8DkjtDnzUOu6Ppxhv2KR+F9WR1RVBn7LMkhbTNZ/b6YDY0T
	 ZKoBxCSL5yt0EsP3mAyYv1E7Pozox06tV1TC97H9AyDiZtRtW0cMPqvszUKcgCXAQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DFR/O0e8";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E886606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 15:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E886606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DFR/O0e8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798213072; x=1829749072;
  h=date:from:to:cc:subject:message-id;
  bh=kQES8weB/eVKNuVPvoFaTKEHRt6RFHYyIXonxRMdZ/A=;
  b=DFR/O0e8FiTbJnt4pomnDjezfOZvK2lXIcay176i8K/Wk3e3QMXCCkLA
   2D1udpXi5jIkLmSuuKf+5Ogb0Ua7nEYWkxi3G+ihhs0sMesJqJ1GoFngD
   zF0/b2ircgUyi7Xt+mAU/0fUJIppke7ZbggEyxX/ALVFlfCh+SshxaXux
   Xk5aEzLvXn2y/09jDLG0+33DoixUDzvhJh+WLAiMDBhE8S/ZtcxBDq6UT
   z1uePoc7kjcbPAzLQLEbJNk+NDZWM1O7hS6Q7BYRftOW00symxjZeV6EV
   VxbU9cZDyrKcH3WcluoU542tqiZ68I2yWn66VMhKAUbkAVoR5JSlCs32O
   w==;
X-CSE-ConnectionGUID: 3hjWWrkyTC2K/jh1FZskiA==
X-CSE-MsgGUID: 5BJ1h8+XSymyc1KKr1E37Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7173293"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7173293"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 07:37:51 -0800
X-CSE-ConnectionGUID: UwXFjWLBS7CHlYN1wXbCAA==
X-CSE-MsgGUID: cMZr1CudRFmDqeYLvajLpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16389121"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 25 Dec 2026 07:37:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh7MZ-000000002Sl-05aP;
	Fri, 25 Dec 2026 15:37:47 +0000
Date: Fri, 25 Dec 2026 16:37:25 +0100
From: kernel test robot <lkp@intel.com>
To: "Levin, Alexander (Sasha Levin)" <alexander.levin@verizon.com>
Cc: oe-kbuild-all@lists.linux.dev, Mark Brown <broonie@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: [himanshujha199640-next:pr/1 6598/6703] warning:
 (FAULT_INJECTION_STACKTRACE_FILTER && ..) selects FRAME_POINTER which has
 unmet direct dependencies (DEBUG_KERNEL && ..) || ..)
Message-ID: <20261225163101.W8MRlSvk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/himanshujha199640/linux-next pr/1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: 6f5a8511fec16b9e6a9c19f2017015407e391ad1 [6598/6703] kmemcheck: rip it out
config: sparc64-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261225/20261225163101.W8MRlSvk-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 7.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225163101.W8MRlSvk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225163101.W8MRlSvk-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> warning: (FAULT_INJECTION_STACKTRACE_FILTER && LATENCYTOP && LOCKDEP) selects FRAME_POINTER which has unmet direct dependencies (DEBUG_KERNEL && (CRIS || M68K || FRV || UML || SUPERH || BLACKFIN || MN10300 || METAG) || ARCH_WANT_FRAME_POINTERS || MCOUNT)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

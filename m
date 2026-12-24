Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084255;
	b=sR+qepYr3wXKqvZllauG7cq7/fw0vwvykGWO9EneUjGYv1pf+uIVC4Wah1+TRYuOO/iM
	 y+2+dY6fnVDgXweKwjBGPpgDxkuF8181ysq9+XbvnfeVaegYOkIB4PCv/7VUXx1RpKUCN
	 C82AZW3YIlcKOW6szJ7+lfjpB/EhYUZcXo5yBdJN6Z5ppmxRkNHoceQgCLIrw3ff8f12O
	 zO3l5NY+dI3lVRE7sjTqGFpsA4pw8mZFA6V7KAu+jneK9NfBnedbLgdtCfK0AstwkdksS
	 0jIxGFEkQwK2pIUfXdlYspPnBm/aOteq5+Gs5TxJMH2ClQ1K9zU5aWyGGuovIfrqmdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084255;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PO1mtMsrHwQ9+dSJX6JNSU7wow51EqA37a6+fioMrgU=;
	b=iEhSGiBpL+pTUnfQMoTXUfgVrEmRk6uTDyWw4vClJRTJwKrjm0FEFEnuYTeHPzorRGQ8
	 TCbus8/1UlrsqN3FXdD6bMt2g4lCHSw9gSY519NzN5mnIe5jR/xJWPgPRuwe+wiov9nGa
	 74pL0YursI/kGAncOXfDHLZPbnCCcpvjLxULT+BFtmqdZakasXV93eBbvoKreVC+nFmxO
	 ZH73EN0LsDx37agPgLNVmeWfXYKgaxHnIfrkzFfLE4jGmnP06kZhkI2KjH7BjrmLXcN+O
	 7uQr7x8XLhPTGj2FxM1xUEG6ZZlO38b4XziHl0Bn09uu85O1T9quAfYtyFUHVGLbRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TN1LiE3i;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405EE606A33D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 03:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405EE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TN1LiE3i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798084256; x=1829620256;
  h=date:from:to:cc:subject:message-id;
  bh=PO1mtMsrHwQ9+dSJX6JNSU7wow51EqA37a6+fioMrgU=;
  b=TN1LiE3iQtRlBr2+J2nUh/jAxi8z2SierQP59mVM7heBaR2RgKlKfhs1
   T3FFT15X1F4Nbo82aKTnp2hqA22+cm5usJFOFOeWtko6BSFx/ECWJe8zr
   5ExXKTvAnJiaYhaf/7wdWDt0A/x5VqEl+azzHU9GTHOSO00L9RfOOrCTC
   Fn0D7mCrXG7g3ra+qS2uoADMS0U5BRhRhAQGVsROCbnElPEgFf9zI6Dnn
   ewcfI0PhoWNixp//ver10a7Vk3IEUQ6ih5lvXFMeAzl/NW3liqvhXwhsD
   nqA1sjKkCOjzemsWFUBSIHPKuWd+nooGOTgS+kpid+z0RVlSZ3cIfbDEA
   g==;
X-CSE-ConnectionGUID: e/Z8U/p4T76OXIdjtjMIfw==
X-CSE-MsgGUID: d2vil+5vQESWZna7UmO3FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7117338"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7117338"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:50:54 -0800
X-CSE-ConnectionGUID: 2zHWRSpXSzS+hw2yKO7VOw==
X-CSE-MsgGUID: 41qCl/+nT0ahSg6mGM/zmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19592497"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 19:50:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgZqr-000000001fn-3arF;
	Thu, 24 Dec 2026 03:50:49 +0000
Date: Thu, 24 Dec 2026 04:50:09 +0100
From: kernel test robot <lkp@intel.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Holmberg <hans.holmberg@wdc.com>,
 Damien Le Moal <dlemoal@kernel.org>, Christoph Hellwig <hch@lst.de>
Subject: hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x3ffdc): cannot
 reach 00007bf6_perf_trace_buf_alloc+0, recompile with -ffunction-sections
Message-ID: <20261224044806.ipappwZv-lkp@intel.com>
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
head:   902b6b938e50b59e47d86d701f9ad36f24d57a48
commit: 0c166619219b7b28b169b18f7bcad96d9f9f4d64 xfs: define a new xfs_zone_gc_chunk_class
date:   10 days ago
config: parisc-randconfig-r2107-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224044806.ipappwZv-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224044806.ipappwZv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0c166619219b ("xfs: define a new xfs_zone_gc_chunk_class")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224044806.ipappwZv-lkp@intel.com/

All errors (new ones prefixed by >>):

>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x3ffdc): cannot reach 00007bf6_perf_trace_buf_alloc+0, recompile with -ffunction-sections
>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x3ffdc): cannot handle R_PARISC_PCREL17F for perf_trace_buf_alloc
   hppa-linux-ld: final link failed: bad value

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

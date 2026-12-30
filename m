Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623053;
	b=ncoZxLYWcDxt17ikaL2+gDgD1FLDfa7v9x+y6ZhhpmQ4W2R1LkpyEh5+mEPUe2pCuOF3
	 rVj9ghC1RDYGRDW+BzO3mtBNG50KzetXC7lzwF7elLjp8w4G4ewBADEzR29x5ggDfxHo1
	 W0z9wcq0pPdXG9zn2u8P+OZnk/zV+H6rhhNXyBPUOJSXAYf6XaGUr9njdGmTw47LsLFEm
	 1ZizX+H5+PHXmfecGpPzhV//p/XTxMbPS3Rewmy86dQAz8wiAvjZ541RQWFCtgJDX8vmE
	 LGdKfB8buKaGHcCt8iGt9bemLytbXjnDzcQqL77JFG5+PSg7QHFBU3hfuvFzJM7WCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=VzkrWYWKR/OWeOUC17BdxeQ89u5vCpY2oXwt2VPhU8U=;
	b=5CLm1rE+hBng8JiVYdVL53+170Mj0dQbJUKdzR6Q1yGJzZNlob9PiCTjA1bNX9Rf+mu1
	 m3JyD8t8oh8C7sqCxRzK/caFGh0ExwvABIT1nV4DYuKP4berNlc7oCQa9/bxDwUx1PegB
	 PtMzsrXX34iMNnoXdxfA/fbop7qh9aaZF7PVdEo0lsaqCf1nmxiuMA5TdLdaSv1bPWefq
	 BeZUmry3L1j7MLzOO2V8o6LZS1Hk0X4fAvsWajbf8JTodEu93Sj+3C1sCh6Rk3KiQVTXh
	 TZ3E/mrzj/jhN6M1prvi/fdpec98pwW59H7HvmHt8OB4FRC2cKwTwIl0A+H/ZEJrXNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bX0ZQdv9;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C427606A335
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 09:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C427606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bX0ZQdv9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798623053; x=1830159053;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=VzkrWYWKR/OWeOUC17BdxeQ89u5vCpY2oXwt2VPhU8U=;
  b=bX0ZQdv9X8u/O7caf9NYzqlJEE+WWwS7RB5VnIqn502dcLHfHQWedz6R
   8HalnLLH/fSHNqqW9pu/7dIbwPxLFgYGSxGRKektZBWyKSRZVdFGi3/nm
   uC+dq5/mxknTkYzNcjGXIwu5exetPRVBAyIAltFjX0OLMGZt2BWAQZaAI
   W5yW8y7IgloOoOnhzi7+ihTCmPEZGEW2qCWgZa5TnG4yuGx12qucY18h2
   IKynZ/K9rnujVqCrBlwtYFMF4g8EUbUZIFuz4w7q1rOIJGxU/gw2yN814
   FBkprttx0j0HhObbyNs7hbWgAKZmNrLsvggo2ZJ/AIRkcxj4UD3YnJWAG
   Q==;
X-CSE-ConnectionGUID: fiK4Hk3BQ6O/Phq6kJqqeg==
X-CSE-MsgGUID: MwGpQTajQPinyD5RiYFnKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7437752"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7437752"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:30:53 -0800
X-CSE-ConnectionGUID: gqNwaEh6RuykiLfRL+XHIw==
X-CSE-MsgGUID: tT4xzQCAR5WGGtj1GZ9/CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22302236"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Dec 2026 01:30:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiq1A-000000004ZR-3Wvw;
	Wed, 30 Dec 2026 09:30:48 +0000
Date: Wed, 30 Dec 2026 10:30:15 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: powerpc-linux-ld:
 =?us-ascii?Q?drivers/gpu/drm/amd/display/modules/hdcp/hdcp1=5Fexecutio?=
 =?us-ascii?Q?n.o:(.debug=5Faddr+0x278):?= undefined reference to
 `__popcountdi2'
Message-ID: <20261230102248.rjzkUJkt-lkp@intel.com>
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

Hi Sasha,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 6a058de2c2fb44cd8576e0bff01b4cb1f2812f85 kallsyms: embed source file:line info in kernel stack traces
date:   3 weeks ago
config: powerpc-randconfig-r2103-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230102248.rjzkUJkt-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230102248.rjzkUJkt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6a058de2c2fb ("kallsyms: embed source file:line info in kernel stack traces")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230102248.rjzkUJkt-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: drivers/gpu/drm/amd/display/modules/hdcp/hdcp1_execution.o: in function `validate_bksv':
   drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp1_execution.c:38:(.text+0xb30): undefined reference to `__popcountdi2'
>> powerpc-linux-ld: drivers/gpu/drm/amd/display/modules/hdcp/hdcp1_execution.o:(.debug_addr+0x278): undefined reference to `__popcountdi2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

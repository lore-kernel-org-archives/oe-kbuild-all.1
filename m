Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229436;
	b=brg8AifAuRtPAhvvYrwpbc2ki3T9G12ZqCYlt3QSJN2f02KZRkyVzOAxi3+rNlADBlS7
	 rN5HsAEM0Cvk0htVpe7zOIT+EJN7ZBkiPcBfn5FkO548gCNn8jVwkPdwr0ROKhgxvEm37
	 zkf5F7rCjuKRepjb6mlNj7RiQ7+U2lN/jO5IS1AhtjqJv286wE2QTvtGRfc/mc8i9kMcT
	 6Bnid5w4pQHMqMhfwJZeYUSSKxvyGjOWwWnLHkjRRIrPgQ36S4aZvfjqFB36q1wMurHtL
	 aK7rC0bhBbKSGBHpH3BgHWa4A2eZGWqanJ8hEA8T2CBqgobJKsp1CtvIkCkom9ruh+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229436;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=z4g5zbc5Mo+SPOHsehNKlifFyLCxIfcffjrtE+CRsSA=;
	b=Z7VLSNgoLLxKBF2zLhkkeEeH7IOaErGcU/kMPFuKLtbKX2dPaP2xs+RRoqqxJtDjrr8V
	 KHGWJjR3J4cjyWg/tLd8VFi4FeJgvf28gJ8eu+1g+ApsreR62/laatKkfLT6KDWsT+uH+
	 Wg94FyGugZXJeRzQNx0PWmB5tPnNh0IM4RfO9eEp/KvZvagB1Lirwf5rrvDAG0Z1exfYD
	 6BPEt26smfdoV61DO4vBPelvgMgWtTD2AqEpkoBVCpKB28TwDSutLisEhyPX/lYzFn3C7
	 Py45n8jla/REo8PZYhyeAN/PpjU9M3MSQvz/bTm1vW9Pn0FajQzrVqsuC6Raat7DtzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gr5g01Yx;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DC6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 16:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gr5g01Yx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796229436; x=1827765436;
  h=date:from:to:cc:subject:message-id;
  bh=z4g5zbc5Mo+SPOHsehNKlifFyLCxIfcffjrtE+CRsSA=;
  b=gr5g01YxWosFJcgj7WXKWIbYJ2iZkkGBClrPMx1Ax8KWVoXkAoJNa/2C
   pJAZeXT09GHCRGhtzKKFoN/Cquk1MzisDWaZYKPY14PthAcf98xqY4vIp
   3ZupLfsp6B0T3XDGyxwTr4I+rKN+ZpLH5iEjXRA54NpHDu769Yfug+vIy
   2B1BkfzzQCflPMiAUFc9bMHtgEoRKX4Iao4jhxlfWh+xPgqHlWgpFwNPw
   XoNBgSi0CGRJnZYRL+nmTp94CKIHl8eBIWn4SBDgPtIeq1imXR0Gx2z1J
   2aa6vpavI4L3Se3WaiexQHLVvn7xNlgKgxiSSzMwOZEHgL0IRSa7XZlwF
   g==;
X-CSE-ConnectionGUID: ImLMRR7uSqu9du16OgNc4g==
X-CSE-MsgGUID: ldB6/nbVQAiFCfH6HHDQdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5070891"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5070891"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:37:16 -0800
X-CSE-ConnectionGUID: 7k13+YXRSLmFzbSHU04xhQ==
X-CSE-MsgGUID: wnD+28etTICtu2m0CZB+ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13366937"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 02 Dec 2026 08:37:14 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYnKR-00000000350-2zWS;
	Wed, 02 Dec 2026 16:37:11 +0000
Date: Wed, 02 Dec 2026 17:36:30 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 44/102]
 arch/hexagon/kernel/hmx/hmx_main.c:43:3: error: call to undeclared function
 '__vmhwconfig'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261202172624.YH9mASIf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: 189134ae330fa301cbb5b80ea78c659859608dda [44/102] hexagon: add HMX coprocessor context management
config: hexagon-randconfig-r2101-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202172624.YH9mASIf-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202172624.YH9mASIf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202172624.YH9mASIf-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/hexagon/kernel/hmx/hmx_main.c:43:3: error: call to undeclared function '__vmhwconfig'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      43 |                 __vmhwconfig(HWCONFIG_HMXBITS, 0,
         |                 ^
   1 error generated.


vim +/__vmhwconfig +43 arch/hexagon/kernel/hmx/hmx_main.c

    37	
    38	static void set_hardware(int xe2)
    39	{
    40		preempt_disable();
    41		if (this_cpu_ptr(&hmx_extbits_cached)->xe2 != xe2) {
    42			this_cpu_ptr(&hmx_extbits_cached)->xe2 = xe2;
  > 43			__vmhwconfig(HWCONFIG_HMXBITS, 0,
    44				     this_cpu_ptr(&hmx_extbits_cached)->xe2, 0);
    45		}
    46		preempt_enable();
    47	}
    48	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084253;
	b=R5ZWS4YtIA64hU1MbDE5EwPvFrP9vUOsbT35Fys/IVm/Lk5MQIZ2Q8oJ1PcvlXhSfDCQ
	 RJrUoIqOkl4yvyiI3DKa3tvZsK8ImFwxbvTkkjA+rCbSrg9zdDxdES7mqzKX5fG7t1IrL
	 heexuQUZ4CQeo9XIs+tlsfgvhhiui2YwnkEiOgvVNeRMqY2qb7QvM/JKZmzyETR/IIP9o
	 z3lOCFV7OsL0wRWFRzMzWCvdEf6mfYkl41w96N+xH/iFR6/kluqUbC4AXjJDYnSxAMQAC
	 YPfrJdLdu4NTqahHdBwV7cVb1Yo3ETzrezLJrtCTw9mehpBe4unBkzewMamznw00y6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084253;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sDE4Bsbjy2NrfEKQbzmOlb+DcLRQbk8xvlVQMlwjUZ8=;
	b=hWrKv1OReZe7JGHmMO9lOER7MgoOFfF9+ogaPEVNwTLZmtsnjYNiLfKLl8a+jttaN1Kd
	 n+bwCMxda2a63iGjgIwzgvw5kCoO9iLU7aUDqiH4QOtUwyNC+eVnF390VQGAi1kha0vHG
	 Yi0DCCBKi6fuK3TXTRfRMDVK/5bNaLRAH4gQzWlDEfqUpFTBZzWvhhbTMmrfNK7cn8Kpa
	 VKT3NA/5Ntiee1ZmS8ealYZMlgfwioz6E+R54oC/yJUKPnQE3W6F/nOeMh0Wbog8YGxp8
	 yf9w6qaGwkyEWvLLHk6D6J4lBohntdmIgsiQN27ptORQgaL8HgsBs1/Hi6gJ3YR4Cmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTEnZaZ5;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5290D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 03:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5290D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTEnZaZ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798084254; x=1829620254;
  h=date:from:to:cc:subject:message-id;
  bh=sDE4Bsbjy2NrfEKQbzmOlb+DcLRQbk8xvlVQMlwjUZ8=;
  b=WTEnZaZ5DGz22uoq/VP5yzvn+lP+U73HmSF1PPviyj3GKd6nzefLHYo2
   uGiZFrJ+hDpgDJtXMory1Oodt+U5WmNAeB4+TjBDkThD8DQ4F9kfKdqpw
   ORUOqMwz/C1USnNjtuQjk04p7hrWQqBzEO//mRXAns92ahJ8Eu70CT4EE
   4MbttU4csOYZt8HcmCGhGeRU8aE+gymg5cBXy+rvanelAySnZyU526Qwc
   Dd9NWyFynri4AtShN/qCe5u4b7epeUOZ8/UWbF7YpYh6mG5vcF1fP+/UX
   qQFXmCHxU87aBrUqW4rpTLCeBSvobolMvP8gfUd6I8w3Lknzcb74U7qMn
   g==;
X-CSE-ConnectionGUID: wjIU2T7vRU6YD8l9QNE+ig==
X-CSE-MsgGUID: MZV5wWGMSpmRGcsu1IBjbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7201715"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7201715"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:50:53 -0800
X-CSE-ConnectionGUID: 3z+myog2SgC+YN70k4F0gw==
X-CSE-MsgGUID: k8b9xqsOTESZX59oOZwimQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19537728"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 23 Dec 2026 19:50:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgZqr-000000001fj-37J0;
	Thu, 24 Dec 2026 03:50:49 +0000
Date: Thu, 24 Dec 2026 04:50:11 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18]
 arch/arm64/net/bpf_jit_comp.c:2368:6: warning: no previous prototype for
 'bpf_jit_supports_ptr_xchg'
Message-ID: <20261224044904.dpQ6Ge2D-lkp@intel.com>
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
commit: 44f6b01693b874ac5830b837dc04faf03b0d60e3 [18/18] bpf, arm64: Enable the inline of bpf_kptr_xchg()
config: arm64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261224/20261224044904.dpQ6Ge2D-lkp@intel.com/config)
compiler: aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224044904.dpQ6Ge2D-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224044904.dpQ6Ge2D-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/net/bpf_jit_comp.c:2368:6: warning: no previous prototype for 'bpf_jit_supports_ptr_xchg' [-Wmissing-prototypes]
    2368 | bool bpf_jit_supports_ptr_xchg(void)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~


vim +/bpf_jit_supports_ptr_xchg +2368 arch/arm64/net/bpf_jit_comp.c

  2367	
> 2368	bool bpf_jit_supports_ptr_xchg(void)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

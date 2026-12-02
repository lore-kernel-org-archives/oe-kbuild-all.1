Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225685;
	b=r5kzt2fM/G0zXDMDy1hR4IK2qtrSnC15uDGuhAF7ZZIpegnVcmCzrXf1AxU033+z8rP7
	 N8Waz0vAZ6IIblC4rfQXhxBmFZ8qF8K4O2xKciyQ8BQ0oSK82eU/7p2zUIwT4Mx2D/bej
	 UBVLCGBbyf891G6xbswrwihVwb+Bp0LXk1oAPqHg8iITy0ixGx0DR7YhKAcAb6neoZgTm
	 vW1DwtuQyFvrrYaY7UcQCNCZjqACt5/eEHxtjeabF067BD0ovLDBF4ocyrLrMDSy2fOaq
	 b8jl+lZrpJ6S5yaVYgu64r3yHrPXCGaDaSTWzZo/iTTKTJLGpzRRPqL3/JL3RhT3GDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225685;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Sc4B+6m+SEOJJRT5wXYMwZF5Z3OXIZRwQKbEK+nbo+E=;
	b=fSKH4f8xZGbyZo1PAd+WVorA95wkLJZvH8oPx25AhhFqpQDVRGh41XVpnNEUk3IVKnrT
	 KAckSiYqk/aJCGHkufzZmqx3btNdL0UlHFcc0a/pvC0mHmIu3o5O0h71fkSckbrVtz/84
	 Z7CaPEgdYf1rAue3LvSBLBoAekbsUTvp8PMJ7LHLsKvRM14ChFAxWg9UE2AyyGxpGDM4D
	 w4Z2R8/iUFHWMgWaCneG/WwmWx00i8wTNU8Js+qIAGVSq3f055jg/Ctgc3+tuxMfCi3XB
	 mVZr00AIBKthaxTBlahS0R0SqhOBseNlGj1KkWlbO3sa3mU/ndUmypeEXiout01A1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g7ualpa6;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62490606A32F
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 15:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g7ualpa6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796225685; x=1827761685;
  h=date:from:to:cc:subject:message-id;
  bh=Sc4B+6m+SEOJJRT5wXYMwZF5Z3OXIZRwQKbEK+nbo+E=;
  b=g7ualpa6T51XnBIFro/N8vm5rYmbiFbRNtjAU+f49xlRmBS5+BruM66N
   Efo/62DyPX6dYlK79DG/ypICg/qECMGP37snwpGcNm4+osaUJ/73iU+zT
   PznqOJc+8GtdnfVlNJb/7n/8P0jV5u6QJFcCfVpZ5jMrxymO4yUASEw9y
   UIQSf8JYIg1DLKv4QrvVBhCrCkTtSJvNoH5vuAZB7Qh+u3AmZ7E+t5w3R
   p7OStZepEsUSIYL7H4IjZ6Anj86bMbfDl7jv1iN4uo7Svccl7V1t6U+UD
   qO45GWrtgKqgF5ZrHArzgpRhLDsh+bPY9F/HwBlzCU5ifDOv9/5HfAFCs
   g==;
X-CSE-ConnectionGUID: b4jnr+RLT2yh2RlvAT3tzA==
X-CSE-MsgGUID: OAUszFy2TAufWwyMltQ7ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5151159"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5151159"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:34:38 -0800
X-CSE-ConnectionGUID: GfRV2m0BRIq8iU5x6n+dbg==
X-CSE-MsgGUID: x2DQo5Z+R8WdLF6Ci5mx5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15518276"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Dec 2026 07:34:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYmLR-0000000032y-2FAi;
	Wed, 02 Dec 2026 15:34:09 +0000
Date: Wed, 02 Dec 2026 16:33:47 +0100
From: kernel test robot <lkp@intel.com>
To: Amery Hung <ameryhung@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>,
 Martin KaFai Lau <martin.lau@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>
Subject: net/ipv4/bpf_tcp_ops.c:88:29: sparse: warning: symbol
 'bpf_tcp_ops_get_retval_proto' was not declared. Should it be static?
Message-ID: <20261202163128.Tol6r9s7-lkp@intel.com>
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
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 5ac77ae329400929f944437df6f5791467738409 bpf: tcp: Support selected sock_ops callbacks as struct_ops
date:   2 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202163128.Tol6r9s7-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202163128.Tol6r9s7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5ac77ae32940 ("bpf: tcp: Support selected sock_ops callbacks as struct_ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202163128.Tol6r9s7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/ipv4/bpf_tcp_ops.c:88:29: sparse: warning: symbol 'bpf_tcp_ops_get_retval_proto' was not declared. Should it be static?

vim +/bpf_tcp_ops_get_retval_proto +88 net/ipv4/bpf_tcp_ops.c

    87	
  > 88	const struct bpf_func_proto bpf_tcp_ops_get_retval_proto = {
    89		.func		= bpf_tcp_ops_get_retval,
    90		.gpl_only	= false,
    91		.ret_type	= RET_INTEGER,
    92	};
    93	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

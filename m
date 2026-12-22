Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944536;
	b=OVV0nElOJQ8xwFpPM+xpb4z6UoFSPOa13At7oKgKO5lVM/ItJgOJOiVYMzkNpHpmQQi/
	 Y///dRJO7v5jOCliYKRBAFGx9iG0YOGEJd7R2Mgni7BSbYAfqp/YCU6Z+L/1aFbqiZ065
	 jw9IhY2j3K0QrM0357atkAvgN+Kn+lXgQGNXvpk/l71PzpI2ud+Gy25iwwAYxjQqGhMKS
	 Q9sldE57Ax8uGPLH+Tf5eLATaZ3T4ZXY7gp5GBvhT/SUaxAmdupmmTAx4/C3GaYaUQqot
	 Eo6mQ9yD57OjF6MBA06nUdnCJUzUvOYfQBnKpdU5ktjSFlIt4E2Jtm8mYM8Zz/8A7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3dR67fw15bL9ujJjRb9s35OmY8Z/UDYpC+OE9YqunhM=;
	b=WZtxcIdUG0nkvUWdqkoXxqHUYBqHfMG8j7nvYCUmZhPFTrE2b26nJHQTDbUj6XZmDliQ
	 ECQ61SB3fBADeeuxBo7g5OArKMxDn4WvY+8b46Uv6WVvU05zwMwyEbt7P8h1JTmX7bjRo
	 BVkk1zG8mNGgYiLXnoC29IdNDZE2noZ9hH1OBGrhuV3mM9iW4d397iFlAgw62ltovtcD4
	 d0Czx1Vi4G04cmc9hYh7LMwaQiQdtZTzmnKUMftddiSnT8X5S4HHREpHwZnC7VC/4oh4u
	 X1BcrwkXm7wbwBbeaGCik4GJdrxHQDm/LVTQg0Zd5RwVdQ+yto8CmK6gyKFPjJRThxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iozCueqn;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE90E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 13:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE90E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iozCueqn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797944536; x=1829480536;
  h=date:from:to:cc:subject:message-id;
  bh=3dR67fw15bL9ujJjRb9s35OmY8Z/UDYpC+OE9YqunhM=;
  b=iozCueqnZB0VcbivsgYZYSOo/EtK1HU5jIQ1KsgaAy950fE8dZQ5dSwM
   yZQdRJGu/Uz6Zc8AiJxq9x5KgSX57KtAwWHHKY9thFL5BECnKeGhLfkHd
   z94kfs4lkwxV8UMOsfotQqUQRkdV+GpCnkDUdAf5ypOIe9nHsO0yeNba6
   yaEY8PhZz6dL9E3kCjNedwR3uM2TFDNGsVCEKw6GxV1H/4tieXdkhPVSt
   XwCnGO+XQPSG0/jXmu8A1OT16xyPh72UZjo7vEbQxnsfGoOmPRyYn3JOM
   MS4QqankKr0fDH2sNbfHmxykWZDX6gC/3KdALqHFKI5Wx0fFuM5Lha4iQ
   A==;
X-CSE-ConnectionGUID: OCe829rlTfCbWgcJmr5jnQ==
X-CSE-MsgGUID: Fi0FSFEuQ8eqiii0T66H7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6950937"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6950937"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:02:16 -0800
X-CSE-ConnectionGUID: lEizhMS8T8O5aLLu8Kub3A==
X-CSE-MsgGUID: zRH6r5oPR/+ZhgltQTF7eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16799594"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 22 Dec 2026 05:02:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfzVF-000000000qr-0bvx;
	Tue, 22 Dec 2026 13:02:05 +0000
Date: Tue, 22 Dec 2026 14:01:56 +0100
From: kernel test robot <lkp@intel.com>
To: Sami Tolvanen <samitolvanen@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>
Subject: net/sched/bpf_qdisc.c:205:18: sparse: sparse: symbol
 'bpf_kfree_skb_dtor' was not declared. Should it be static?
Message-ID: <20261222135608.n9Soo2NC-lkp@intel.com>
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
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: c99d97b46631c4bea0c14b7581b7a59214601e63 bpf: net_sched: Use the correct destructor kfunc type
date:   11 months ago
config: sparc64-randconfig-r2302-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222135608.n9Soo2NC-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222135608.n9Soo2NC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c99d97b46631 ("bpf: net_sched: Use the correct destructor kfunc type")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222135608.n9Soo2NC-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/sched/bpf_qdisc.c:205:18: sparse: sparse: symbol 'bpf_kfree_skb_dtor' was not declared. Should it be static?
   net/sched/bpf_qdisc.c:234:17: sparse: sparse: symbol 'bpf_qdisc_init_prologue' was not declared. Should it be static?
   net/sched/bpf_qdisc.c:261:18: sparse: sparse: symbol 'bpf_qdisc_reset_destroy_epilogue' was not declared. Should it be static?

vim +/bpf_kfree_skb_dtor +205 net/sched/bpf_qdisc.c

   204	
 > 205	__bpf_kfunc void bpf_kfree_skb_dtor(void *skb)
   206	{
   207		bpf_kfree_skb(skb);
   208	}
   209	CFI_NOSEAL(bpf_kfree_skb_dtor);
   210	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

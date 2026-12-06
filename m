Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=ZqNdiNGP6C8Dae2wD32IrN7vCiSDrn+rIvFLI4W6WdRhMTauWgwK5zFc6hLJB4UBOMfF
	 c0dCzX9UMH2Z3HarKHgc+CyKOTyaMq1ylxQF/F/yTjBadcacnTj5rtDgDjZ4ri3u4ROnP
	 46dRhzDXgTlDjew8op1c3zhkR/0nrl1FOB8fKRjQV9lk73dA3fIxqBmT/RBM3JCy0gVWd
	 tjUxObT+qfwb4911Z2JJTn3u17ChWkDxNb6ZcAKy7ZBWDpddaxxoLfIj1ok8jdKlVy3DY
	 xU86148vpE5l59JYyzx6HlUl2AaKb+WBIVilgexnYSHydSvagD7IG9H4dREUp+ETIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i6teRWrxNYqXz3Ky75m+UgsOPAMMr7tRClZPlbCWnB8=;
	b=2hZuAwdbp7UU3bqEmv4+VbP9Bm853COKi4Oy6oPnUgCSx+dCysURvuyncRiwJ9Zz0CKq
	 4u2KSZldg6WuVxhCkzLYVfHhBqD2RvXbuEianJAD0P08GWXmB2ZRoHloFpU8BCwm6IfQm
	 LCbUJoOsXMmgB+GZBAMdzB0KcYRS+nXH0sKhBzCDGir/ckXz7gkAYgTOSLWmzVS+wMn4f
	 4AX3IVu8pEUdFVR3NrgwIP+109EEs+bUYkRxkrIB8TYGmC+v1DU+Ej5jERmH07dCZv/r/
	 c27honh+Tu08hJQO6NFIrpnVqUOSIy73pgz/R+pqHHgcxsKcv2TOn6W50kU0zHRENJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CEVkyLNI;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6590606A338
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6590606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CEVkyLNI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=i6teRWrxNYqXz3Ky75m+UgsOPAMMr7tRClZPlbCWnB8=;
  b=CEVkyLNIh9Ch008v28v1Y4HsF6uuZcbI/3YeqA92fz1MnS/rWmbsquyH
   uT+BEAOSo+8yTy5Ba/mrJobBT7hguu0Bg29DDZUUjMZoDgA6/yzOy64ZN
   rUVpbvD/ozTE0jMoysCztzhYGRfki3oMTchcVjguXHe3xDHc074xLcK+3
   FGnhqXoLatNjwox4/jUbX/zUehOtw3UrgPGlW2fFjadv2ZmBtWAH+wre1
   Hlo6VMmvzSsyhpA0zeJyjsLV3/v9eCaT0zu9uOeUbGJgFQhw5LbxBog+T
   ZM4eOrWwD9yFDXVSnz19w/5ST3UTNko0UZtbifvfBwDhf/1p5Uin3ADu9
   w==;
X-CSE-ConnectionGUID: zK2NjxlmRPG0rTe/Bm7kBw==
X-CSE-MsgGUID: Hx1yF8K+TeOClhyb2Gr+Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393301"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393301"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: Qb0pGskmSSO9yO6bIhw6hQ==
X-CSE-MsgGUID: cUfQVFXsQk28g3vXcGwTvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930805"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vx-23tJ;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:21 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:xrp-ext 93/110]
 kernel/bpf/computation_graph.c:738:73: warning: suggest parentheses around
 comparison in operand of '!='
Message-ID: <20261205031811.qHI4HLju-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   173ab3cd17e4ffab067e2efa90f62f90891f1e59
commit: 9b9b5415ac0a4322d7a14a37966cf0d8d4dd7f90 [93/110] bpf: Describe a kernel path as a computation graph
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261205/20261205031811.qHI4HLju-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205031811.qHI4HLju-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205031811.qHI4HLju-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/bpf/computation_graph.c: In function 'bpf_compute_end_kfunc':
>> kernel/bpf/computation_graph.c:738:73: warning: suggest parentheses around comparison in operand of '!=' [-Wparentheses]
     738 |                             !(e->flags & BPF_COMPUTE_E_ABANDON) != pass < 2 ||
         |                                                                    ~~~~~^~~


vim +738 kernel/bpf/computation_graph.c

   710	
   711	/*
   712	 * Pick the kfunc that a landing pad calls to end an invocation at @node. The code at the
   713	 * pad was verified for context @ctx. The pad needs an end edge from @node whose kfunc takes
   714	 * only the invocation and requires nothing beyond @ctx.
   715	 *
   716	 * If several ends qualify, the choice is made in this order:
   717	 *
   718	 * 1. An end that lets the kernel finish the path, before one that ends the invocation for
   719	 *    good.
   720	 * 2. An end from every node, before one from @node only. Two states can reach the same
   721	 *    instruction with the invocation at different nodes, and one pad must serve both. An
   722	 *    end from every node is the same kfunc for both.
   723	 * 3. The first edge in the table.
   724	 *
   725	 * Returns the BTF id of the kfunc and sets *@btf, or returns -ENOENT.
   726	 */
   727	int bpf_compute_end_kfunc(u8 path, u8 node, u32 ctx, const struct btf **btf)
   728	{
   729		const struct bpf_computation_graph *g = bpf_compute_path(path);
   730		const struct bpf_compute_edge *e;
   731		u32 i, pass;
   732	
   733		if (!g || node >= g->nr_nodes)
   734			return -ENOENT;
   735		for (pass = 0; pass < 4; pass++) {
   736			for (i = 0, e = g->edges; i < g->nr_edges; i++, e++) {
   737				if (e->kind != BPF_COMPUTE_END || !test_bit(i, g->info->pad) ||
 > 738				    !(e->flags & BPF_COMPUTE_E_ABANDON) != pass < 2 ||
   739				    (e->from == BPF_COMPUTE_ANY) != !(pass & 1) ||
   740				    (e->from != node && e->from != BPF_COMPUTE_ANY) ||
   741				    (bpf_compute_edge_ctx(g, &g->info->d, e, node) & ~ctx))
   742					continue;
   743				*btf = g->info->edge[i].btf;
   744				return g->info->edge[i].id;
   745			}
   746		}
   747		return -ENOENT;
   748	}
   749	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

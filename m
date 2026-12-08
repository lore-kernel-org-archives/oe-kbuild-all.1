Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719940;
	b=DkHv0ZltVTjeE8Hlv8VAzR4tYZ1LJek2hT7ydR9+ql07d1k55WmJPCPcYKVW6vopB0M/
	 y4Y4P2+W/IqpyI9O82DUyMVh4wG6jqItMPuVMVpbl8QvdrVQyVq0Iz44/FSiAxDjU6Bvo
	 7P+0dODZQYUiL+3EE9NC+dTY/PEY5BCUdoYREuacNPETOrzQm+rYCz260MCd8t47Mo1oZ
	 p64TGekhp6RRdFs60mZwnd2bQykE6CKz8BoCvyGm/h8NWHRzrxwKQr2zdyaYSvh7U5ViX
	 DV4tuOc2icb/f/gj0WdiaIV9kaDn+gGYwxKZMoQuWOL1tgxl0thId+vvkdPGntgMf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719940;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XuDechUyvJleJF0EO0H0p9OwBmeyNQ16n9IJzszQYv0=;
	b=4HFkEX7vqwjvLozPQmTyslrcsDqkj0Qao6ruY+DHotoVTwbc+D8TvzYD5jAZhrP4atOF
	 jBUdZcRIsyAeWqI62NVtu+wjjFEQ5AstSpRII1xK0X/pEVX2ChHKiQ5OLhRrcfeV0G0x6
	 rLFPjm41zL1/jQGYwKwn/wTMgXyWeUc2bzkRhYXaM0UJOK4+uQJQxqT0v96fNd8bx5cOs
	 Uawguw6bfUio3fzWPAMmDTOvD/fiRoZPRATCKKnw6It3+snChranKqf1SWxfgAQje4xnA
	 4sAsEPiMThfOuX2Av20oJRDTJKwySj3MBo26jXVZKXscVJuNj2XvYMZRi0mU0z5wPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D8VfGLlQ;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91494606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 08:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D8VfGLlQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719940; x=1828255940;
  h=date:from:to:cc:subject:message-id;
  bh=XuDechUyvJleJF0EO0H0p9OwBmeyNQ16n9IJzszQYv0=;
  b=D8VfGLlQ1OdEmWfD7u2CQIRPNgxhG4s0spuWinVCOAJE/FFLY79m/568
   Yn+rchXuShMvnQbjTc0Y6NkbKv2l++I6FOMvc0mxkGN6uPV39z0Wo6X1N
   rG5XVWpj0nVKScUvS7NrifcHoWDXg5NESb9hgwdzOT3tJq3OGFXn9/n0S
   rLZrPMx8Pah92gvb1kqQsGK90gGaAAkbZnrE4ZnAFb64OjrFcKN1vlwNm
   W1CPlkmdpqmo45IigXhC+rSLLIP6QpexFpjjFpisLCQcqtX0+k0cifYw1
   7qk9zV8SryD3Cf3pY104eziTQ6VhbQYAcQ38WwJws7Jz0GcWIsQ73ZREZ
   w==;
X-CSE-ConnectionGUID: jOqEKqDbSae6/GBsQHzLpg==
X-CSE-MsgGUID: CU/v2kqhSdK0mco2MRcZJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543531"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543531"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:52:19 -0800
X-CSE-ConnectionGUID: H61SXS8+RfeEiYHVYD2OOg==
X-CSE-MsgGUID: 9J+gARlQQ7q4lXc4RMiI9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15136203"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 00:52:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaqvn-000000005pf-2rGX;
	Tue, 08 Dec 2026 08:52:15 +0000
Date: Tue, 08 Dec 2026 09:52:12 +0100
From: kernel test robot <lkp@intel.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 2195/17698] kernel/bpf/arena.c:1082:13:
 sparse: sparse: cast removes address space '__percpu' of expression
Message-ID: <20261208094343.plvuTIgb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: df664dbd6e98bac9f39f33ef622291dedb32bf58 [2195/17698] bpf: Add stacks for programs to arena
config: riscv-randconfig-r2308-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208094343.plvuTIgb-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208094343.plvuTIgb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208094343.plvuTIgb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/bpf/arena.c:1082:13: sparse: sparse: cast removes address space '__percpu' of expression
   kernel/bpf/arena.c: note: in included file (through include/linux/irqdesc.h, include/linux/irq.h, include/asm-generic/hardirq.h, arch/riscv/include/generated/asm/hardirq.h, ...):
   include/linux/irq_work.h:34:17: sparse: sparse: Initializer entry defined twice
   include/linux/irq_work.h:34:17: sparse:   also defined here
   kernel/bpf/arena.c:470:15: sparse: sparse: Initializer entry defined twice
   kernel/bpf/arena.c:470:15: sparse:   also defined here
   kernel/bpf/arena.c:536:28: sparse: sparse: Initializer entry defined twice
   kernel/bpf/arena.c:536:28: sparse:   also defined here
   kernel/bpf/arena.c:1055:13: sparse: sparse: Initializer entry defined twice
   kernel/bpf/arena.c:1055:13: sparse:   also defined here
   kernel/bpf/arena.c:1078:18: sparse: sparse: Initializer entry defined twice
   kernel/bpf/arena.c:1078:18: sparse:   also defined here

vim +/__percpu +1082 kernel/bpf/arena.c

  1070	
  1071	/* Called when a program that uses BPF_REG_ARENA_SP is loaded */
  1072	int bpf_arena_stack_init(struct bpf_arena *arena)
  1073	{
  1074		struct arena_stacks __percpu *stacks;
  1075	
  1076		if (READ_ONCE(arena->stacks))
  1077			return 0;
  1078		stacks = bpf_map_alloc_percpu(&arena->map, sizeof(*stacks), __alignof__(*stacks),
  1079					      GFP_USER | __GFP_NOWARN);
  1080		if (!stacks)
  1081			return -ENOMEM;
> 1082		if (cmpxchg(&arena->stacks, NULL, stacks))
  1083			free_percpu(stacks);
  1084		return 0;
  1085	}
  1086	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

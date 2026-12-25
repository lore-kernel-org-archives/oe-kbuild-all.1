Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219315;
	b=cYrPZ0YbctCHtReNp93hdh0tCj50ueyfwD8ADETCnCQ4cEnTFRsT2OOU1R7F5K06PZbB
	 rluUKZiz+nhdlx5kBuHCzXGMjguJC8y2kK/DRskWfJahXQe0fuK2YZc2qX3c7W5B+W00a
	 a6jcvZOfZ6aAsMPcZU1Vw0BVUkSZLABpQJPKMZm7fpBWkhOSmk04LKBP+qRkk3luwhc7P
	 9mKv2jG4fdTQ4uhSbZL4hau+I7m2mmwbRWPMbvS2gWnPBnJwOVwsbM1LkEOAh97Nwyg/0
	 fDFz0fc/kuZCc2D7SPc2gbr6gT4VibyAq5F81Tj1TJXa2sTNIygGIkyD360Cjrv3rPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219315;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=atd3UkfKsHwnlDCQMomDQlUtiuQmX1l84ARLtB9U1wk=;
	b=cOJArH0tX8gminzb1w96///IGieLK79hpPFbVg0fFR+7bmPuNoZJHU29BfKRKlwyu5Lr
	 o60zrVumRvsKoq0Fckihzf8O+dMjDLdn0liZ9PGQVUA+pCKEM+C7KnviRCeIjspdvim0i
	 kD1wIsBt0aL+OCgiLxST5s3fkTtWKDuGmT7OgF4gmulKR2Vqb8ZgIIJEHV2mjP6/VHFgG
	 S42jsTtWYXvGVqgLa4w/LEPKJMy3gLXJhk+JJBc9fhrx90wXzOaRrHifJU+oTIRSleK6I
	 P0KdYAHAt04hAHJrbgjqarYpqv5ir1XpSPSCpZRQ2a4rRAaaSGUkfSjb4tyvKHDXmTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=faIuFHRJ;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED476606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 17:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED476606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=faIuFHRJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798219314; x=1829755314;
  h=date:from:to:cc:subject:message-id;
  bh=atd3UkfKsHwnlDCQMomDQlUtiuQmX1l84ARLtB9U1wk=;
  b=faIuFHRJPuOuYrq+Vl/dD654+/prT9vG5ygJRihKA+dJ8KHxbns8XKPX
   4j1uYeHZc6oQLbYXn56Os+tu4ITj0u8WCDpKHJnua310MLHAs6UvlZ2n3
   MrBHB5mQM7vS/Ozh1drRpauikU/uNM4dhfP7P60kdxE+sNUUEHDOeBBsN
   ncFd9cap5MhPAvr9hMux+RNGb9MnpjT3XjvPLxd3oE7O2O2ass8iqqwtf
   5UAl98uv/0ZNJAIkw2A89o745uh0ea0FfMjCIhmgz9hCiq9z+xaKHIiM6
   ND3qypheqJHt565i2VA3rZCsjD3PrvSCRTJWhGxuq0zUxSfEjYwTfgJT6
   Q==;
X-CSE-ConnectionGUID: OhZTRCU2S7enfolO+e2ihg==
X-CSE-MsgGUID: mnY83o0fRX6jBUDkbYWVZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7205870"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7205870"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 09:21:53 -0800
X-CSE-ConnectionGUID: /NpB6OmcQsCA3nphbElqzw==
X-CSE-MsgGUID: mgbzBERoSsyLC0yoYPwjag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16583298"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 25 Dec 2026 09:21:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8zG-000000002Vz-1yIr;
	Fri, 25 Dec 2026 17:21:50 +0000
Date: Fri, 25 Dec 2026 18:20:57 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:typed-arena 7/41] kernel/bpf/core.c:4532:24:
 sparse: sparse: non size-preserving pointer to integer cast
Message-ID: <20261225181351.eHrwxLMN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux typed-arena
head:   49f1a12d4c27bbe247ca29895ca9d3d16fbee74a
commit: dc6d5593cf97d02b518d1e47ebb6c17b632d2c6b [7/41] bpf: Cancel the program when kernel code it called faults in arena
config: csky-randconfig-r2306-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225181351.eHrwxLMN-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225181351.eHrwxLMN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225181351.eHrwxLMN-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/bpf/core.c:251:49: sparse: sparse: arithmetics on pointers to functions
   kernel/bpf/core.c:2632:43: sparse: sparse: arithmetics on pointers to functions
   kernel/bpf/core.c: note: in included file (through include/trace/trace_events.h, include/trace/define_trace.h, include/trace/events/xdp.h, include/linux/bpf_trace.h):
   include/trace/events/xdp.h:304:1: sparse: sparse: Using plain integer as NULL pointer
   include/trace/events/xdp.h:331:1: sparse: sparse: Using plain integer as NULL pointer
>> kernel/bpf/core.c:4532:24: sparse: sparse: non size-preserving pointer to integer cast
   kernel/bpf/core.c:4532:63: sparse: sparse: non size-preserving pointer to integer cast

vim +4532 kernel/bpf/core.c

  4526	
  4527	static bool arena_caller_cb(void *cookie, u64 ip, u64 sp, u64 bp)
  4528	{
  4529		struct bpf_arena_caller *caller = cookie;
  4530		struct bpf_prog *prog;
  4531	
> 4532		if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
  4533			caller->softirq = true;
  4534		scoped_guard(rcu)
  4535			prog = bpf_prog_ksym_find(ip);
  4536		/* kernel code, a trampoline, or a program that has nothing to do with the arena */
  4537		if (!prog || prog->aux->arena != caller->arena)
  4538			return true;
  4539		*caller = (struct bpf_arena_caller){ caller->arena, prog, ip, sp, bp, caller->softirq };
  4540		return false;
  4541	}
  4542	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

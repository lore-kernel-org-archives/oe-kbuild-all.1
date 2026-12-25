Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212472;
	b=MzuMHsgORisMdZ9wkGfYfYq1yHtvA+7SWExEx5HBhjqf6dJdJ4Dv6nyj+s+47c+JqtsB
	 Q6iO9y5oDM9Y/EWA5l8wC1TV9wX1sa556iJZ3Ycy6qDy2OJ+pKDK8PSvatfVoCDoOvKTe
	 nDYtx39dPK1zdD15B7BLmjme0EnXkKL9rwv9Oc7Lkw7lwRuhB4/xtT2i6BeWNQcdLoOf0
	 ZgtD2i2X6JIrFju96jDBTBV0DmsT1Hr7Pvh/VuhPkIMBi5GYrwAG5YAdBLTJepkTuOBpc
	 /e5xo10prIrgAOnVM7SS35fQr9K/YmLTSVhLMNnHHBm+5RBX9u9+V5+rcoQVJ44S+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212472;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UWnyjHBx87GcDHMIWPZlrawLs2TBgNd8lzc8n9Tsswc=;
	b=3pVaxbQR5nssrWIdvezPmFYEjS1IkQk8kbf0pDmeBmhphacxHVFOcNFNhn3Q4tfTiVN2
	 j/0MqjCImP0O5nz6wsihJhe409BmOOxbQXQZyzQ/6EsGgdcvfl7GsTE9CW3dy2C3QNCPN
	 uUIhh0koCCfQgT3uAu7RG7APUPdUh7KOXHH+rZSkOkzSSOMy5trAqejxc2RwztQZddIlZ
	 nLhT37A1hIn9DzsHxh9hLPeHJ1RHxuhzRZQ0NSYgcD9iemLWZmz/01Tub1g3w3XgrOLOQ
	 69rGMH+JcZjEJ7EexLyqFqXWODHKiWRwQve25tYZH9MiBj6b+YOz3AZEKsVG4ySfkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2Bm1EPG;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A38606A329
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 15:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A38606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2Bm1EPG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798212472; x=1829748472;
  h=date:from:to:cc:subject:message-id;
  bh=U9sN0zp+Z0i/KFpcYtJPPWSr7o5v13WKlaNb+2KdWQ0=;
  b=D2Bm1EPGzu71NLAvTNxy8tFyjV9eopN/xtx0KCaF3NTEycRDiCyv0Qq3
   W9wr2i8PyxHljWowvHaRtNbASpifo0P4mdZHARdapjPoglCaXfkh79l55
   bbYuDBdYf4gCTPe6jWmC5GzhubnlTMueLYj+jsd8JBb3o6RLHYVawK+tx
   JmULpTDE+ZdeRMIr8/Kdyd0p0Hv0APjeYvxKNFpNbtvPhUOcQ33rqMKkp
   jtmv4691mp217mwkuM3AhVW3eHm5QM4+GGdB9g7rbnSeAheDMcGmOPEZT
   QipZ/pb+Cd74EX/1DrCl6GmdfjAxCzPL9bRFvxjI2lOjYW8Ka0Bsa9zzl
   A==;
X-CSE-ConnectionGUID: qKLJ0EooQH2BpxB5M0RTRQ==
X-CSE-MsgGUID: fIGrEKumRYi5DbLfDgzghQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="274743"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="274743"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 07:27:50 -0800
X-CSE-ConnectionGUID: qdqvm/MGSQ6nRWI95+hn5g==
X-CSE-MsgGUID: Vrz+SPStRCu0yhF35d4XFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21471391"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 25 Dec 2026 07:27:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh7Cs-000000002SV-3ej1;
	Fri, 25 Dec 2026 15:27:46 +0000
Date: Fri, 25 Dec 2026 16:26:50 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:typed-arena 7/41] kernel/bpf/core.c:4532:12:
 warning: cast from pointer to integer of different size
Message-ID: <20261225161711.4jH1iOS4-lkp@intel.com>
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
config: parisc-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225161711.4jH1iOS4-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225161711.4jH1iOS4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225161711.4jH1iOS4-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/ctype.h:5,
                    from kernel/bpf/core.c:21:
   kernel/bpf/core.c: In function 'arena_caller_cb':
>> kernel/bpf/core.c:4532:12: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
               ^
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   kernel/bpf/core.c:4532:2: note: in expansion of macro 'if'
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
     ^~
   kernel/bpf/core.c:4532:51: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
                                                      ^
   include/linux/compiler.h:57:52: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                       ^~~~
   kernel/bpf/core.c:4532:2: note: in expansion of macro 'if'
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
     ^~
>> kernel/bpf/core.c:4532:12: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
               ^
   include/linux/compiler.h:57:61: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                                ^~~~
   kernel/bpf/core.c:4532:2: note: in expansion of macro 'if'
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
     ^~
   kernel/bpf/core.c:4532:51: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
                                                      ^
   include/linux/compiler.h:57:61: note: in definition of macro '__trace_if_var'
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                                                ^~~~
   kernel/bpf/core.c:4532:2: note: in expansion of macro 'if'
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
     ^~
>> kernel/bpf/core.c:4532:12: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
               ^
   include/linux/compiler.h:68:3: note: in definition of macro '__trace_if_value'
     (cond) ?     \
      ^~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
    #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
                               ^~~~~~~~~~~~~~
   kernel/bpf/core.c:4532:2: note: in expansion of macro 'if'
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
     ^~
   kernel/bpf/core.c:4532:51: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
                                                      ^
   include/linux/compiler.h:68:3: note: in definition of macro '__trace_if_value'
     (cond) ?     \
      ^~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
    #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
                               ^~~~~~~~~~~~~~
   kernel/bpf/core.c:4532:2: note: in expansion of macro 'if'
     if (ip >= (u64)__softirqentry_text_start && ip < (u64)__softirqentry_text_end)
     ^~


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

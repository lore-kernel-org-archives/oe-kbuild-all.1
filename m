Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798428;
	b=SKbRjL/2dI90dNjwOtml46rbCyr3MK84Q+IU+8Bs5T79qODlt+4qnysQk9x8gTZdR28C
	 JfW/A/hNW/lIpSqMr1eDSpLsAz9z1jpMUVHaS2DCUzg8lmDDKPt5tJ6Fl8xu+zenCAsd8
	 1mE3smmjHTpav1hVjdVQX+iV/pEHsYM2yX4OFDfMBM23TbGxX9KrCOmWm6g4IS6lVuSzg
	 kPMsotQJ0Y7ybKMer7BN5hLBCjJ6k39HtY/td+1sukXf8jACsooQVgbYNTWAc7q/se4qi
	 VjBQ4bHTjBRpUfDV4VwHClz1R9FR0aawEOriC5B/YWHz3gocpcvr1FWJ4AEFwHk7aWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=L3q+HBBcOfx2lpgD10xLBcbuxIIuEO6GojM2jvkofrA=;
	b=wIC+8ymndu9bFK9VtHyLI3ys9LDVae7Y+l8dKeKXUdglIvZMlHLij/fiUUW/ed1/pvzv
	 xkfCFqrMXbguFu3hWgXJgiba3cUypMXHo4FQUNIQR/8+W2Wl5YeLoVNfETBb4FVVf7jsW
	 CcxLGXXYhLLxrUiQR894nkuHDGimGpl4VQY2GJMhlaZonMB3JHOz/lR2gr24PSpAP78qK
	 GuxCg+0EyGFrxArcZm4zIHkRqYapsmw7dbNKxqK4P0qsZY3Vkjd6pHdsJ5Yr4Erck/1DF
	 pN+qZc1UGfifSwF9wwRxN4AXMoMXC6tiaFZ0W+l56x8eSmoUIY5n7kUBZdtOQf0NqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nJZuHHsp;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20978606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 10:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20978606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nJZuHHsp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798798427; x=1830334427;
  h=date:from:to:cc:subject:message-id;
  bh=L3q+HBBcOfx2lpgD10xLBcbuxIIuEO6GojM2jvkofrA=;
  b=nJZuHHspAi5wlllnS62jb+pGJywEuN6Teu7Sn3MXcUMTkiXhIdtkmxck
   RBx5i4PIgA4LODxld46/Te9sSuEQ/34eQ0e+22i8jyDUEu9cYCkW5oism
   +v4UKjoXLzfL2OU9pKQiIyxjD8l3uxfMZKpQTN+HlS34pQEIP0M8hSuNd
   uIWJUjIXHBEDuTjbvfkj0kU2cSoEJS2MIWIZNB1Ab9bh5egOvNpSVf+bx
   C11XiXvilLiEPbpzfyIZ8Q6B/hFlDjZqR0gSHDjGIL5l3rzqdiEObGRLG
   fXRiXOOFhIoScSBiDHzgA0PslKvL07z7jsUp/WblCykaDiTxjI+3Yb9tu
   g==;
X-CSE-ConnectionGUID: TLMjK52BRayUrjRxPqwLiA==
X-CSE-MsgGUID: 3gHLtHNITD2DTJtu8D2suA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7560544"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7560544"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 02:13:47 -0800
X-CSE-ConnectionGUID: hqlB062cTq6jozsCEgmxZw==
X-CSE-MsgGUID: ncECN36hR8+juqgKSMXD+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="12607295"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 02:13:45 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjZdm-000000000tv-3VN4;
	Fri, 01 Jan 2027 10:13:42 +0000
Date: Fri, 01 Jan 2027 11:13:23 +0100
From: kernel test robot <lkp@intel.com>
To: SJ Park <sj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [sj:damon-hack 235/249] mm/damon/sysfs.c:3204:69: error:
 'struct pt_regs' has no member named 'ip'
Message-ID: <20270101111128.Xss12Sze-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   8f058a6810c28c0cfc08054f93ce4ba8691e60ba
commit: 1b277040e2f9e4e46ba5a7f0c9a657159f19b0ee [235/249] mm/damon/sysfs: implement cpu cycle sampled access report submission
config: um-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101111128.Xss12Sze-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101111128.Xss12Sze-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101111128.Xss12Sze-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/damon/sysfs.c: In function 'damon_report_cpu_cycle_sample_cb':
>> mm/damon/sysfs.c:3204:69: error: 'struct pt_regs' has no member named 'ip'
    3204 |         not_copied = copy_from_user_nofault(buf, (void __user *)regs->ip,
         |                                                                     ^~
>> mm/damon/sysfs.c:3209:47: error: implicit declaration of function 'any_64bit_mode' [-Wimplicit-function-declaration]
    3209 |         if (insn_decode(&insn, buf, insn_len, any_64bit_mode(regs) ?
         |                                               ^~~~~~~~~~~~~~


vim +3204 mm/damon/sysfs.c

  3189	
  3190	#ifdef CONFIG_X86_64
  3191	static void damon_report_cpu_cycle_sample_cb(struct perf_event *event,
  3192			struct perf_sample_data *data, struct pt_regs *regs)
  3193	{
  3194		u8 buf[MAX_INSN_SIZE];
  3195		long not_copied, insn_len;
  3196		struct insn insn;
  3197		int bytes;
  3198		enum insn_mmio_type type;
  3199		struct damon_report report;
  3200		unsigned long addr;
  3201	
  3202		if (!user_mode(regs))
  3203			return;
> 3204		not_copied = copy_from_user_nofault(buf, (void __user *)regs->ip,
  3205				MAX_INSN_SIZE);
  3206		insn_len = MAX_INSN_SIZE - not_copied;
  3207		if (!insn_len)
  3208			return;
> 3209		if (insn_decode(&insn, buf, insn_len, any_64bit_mode(regs) ?
  3210					INSN_MODE_64 : INSN_MODE_32))
  3211			return;
  3212		if (insn_len < insn.length)
  3213			return;
  3214		type = insn_decode_mmio(&insn, &bytes);
  3215		switch (type) {
  3216		case INSN_MMIO_READ:
  3217		case INSN_MMIO_READ_ZERO_EXTEND:
  3218		case INSN_MMIO_READ_SIGN_EXTEND:
  3219		case INSN_MMIO_WRITE:
  3220		case INSN_MMIO_WRITE_IMM:
  3221			break;
  3222		default:
  3223			return;
  3224		}
  3225		/* avoid wrong or complicated address decoding */
  3226		if (!insn.modrm.nbytes || X86_MODRM_MOD(insn.modrm.value) == 3 ||
  3227				insn_is_rex2(&insn))
  3228			return;
  3229		addr = (unsigned long) insn_get_addr_ref(&insn, regs);
  3230		if (addr == -1UL)
  3231			return;
  3232		report.type = DAMON_REPORT_TYPE_ACCESS;
  3233		report.addr_range.start = PAGE_ALIGN_DOWN(addr);
  3234		report.addr_range.end = PAGE_ALIGN(addr + 1);
  3235		report.pid = current->pid;
  3236		damon_submit_report(&report);
  3237	}
  3238	#else	/* CONFIG_X86_64 */
  3239	static void damon_report_cpu_cycle_sample_cb(struct perf_event *event,
  3240			struct perf_sample_data *data, struct pt_regs *regs)
  3241	{
  3242	}
  3243	#endif
  3244	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

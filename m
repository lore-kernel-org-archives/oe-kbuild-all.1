Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711262;
	b=qnSAOuZHGKSXgd7ZNGx2WKNzE2okYD4kD/wnk01no6S40qNB8vXT1FVLc4Af/5IdB36D
	 +1jAqUt0jrHJW/LTLrvG1OIO8Oi0xo+k2LxHeZ+en/sU4/+v9Ng3uMSllm1MQvxxYigxU
	 mbHx8oKFWsk8ZILZyfNAj+JKYoxsj8+4lB5P11TIxFIJ9PV293mXiF4ZtwyQEehdY3LRC
	 Eqar2QV8exv0yRdoAS80gLBn6hqX/KwCGGlq/okgmI/EZFyU1mBw+ZVKUuOBlMsWrMx4L
	 FMubmDiqp/DLKiziUbGU2MJQR54HBojh0B8X59BCYx+GsgyCBvV9rLj91dmzQSbVEAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711262;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OWNGHqJqGlkf4ghYErdJd+HbwkoOTKRw1+msRcbStoY=;
	b=0bdgxKaiWMzTt5aahoQEfQ9Vs6r9w6CsZn0eaNVIRTWFYI4EB6poNfrSUSWEbZrb/chx
	 7mS0r7DpOkd5MaSAFqL1+8qJ6NAif96QEYLWVztJqe15FTXRcOqh+Gl7/jV+tT9dhbBU0
	 wq6+bVLlQab017fCwv97f/DSwQeCHby4cY32Isg7Rg2hyCzpJarrv1WLCU3fOwfE85//7
	 fyVX4MTrpyKNjZYhmWI77GVC2EJLtsJCsvXNOWjIBK3vSmVXeSWO71S9a37tzbvVPWQtj
	 Au9ppSQfn4P/5f4MKdHPUvAWnzDccK9hEWDUbyzyb3JE5ETTpP+mbEz4zo1Mhp5ZPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFsexgpL;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713FB606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 10:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFsexgpL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798711262; x=1830247262;
  h=date:from:to:cc:subject:message-id;
  bh=oM9MTPZ5SvQq1yu7JK0+eWV2ekWEHxvG6KiculKJ8pY=;
  b=RFsexgpLgKBqFha9o2M6iK4QCleLoZTYHC+eNF7W3DRZW60Os8M2p6Fy
   iANKQNEKvQVKOI5UXTKXW2oHpPRTOulu3l2vjoLZ5oinZhshNgaL2oexc
   s9CbteHQW3FOvvLi/8qYQz30PsGHzmWEI0u4yLcbZAaFyz1iZrE1dpTNx
   rPo3XDD6zz4JUvPhuOQemGBMYAGTZchtLJqmonaQUFARfqGImAZbjVoBh
   ef71YPL7iDw1DLxwvI0WwT+IRJ9X0cXp1V4o8z5dkevogDLKigbgmiZuI
   Emmz0rZa3UdZfPWEL7GBcryCuouP0g5c67DB0lbMHOs136VzH3IraSTmz
   w==;
X-CSE-ConnectionGUID: Zsaj9wqiTXiLxyK/tpX8fA==
X-CSE-MsgGUID: uFMRboJWTXObyT60kH1U9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="414708"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="414708"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 02:01:01 -0800
X-CSE-ConnectionGUID: 3Kb4KwWsTz2IUIZJJbx71g==
X-CSE-MsgGUID: NxRJe6hxQ9GdffMHa0gIgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="22514437"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 31 Dec 2026 02:01:00 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjCxt-000000000OF-2RgG;
	Thu, 31 Dec 2026 10:00:57 +0000
Date: Thu, 31 Dec 2026 11:00:38 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s]
 arch/arm64/kvm/hyp/nvhe/trace.c:336:30: sparse: sparse: Using plain integer
 as NULL pointer
Message-ID: <20261231105346.L0xRkJqV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: 1e1a0f8ef58c0f6c4b6a091a786db123cf5c4610 FROMLIST: KVM: arm64: Add tracing support for the pKVM hyp
date:   2 years, 2 months ago
config: arm64-randconfig-r2305-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231105346.L0xRkJqV-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231105346.L0xRkJqV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231105346.L0xRkJqV-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/arm64/kvm/hyp/nvhe/trace.c:38:1: sparse: sparse: symbol 'trace_rb_lock' was not declared. Should it be static?
>> arch/arm64/kvm/hyp/nvhe/trace.c:336:30: sparse: sparse: Using plain integer as NULL pointer

vim +336 arch/arm64/kvm/hyp/nvhe/trace.c

   313	
   314	static void rb_cpu_teardown(struct hyp_rb_per_cpu *cpu_buffer)
   315	{
   316		int i;
   317	
   318		if (!rb_cpu_loaded(cpu_buffer))
   319			return;
   320	
   321		rb_cpu_disable_writing(cpu_buffer);
   322	
   323		hyp_unpin_shared_mem((void *)cpu_buffer->meta,
   324				     (void *)(cpu_buffer->meta) + PAGE_SIZE);
   325	
   326		for (i = 0; i < cpu_buffer->nr_pages; i++) {
   327			struct hyp_buffer_page *bpage = &cpu_buffer->bpages[i];
   328	
   329			if (!bpage->page)
   330				continue;
   331	
   332			hyp_unpin_shared_mem((void *)bpage->page,
   333					     (void *)bpage->page + PAGE_SIZE);
   334		}
   335	
 > 336		cpu_buffer->bpages = 0;
   337	}
   338	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

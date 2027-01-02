Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877889;
	b=nLw9n0hUZc9v3P3HFEtoUTrKkC8Rfr/58HGGgyzsZ+tBuUzzLCZMCm7NyRIUxsa1D3C3
	 BLXhbrgYBHDWQzr9j6yB2wWBOgHMNH+lRECI+xJMfzJq2Pb/Puznw2nisSAL9PJXZRjle
	 +JSWOhwhMNgynPdQmGrFoI6R/SSZNqO2n1R6mqLHVk1mjW7sfOllvFTFCTgH0V9fDA4/h
	 /2uLi8FfOr8576HW77BXyZbs1Gg02YLUSyYTVcK47xFPEIwCCYFEhh3nQk20jMrWj4or5
	 H9H9x3MUQQI2Yq8mqON+At2ZTqNcHlvM0dD4bvJKuVjFOr7V8zwyNPtnPCjmao31KoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bnEuygkkkrrKPoVj2raL7vQk1tVH5P/Qj/rgSiy7iwo=;
	b=zGyaoEmPG32GgRCdmSpEfZ7X/VZk6+q1S2FKZV42sot7nJYKkmmyfsFK4PaiXdo7AXdG
	 rc9A3j1QkHnQgYxr9lw/BWilC/K4G3PZcY/wYHvk1mTTcWdWeRgOjaL0Hho+s4voxIKFN
	 kGx3FkEdDtwQGYO832Gl5zgw4tZ8s5SNR8zxWsoDjAmJC5ynLSyAoju3lVzDZMXiRw7J6
	 6F+DhWvPiCvpEG2FJZxnZ/EOGO+UvQsoDMHBcAsuefsvvNvC6dwtmcMutnWUICgAnBGZc
	 W6oKJlN2AOaNp0jHy6xHNkuM3/WsxD07hzIKKSs4VwQeAICynzQbO7Iledlkowr5rBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W3Fl9vwT;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2BF606A684
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 08:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2BF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W3Fl9vwT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798877889; x=1830413889;
  h=date:from:to:cc:subject:message-id;
  bh=bnEuygkkkrrKPoVj2raL7vQk1tVH5P/Qj/rgSiy7iwo=;
  b=W3Fl9vwT9DoMgYQyEIeFtQ6w+CGtFru7fHexqQcv0BdMwWUZL+6SUjdS
   lTRbB9T24uqjMc8OEmeYQNrqA3pOin+gmoYz6VFRC9PfZ2cV67M+MmGKb
   jA1GlbfMcz5jEOGuhgKmtY1nsw3rf3bYrj8K8noJToSb50NfXz8zt8em+
   F1HHmPL6cTztKxGnyMnGfm2G6BhQ0yiChLOtU/g0losdnIUEuFQzpOZw2
   r4QInS6IL/NvbnyuiYI4SOoSniZTlsosww3NSx/LIh5UfrGAwDCRoVQjg
   2SgDpwa7DBZKcYX0SK3KH75yV9wjEmPxmipfyOIPjp9uFanuJ08hdk0up
   w==;
X-CSE-ConnectionGUID: qwaVvH0oR1+BpFw22plCkg==
X-CSE-MsgGUID: a67B3nCdROW1RlqxVYbNDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7577733"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7577733"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:18:08 -0800
X-CSE-ConnectionGUID: MRVW4O8XQzeBPvN1w6cDCA==
X-CSE-MsgGUID: a5woR2IxSkuqJ/oMYCWmDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="20932484"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Jan 2027 00:18:07 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuJQ-000000001CF-03rn;
	Sat, 02 Jan 2027 08:18:04 +0000
Date: Sat, 02 Jan 2027 09:17:17 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 10/612]
 drivers/tty/tty_jobctrl.c:80:9: sparse: sparse: incorrect type in argument 1
 (different address spaces)
Message-ID: <20270102090622.VJ9yMG3Q-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 5dd80f083ee37a6f7df37ceb9a13625adcf0219c [10/612] compiler-context-analysis: Define __CONTEXT_ANALYSIS_ENABLED
config: powerpc-randconfig-r2311-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102090622.VJ9yMG3Q-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102090622.VJ9yMG3Q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102090622.VJ9yMG3Q-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/tty/tty_jobctrl.c:80:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:80:9: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:80:9: sparse:     got struct spinlock [noderef] __rcu *
>> drivers/tty/tty_jobctrl.c:123:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:123:9: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:123:9: sparse:     got struct spinlock [noderef] __rcu *
>> drivers/tty/tty_jobctrl.c:133:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:133:9: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:133:9: sparse:     got struct spinlock [noderef] __rcu *
>> drivers/tty/tty_jobctrl.c:159:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:159:9: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:159:9: sparse:     got struct spinlock [noderef] __rcu *
>> drivers/tty/tty_jobctrl.c:197:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:197:25: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:197:25: sparse:     got struct spinlock [noderef] __rcu *
>> drivers/tty/tty_jobctrl.c:282:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:282:17: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:282:17: sparse:     got struct spinlock [noderef] __rcu *
>> drivers/tty/tty_jobctrl.c:311:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   drivers/tty/tty_jobctrl.c:311:9: sparse:     expected struct spinlock [usertype] *l
   drivers/tty/tty_jobctrl.c:311:9: sparse:     got struct spinlock [noderef] __rcu *
   drivers/tty/tty_jobctrl.c:19:41: sparse: sparse: dereference of noderef expression

vim +80 drivers/tty/tty_jobctrl.c

a1235b3eb10086b Nicolas Pitre     2017-04-12  75  
a1235b3eb10086b Nicolas Pitre     2017-04-12  76  void proc_clear_tty(struct task_struct *p)
a1235b3eb10086b Nicolas Pitre     2017-04-12  77  {
a1235b3eb10086b Nicolas Pitre     2017-04-12  78  	struct tty_struct *tty;
d4e1d903a31e655 Xiaofei Tan       2021-04-07  79  
7367b11183a1e44 Jiri Slaby (SUSE  2026-12-16 @80) 	scoped_guard(spinlock_irqsave, &p->sighand->siglock) {
a1235b3eb10086b Nicolas Pitre     2017-04-12  81  		tty = p->signal->tty;
a1235b3eb10086b Nicolas Pitre     2017-04-12  82  		p->signal->tty = NULL;
7367b11183a1e44 Jiri Slaby (SUSE  2026-12-16  83) 	}
a1235b3eb10086b Nicolas Pitre     2017-04-12  84  	tty_kref_put(tty);
a1235b3eb10086b Nicolas Pitre     2017-04-12  85  }
a1235b3eb10086b Nicolas Pitre     2017-04-12  86  

:::::: The code at line 80 was first introduced by commit
:::::: 7367b11183a1e44aa5043ad0cb2f58efb75d639d tty: tty_jobctrl: use guard()s

:::::: TO: Jiri Slaby (SUSE) <jirislaby@kernel.org>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

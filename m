Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713725;
	b=tHy1MESMhywknHn6tE7xHS3uAEj++ONkvjbcqCpVPkOd6Je0T3oAJx69UzNz6B6dLdG+
	 59f2RUDERiUITNho2Xx0PH6vZVwchvtcwCPM8qKY/nG0V7BjeBN1Jw2oYJlLvuN8SSKhf
	 lKYF0mrH/MZkNmAybjM0axuUIxNDJdwaorA1N/aTzz0I4oQAmAVtJ291ybUPdFbffCuXC
	 CySmllFxK3muTcQ5CxEOPSWLKLT71TjKJoxB9IdlhwjsNKlE0dcQOWPOIgDGEXoNmmVZN
	 ALqP5FmEEp1SNQp9evvZweuYD2qOY+jYtm1iEbs3vemZ5SARXiqYsNsWkFfKP6wLBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xiTuOk0odrIGsqhakvHhLfnx6gF4ri6Ux2mrdIhPKKA=;
	b=Kjbe5QOQJF3Lvv87RQ46bkh9KkP6o9qHD0Ah5LXQ77aG5+XmUmntcAERFdQDqLU3vP6w
	 +hLAk9PNnUWS51XD4ijzpzZW14SzhBTYQAUzh6gxeGGc7f+T1WVnmQdJQiF0lqQGJzOvL
	 qYwPKmJkJR4T73iB3rbgIXZhtQLrmBIJ0oZdSFnlkda1PHjcCRYLwt0Tzis8IJqPBzrnw
	 v/f1JJLp/vEldak79V/2FdJdSQ3NZB3DdqGU4q2PwKuyuKvjFCOA5QRrrmNreYltjejkt
	 db1imLL89ifdSQTGvo5GjDvR3o5fwPY5YspYvr9xPnVs0/akzo7EuM1wx6KV7F4UNXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B1icLxgg;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A706B606A688
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 10:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A706B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B1icLxgg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798713725; x=1830249725;
  h=date:from:to:cc:subject:message-id;
  bh=xiTuOk0odrIGsqhakvHhLfnx6gF4ri6Ux2mrdIhPKKA=;
  b=B1icLxggsgfr7XyZrCbQOLxIk8TQN9kfefMPUuqfVVhfOkf82sdFSyxg
   HqhRY7yu2EeiIKEN7vSDEeqjYlWGZlz7XTA/M5qswMH6u8ULrt45Egwpn
   OYu07waPb3A1k0rJWNz09T3id0sc2eQM3UWBzfFhOBYY9xAgISCq9zQ9w
   xQ8dsogO40RyrI1wFSDM7PC8fcoK0LEjuF3BVywhCiK0Nr8sMqcHAuCVH
   Y1wgtCz3ZhLHUP8zvw7xanm3G6TdAE7iLh0+TTGQRml71W6mgua1O5yF5
   edc2ZXz9eM0CT/PZ0SzIZH28TC195FLb557StH0SRi9KfcCgcVRB9SD41
   Q==;
X-CSE-ConnectionGUID: iCZeA9fZS+CXKKrsB8UgvQ==
X-CSE-MsgGUID: 4hF+0ikwTRGez278JJAK9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7636310"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7636310"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 02:42:04 -0800
X-CSE-ConnectionGUID: cWKvYaMcQI2UJ5s2IgrNWQ==
X-CSE-MsgGUID: 1glPFstIRLaZOBR/7brYBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21049173"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 31 Dec 2026 02:42:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjDbb-000000000P1-3lAi;
	Thu, 31 Dec 2026 10:41:59 +0000
Date: Thu, 31 Dec 2026 11:41:52 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s]
 arch/arm64/kvm/hyp_events.c:235:18: sparse: sparse: symbol
 '__hyp_trace_find_event_name' was not declared. Should it be static?
Message-ID: <20261231114018.Jf6Pr4C2-lkp@intel.com>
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
commit: 12aaf60a831904372fbd91490acdeb2c4ab3cf78 ANDROID: KVM: arm64: Allow registration of pKVM module hyp events
date:   2 years, 2 months ago
config: arm64-randconfig-r2305-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231114018.Jf6Pr4C2-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231114018.Jf6Pr4C2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231114018.Jf6Pr4C2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/arm64/kvm/hyp_events.c: note: in included file (through arch/arm64/include/asm/kvm_define_hypevents.h):
   arch/arm64/include/asm/kvm_hypevents.h:14:1: sparse: sparse: symbol 'hyp_event_hyp_enter' was not declared. Should it be static?
   arch/arm64/include/asm/kvm_hypevents.h:23:1: sparse: sparse: symbol 'hyp_event_hyp_exit' was not declared. Should it be static?
   arch/arm64/include/asm/kvm_hypevents.h:32:1: sparse: sparse: symbol 'hyp_event_host_hcall' was not declared. Should it be static?
   arch/arm64/include/asm/kvm_hypevents.h:46:1: sparse: sparse: symbol 'hyp_event_host_smc' was not declared. Should it be static?
   arch/arm64/include/asm/kvm_hypevents.h:61:1: sparse: sparse: symbol 'hyp_event_host_mem_abort' was not declared. Should it be static?
   arch/arm64/include/asm/kvm_hypevents.h:75:1: sparse: sparse: symbol 'hyp_event___hyp_printk' was not declared. Should it be static?
>> arch/arm64/kvm/hyp_events.c:235:18: sparse: sparse: symbol '__hyp_trace_find_event_name' was not declared. Should it be static?
   arch/arm64/kvm/hyp_events.c:258:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   arch/arm64/kvm/hyp_events.c:258:17: sparse:    struct hyp_event_table [noderef] __rcu *
   arch/arm64/kvm/hyp_events.c:258:17: sparse:    struct hyp_event_table *
>> arch/arm64/kvm/hyp_events.c:247:18: sparse: sparse: symbol 'hyp_trace_find_event_name' was not declared. Should it be static?
   arch/arm64/kvm/hyp_events.c:284:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   arch/arm64/kvm/hyp_events.c:284:25: sparse:    struct hyp_event_table [noderef] __rcu *
   arch/arm64/kvm/hyp_events.c:284:25: sparse:    struct hyp_event_table *
   arch/arm64/kvm/hyp_events.c:451:18: sparse: sparse: incompatible types in comparison expression (different address spaces):
   arch/arm64/kvm/hyp_events.c:451:18: sparse:    struct hyp_event_table [noderef] __rcu *
   arch/arm64/kvm/hyp_events.c:451:18: sparse:    struct hyp_event_table *
   arch/arm64/kvm/hyp_events.c:451:18: sparse: sparse: incompatible types in comparison expression (different address spaces):
   arch/arm64/kvm/hyp_events.c:451:18: sparse:    struct hyp_event_table [noderef] __rcu *
   arch/arm64/kvm/hyp_events.c:451:18: sparse:    struct hyp_event_table *

vim +/__hyp_trace_find_event_name +235 arch/arm64/kvm/hyp_events.c

   231	
   232	#define nr_events(__start, __stop) \
   233		(((unsigned long)__stop - (unsigned long)__start) / sizeof(*__start))
   234	
 > 235	struct hyp_event *__hyp_trace_find_event_name(const char *name,
   236						      struct hyp_event *start,
   237						      struct hyp_event *end)
   238	{
   239		for (; start < end; start++) {
   240			if (!strncmp(name, start->name, HYP_EVENT_NAME_MAX))
   241				return start;
   242		}
   243	
   244		return NULL;
   245	}
   246	
 > 247	struct hyp_event *hyp_trace_find_event_name(const char *name)
   248	{
   249		struct hyp_event_table *table;
   250		struct hyp_event *event =
   251			__hyp_trace_find_event_name(name, __hyp_events_start,
   252						    __hyp_events_end);
   253	
   254		if (event)
   255			return event;
   256	
   257		rcu_read_lock();
   258		table = rcu_dereference(mod_event_tables.tables);
   259	
   260		for (int i = 0; i < mod_event_tables.nr_tables; i++) {
   261			struct hyp_event *end = table->start + table->nr_events;
   262	
   263			event = __hyp_trace_find_event_name(name, table->start, end);
   264			if (event)
   265				break;
   266		}
   267	
   268		rcu_read_unlock();
   269	
   270		return event;
   271	}
   272	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

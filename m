Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787199;
	b=u1oQvduyvLH32qq2vSB4vzqutDPjq+U1NyLISftIJBtzAHX219QmsGFmAFha/CfN1tg9
	 /nUDEZNM5tSUTg7LDsQ/uhpbIWZpwD4izTL07Vz0yi1dSWpz9F1hwOc7TLZUTKCnKnu/Z
	 8SMfpNWOLARCl7Dl70Xol08WCJnaDVIl5/MsByxfMd4+cJVBwvf36SnWXKxKoi3oow8Ny
	 9/uqQr0ISt77a7txryXFAYGfxxSUYBIfQWitLxfmBI86lmSD3u8TUZ0Modan0y+dVXoZU
	 ga7mqyha/+xy6G1eRUjNCewLNudRvRKegmSCOZfnZF9JcM698/mNTB5RzkYTP9hhyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787199;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cN75SHmji56CuUh6fJFpXqm5OH7LUoaeceYqzH3NKIM=;
	b=o6Rr3Wtbqrfq7ofqdcXTepub2SPLlOYXdiLZ4aekv8DcwrX+kr9Ym9Qr+cfLBJu/eB5z
	 ERKzNHepioQYGTO1b9Visp1ZqsMHp4HDExeHgYVur9pcC1b7CQduZaoAHzdfWOL0wLU0J
	 C213VPY1kner+HoiD+ks8cfiXKlirhr4yS5+EZ7sTYi5HFBdRqluWadoR556ABWBNSlnB
	 F4b7MTUlD2A32pVG77fbBIDCkY1IxmFdsOwVQvmnsfdWX14JA6otqBHmH53icnVpkD6mp
	 qOWXu62/Q/wyd57g/6KpqST5bxQsT2bXN2L6RG3N/gS9NHgcMe4NpSpeMdh2IO7f2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VmdbVTiX;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5DC606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 07:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VmdbVTiX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798787198; x=1830323198;
  h=date:from:to:cc:subject:message-id;
  bh=cN75SHmji56CuUh6fJFpXqm5OH7LUoaeceYqzH3NKIM=;
  b=VmdbVTiX9X89kVQaSQ99Grc2+y6VI+6D2n8uHX5+edP0kZH/epRsv0Is
   Ugsj1RogrMfiGLzXzzHmq5T5NxwegZvbq5hYb4LpM1AJ+2BZi6hKhFjK6
   9fiwJALV8FODyhDC4jN3gWsBQriO8f8N6lBTifFHTmrJMMmcQMa+WyK+u
   CqfZMwP9bg3JJ4R+lwXuG2RtqOXhMFTzneXg0efGsi/r2Y0q8zz7ubl/o
   5IvwSeAHA435E2ebTeB/ze4ZY4s2u/JWW+YBJ7At8pY79v2h3LLymO+a0
   p0Qg3c2sIwk+mpyNHf79clo6n6EHBz9PxB9dRd0vDx3U/eFr3k8jnRLrC
   A==;
X-CSE-ConnectionGUID: r4OJOm/cQf6Xr5yOWQXsSg==
X-CSE-MsgGUID: eD2uoloESnuhnlmfnKJ2Vw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7681331"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7681331"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:06:38 -0800
X-CSE-ConnectionGUID: TA8mDCvOTTe79xGb6h3cVw==
X-CSE-MsgGUID: tGEP5rj0QpqKB5UHorm98w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21357833"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 23:06:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjWig-000000000qF-1Bew;
	Fri, 01 Jan 2027 07:06:34 +0000
Date: Fri, 01 Jan 2027 08:05:38 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 636/746]
 kernel/trace/rv/monitors/deadline/deadline.h:67:6: error: call to undeclared
 function 'dl_server'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20270101080427.lYokThKB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/prjc
head:   6505a662fd774a42498cf79772805e51b3d10dba
commit: 6c03e7c00ebad6ab4da9de3198933b110afb473b [636/746] sched/alt: [Sync] deadline sync-up fix
config: x86_64-randconfig-2007-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101080427.lYokThKB-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101080427.lYokThKB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101080427.lYokThKB-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/trace/rv/monitors/nomiss/nomiss.c:25:
>> kernel/trace/rv/monitors/deadline/deadline.h:67:6: error: call to undeclared function 'dl_server'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      67 |         if (dl_server(dl_se) && type != DL_TASK) {
         |             ^
>> kernel/trace/rv/monitors/deadline/deadline.h:74:9: error: call to undeclared function 'dl_task_of'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      74 |         return dl_task_of(dl_se)->pid;
         |                ^
   kernel/trace/rv/monitors/deadline/deadline.h:74:9: note: did you mean 'dl_task'?
   include/linux/sched/deadline.h:7:19: note: 'dl_task' declared here
       7 | static inline int dl_task(struct task_struct *p)
         |                   ^
   In file included from kernel/trace/rv/monitors/nomiss/nomiss.c:25:
>> kernel/trace/rv/monitors/deadline/deadline.h:74:28: error: member reference type 'int' is not a pointer
      74 |         return dl_task_of(dl_se)->pid;
         |                ~~~~~~~~~~~~~~~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:80:14: error: no member named 'sched_class' in 'struct task_struct'
      80 |                tsk->sched_class == rv_ext_sched_class;
         |                ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:142:11: error: no member named 'dl_server' in 'struct task_struct'
     142 |         if (tsk->dl_server && get_server_type(tsk) == type)
         |             ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:143:15: error: no member named 'dl_server' in 'struct task_struct'
     143 |                 return tsk->dl_server;
         |                        ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:176:27: error: no member named 'dl' in 'struct task_struct'
     176 |                         if (!da_create_storage(EXPAND_ID_TASK(p), NULL)) {
         |                                                ^              ~
   kernel/trace/rv/monitors/deadline/deadline.h:85:49: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                            ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:176:27: error: no member named 'dl' in 'struct task_struct'
     176 |                         if (!da_create_storage(EXPAND_ID_TASK(p), NULL)) {
         |                                                ^              ~
   kernel/trace/rv/monitors/deadline/deadline.h:85:84: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                                                               ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:194:21: error: no member named 'dl' in 'struct task_struct'
     194 |                 da_create_storage(EXPAND_ID_TASK(task), NULL);
         |                                   ^              ~~~~
   kernel/trace/rv/monitors/deadline/deadline.h:85:49: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                            ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:194:21: error: no member named 'dl' in 'struct task_struct'
     194 |                 da_create_storage(EXPAND_ID_TASK(task), NULL);
         |                                   ^              ~~~~
   kernel/trace/rv/monitors/deadline/deadline.h:85:84: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                                                               ~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:200:40: error: no member named 'dl' in 'struct task_struct'
     200 |                 da_destroy_storage(get_entity_id(&p->dl, DL_TASK, DL_TASK));
         |                                                   ~  ^
>> kernel/trace/rv/monitors/nomiss/nomiss.c:43:11: error: call to undeclared function 'dl_is_implicit'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      43 |                 return !dl_is_implicit(ha_get_target(ha_mon));
         |                         ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:165:19: error: no member named 'dl' in 'struct task_struct'
     165 |                 da_handle_event(EXPAND_ID_TASK(prev), sched_switch_suspend_nomiss);
         |                                 ^              ~~~~
   kernel/trace/rv/monitors/deadline/deadline.h:85:49: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                            ~~~  ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:165:19: error: no member named 'dl' in 'struct task_struct'
     165 |                 da_handle_event(EXPAND_ID_TASK(prev), sched_switch_suspend_nomiss);
         |                                 ^              ~~~~
   kernel/trace/rv/monitors/deadline/deadline.h:85:84: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                                                               ~~~  ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:167:29: error: no member named 'dl' in 'struct task_struct'
     167 |                 da_handle_start_run_event(EXPAND_ID_TASK(next), sched_switch_in_nomiss);
         |                                           ^              ~~~~
   kernel/trace/rv/monitors/deadline/deadline.h:85:49: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                            ~~~  ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:167:29: error: no member named 'dl' in 'struct task_struct'
     167 |                 da_handle_start_run_event(EXPAND_ID_TASK(next), sched_switch_in_nomiss);
         |                                           ^              ~~~~
   kernel/trace/rv/monitors/deadline/deadline.h:85:84: note: expanded from macro 'EXPAND_ID_TASK'
      85 | #define EXPAND_ID_TASK(tsk) get_entity_id(&tsk->dl, task_cpu(tsk), DL_TASK), &tsk->dl
         |                                                                               ~~~  ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:175:12: error: no member named 'dl_server' in 'struct task_struct'
     175 |         if (next->dl_server)
         |             ~~~~  ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:176:41: error: no member named 'dl_server' in 'struct task_struct'
     176 |                 da_handle_start_event(EXPAND_ID(next->dl_server, cpu,
         |                                                 ~~~~  ^
   kernel/trace/rv/monitors/nomiss/nomiss.c:176:41: error: no member named 'dl_server' in 'struct task_struct'
     176 |                 da_handle_start_event(EXPAND_ID(next->dl_server, cpu,
         |                                                 ~~~~  ^
   fatal error: too many errors emitted, stopping now [-ferror-limit=]
   20 errors generated.
--
   In file included from kernel/trace/rv/monitors/deadline/deadline.c:10:
>> kernel/trace/rv/monitors/deadline/deadline.h:67:6: error: call to undeclared function 'dl_server'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      67 |         if (dl_server(dl_se) && type != DL_TASK) {
         |             ^
>> kernel/trace/rv/monitors/deadline/deadline.h:74:9: error: call to undeclared function 'dl_task_of'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      74 |         return dl_task_of(dl_se)->pid;
         |                ^
   kernel/trace/rv/monitors/deadline/deadline.h:74:9: note: did you mean 'dl_task'?
   include/linux/sched/deadline.h:7:19: note: 'dl_task' declared here
       7 | static inline int dl_task(struct task_struct *p)
         |                   ^
   In file included from kernel/trace/rv/monitors/deadline/deadline.c:10:
>> kernel/trace/rv/monitors/deadline/deadline.h:74:28: error: member reference type 'int' is not a pointer
      74 |         return dl_task_of(dl_se)->pid;
         |                ~~~~~~~~~~~~~~~~~  ^
   kernel/trace/rv/monitors/deadline/deadline.h:80:14: error: no member named 'sched_class' in 'struct task_struct'
      80 |                tsk->sched_class == rv_ext_sched_class;
         |                ~~~  ^
   4 errors generated.


vim +/dl_server +67 kernel/trace/rv/monitors/deadline/deadline.h

b133207deb7260 Gabriele Monaco 2026-03-30  48  
b133207deb7260 Gabriele Monaco 2026-03-30  49  /*
b133207deb7260 Gabriele Monaco 2026-03-30  50   * Use negative numbers for the server.
b133207deb7260 Gabriele Monaco 2026-03-30  51   * Currently only one fair server per CPU, may change in the future.
b133207deb7260 Gabriele Monaco 2026-03-30  52   */
b133207deb7260 Gabriele Monaco 2026-03-30  53  #define fair_server_id(cpu) (-cpu)
b133207deb7260 Gabriele Monaco 2026-03-30  54  #define ext_server_id(cpu) (-cpu - num_possible_cpus())
b133207deb7260 Gabriele Monaco 2026-03-30  55  #define NO_SERVER_ID (-2 * num_possible_cpus())
b133207deb7260 Gabriele Monaco 2026-03-30  56  /*
b133207deb7260 Gabriele Monaco 2026-03-30  57   * Get a unique id used for dl entities
b133207deb7260 Gabriele Monaco 2026-03-30  58   *
b133207deb7260 Gabriele Monaco 2026-03-30  59   * The cpu is not required for tasks as the pid is used there, if this function
b133207deb7260 Gabriele Monaco 2026-03-30  60   * is called on a dl_se that for sure corresponds to a task, DL_TASK can be
b133207deb7260 Gabriele Monaco 2026-03-30  61   * used in place of cpu.
b133207deb7260 Gabriele Monaco 2026-03-30  62   * We need the cpu for servers as it is provided in the tracepoint and we
b133207deb7260 Gabriele Monaco 2026-03-30  63   * cannot easily retrieve it from the dl_se (requires the struct rq definition).
b133207deb7260 Gabriele Monaco 2026-03-30  64   */
b133207deb7260 Gabriele Monaco 2026-03-30  65  static inline int get_entity_id(struct sched_dl_entity *dl_se, int cpu, u8 type)
b133207deb7260 Gabriele Monaco 2026-03-30  66  {
b133207deb7260 Gabriele Monaco 2026-03-30 @67  	if (dl_server(dl_se) && type != DL_TASK) {
b133207deb7260 Gabriele Monaco 2026-03-30  68  		if (type == DL_SERVER_FAIR)
b133207deb7260 Gabriele Monaco 2026-03-30  69  			return fair_server_id(cpu);
b133207deb7260 Gabriele Monaco 2026-03-30  70  		if (type == DL_SERVER_EXT)
b133207deb7260 Gabriele Monaco 2026-03-30  71  			return ext_server_id(cpu);
b133207deb7260 Gabriele Monaco 2026-03-30  72  		return NO_SERVER_ID;
b133207deb7260 Gabriele Monaco 2026-03-30  73  	}
b133207deb7260 Gabriele Monaco 2026-03-30 @74  	return dl_task_of(dl_se)->pid;
b133207deb7260 Gabriele Monaco 2026-03-30  75  }
b133207deb7260 Gabriele Monaco 2026-03-30  76  

:::::: The code at line 67 was first introduced by commit
:::::: b133207deb72609ad4da40c4d50128a5e150677b rv: Add nomiss deadline monitor

:::::: TO: Gabriele Monaco <gmonaco@redhat.com>
:::::: CC: Gabriele Monaco <gmonaco@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

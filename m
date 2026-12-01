Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139438;
	b=qd62SDfCMrWYpSfMl8EKXT2vX9oIBPEVqS+K8OV0PUBkiaJIIdmjdwyhGnW6/tf5ctvi
	 tlTwhpznwRWofvdzOR4yqPBhLnf3pLR3nY+ryxMB7gUjhRJPbiIyzdhgXWXBQgFxcc14a
	 CveI10WOBkn2ZaLQPVLFO+XA/OOaFeqjKyLkuIsInNepLRgONJAQHiXBirwZqdjSXmj4Q
	 wUYbqHAzmj/caMDl0BSSDj0Jh9q1tiJNw20dc/LLofUkW1bjGGvhRH2gFQ6OM2VlKBG8x
	 o+viLZ91OurL0Olusx5eBDnMrT3z+SrJI28NNKtbVBajNq6qFV+0Oo/XWOvR39554Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139438;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WnQ/Mlb2JVOZukLogvK3qz/0xwDZnxCVK2bI3FnoowE=;
	b=Y7CuYzuL+AoaYKx2TifnoA7jA5E/uvy+sENREkwku1yf+m5nBvjzMP4QCzorNVpI7Arm
	 Dz7JK34RoOoXDEU83i/RRpLv3EiXGFAqokmf7vg0HGogzfFu8RMYjrBIfnbJAa88XRntb
	 MHkHSOYgadWtuwlr/ADfA8Xup4IOOjNXeGyvVFcb8tNG61qr3VMePvW/fO/nGOGGQpjU6
	 6dw8zpNqC7r/sRxwz+CD8+M8Kg9BZb2snn5dhAu6kL28z+MmCpbs/PnElYOX9S2vobpj/
	 /mJzuyN0hr6OVLw7kQ/CCrn+xEaFcoJ27m6mZG8nviJ64uspFsXENpYEgZVdPUTly0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jr+ua4hp;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12863606A320
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 15:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12863606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jr+ua4hp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796139438; x=1827675438;
  h=date:from:to:cc:subject:message-id;
  bh=WnQ/Mlb2JVOZukLogvK3qz/0xwDZnxCVK2bI3FnoowE=;
  b=Jr+ua4hp5tNoWjD67jNzL0jWhdnFJA33XJoVFLn24vQD/T84DGwhxdDI
   vt7K2cRvc25YBUnZ5hYhCbE1Urpv8RdUntPedvbU27KOUtAOtnd9Qdji9
   eghzaBjZnkdgx4Dq0DowVXJqAd9zfZ1IhfgqSJD0yHoemZTdq8/HmQuHB
   0Ac9aIMjRVIZBAl5yWQwCLDnzlc5Hm1AGkirmtcgn+BalG1DN5kI6v3jy
   qjNuVa06PvUPACCA8+6WlnTvMFpKWNfOhPe345j7xvcFPStttqyoERtV0
   o4H9ByVD9bY/ezOqkjoaq2MmPNbmzNJyIbn1GXuuJCvdlqnDyJ6jgclmm
   A==;
X-CSE-ConnectionGUID: 4aCC2HrwQ120CXd0zWjt4Q==
X-CSE-MsgGUID: v4d5gL9vThaAybtCW8ME5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4933258"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4933258"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:37:17 -0800
X-CSE-ConnectionGUID: P7uUiG/wSYe3JuBKYHPEOg==
X-CSE-MsgGUID: VxfxpAHDRC+4shQSjL4EsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13592318"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Dec 2026 07:37:16 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYPus-000000001yE-1Png;
	Tue, 01 Dec 2026 15:37:14 +0000
Date: Tue, 01 Dec 2026 16:36:39 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:cancellations 75/107]
 kernel/sched/ext/ext.c:9451:48: error: use of undeclared identifier
 'bpf_sched_ext_ops'
Message-ID: <20261201162718.0UGlohKD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux cancellations
head:   f41378f2850991116cc192f6f0396ec1e7ef7125
commit: 270c4b1b4fd2acdfdb14bd2994b9462cd5bec757 [75/107] sched_ext: Blame the right scheduler for a cancelled program
config: loongarch-randconfig-r2110-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201162718.0UGlohKD-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201162718.0UGlohKD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201162718.0UGlohKD-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:71:
>> kernel/sched/ext/ext.c:9451:48: error: use of undeclared identifier 'bpf_sched_ext_ops'
    9451 |         if (bpf_prog_get_assoc_struct_ops(prog->aux, &bpf_sched_ext_ops) ||
         |                                                       ^~~~~~~~~~~~~~~~~
>> kernel/sched/ext/ext.c:9452:48: error: use of undeclared identifier 'bpf_sched_ext_ops_cid'
    9452 |             bpf_prog_get_assoc_struct_ops(prog->aux, &bpf_sched_ext_ops_cid) ||
         |                                                       ^~~~~~~~~~~~~~~~~~~~~
   2 errors generated.


vim +/bpf_sched_ext_ops +9451 kernel/sched/ext/ext.c

  9437	
  9438	/*
  9439	 * The kernel cancelled @prog, and scx_prog_sched() finds no scheduler for it.
  9440	 * A program that is in no struct_ops map, or in more than one, can run for the
  9441	 * root or for any sub-scheduler. Raise the error for the root, whose exit ends
  9442	 * the sub-schedulers too.
  9443	 * A program whose map is gone, or whose map has no live scheduler, is an async
  9444	 * callback that has outlived its scheduler. The root may be another scheduler
  9445	 * by now, so nobody is told.
  9446	 */
  9447	static void scx_unknown_prog_cancelled(const struct bpf_prog *prog)
  9448	{
  9449		struct scx_sched *root;
  9450	
> 9451		if (bpf_prog_get_assoc_struct_ops(prog->aux, &bpf_sched_ext_ops) ||
> 9452		    bpf_prog_get_assoc_struct_ops(prog->aux, &bpf_sched_ext_ops_cid) ||
  9453		    bpf_prog_assoc_struct_ops_gone(prog->aux))
  9454			return;
  9455		root = rcu_dereference(scx_root);
  9456		if (!root || READ_ONCE(root->dead))
  9457			return;
  9458		scx_error(root, "program %s (ops.%s, id %u) was unwound and its scheduler is not known, see its stderr stream",
  9459			  prog->aux->name, prog->aux->attach_func_name, prog->aux->id);
  9460	}
  9461	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

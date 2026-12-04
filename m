Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360800;
	b=OzDd56O7YezVnAJcHiBQddekJ8MLB7wicIo24UubX5xgdMoICM5zK8doG12Fh/x8x5wu
	 TMNsZSXP6HFwZjoVps5zrAd3gri4iuNyPZHraFtlSQiFAHDrnXiFlZGCKOm6ZuSUZ2POF
	 mZ8h8VdyVnVY74J5uhwyL/1eLdBOaYUYJzDrFNdFaTuT7No2Uuo0OWuiTW79rMQ986GTe
	 nSmhGsAowlSIW2cw7DsknQ/kSZholfFvmlIDAotCXjrfRKxzdI2M7hepsIJfY90EsbSvW
	 QHG/T+6RXWlPJAGb3mSCosogNROGXef7T1C0rCWkWWDqaU1zQLJOEbYsExuSzS9ufSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360800;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FUfr01iGWJCw48d+R04C1Hc2EdUwO+CkfocnLXgpHMM=;
	b=avl0fJdAhmde8kPQ5mYl5ye4LDoxcga/Gq+UZpR7udCPa7EckACBdAkIIRpEakSbpIGq
	 4QfiKsCvbmB1tV+R9fPOs6VEsK3AK7LRJIoZComHeTsEzvLdD/xln7KgYafdsDhuX/0Sz
	 bZqKNNzzhwJrovg0xPJyQQ2ZX3Rwy9qC1u+A6y/FHbP05QH4b2MPEpBAfZwSADGYcSlQk
	 ZHkcOIX102hYHRR16Ad2NI/dxraHpgTFDw7UB9GZl38tJTEBBTk7IF0YbCv4N6xFkg2NO
	 7zbu0w+ybKvzY35Zzp0hrt+wT1nrQXnV1Qba3FSuAeKi1nxsWiyJKax9wbBUNCoSl7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=haK7JN6c;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA578606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 05:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA578606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=haK7JN6c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360800; x=1827896800;
  h=date:from:to:cc:subject:message-id;
  bh=FUfr01iGWJCw48d+R04C1Hc2EdUwO+CkfocnLXgpHMM=;
  b=haK7JN6cCYfc3+uEUnWWwc3an+z2HibvNJgSOPuYWr7ioseP3LTdDCu7
   5p/eRA2dAz1VGK4x/osnoOaTfxMcdwiS8vHTbh8D3Ngwzuws3d1OdbYZz
   UWX1eC92G5YWZoON2oJl/xpE8VWcMA9HM7VmTKMD/2R/EI/0R/GQENIky
   TGgIMaD0Wgpg6g4G/xU2HZCRm0gqDz3ETihAMvyUzM+KfgoRZIEqDCusf
   KYES30JzVgct4ote7yvgRuqbaO/Xymwq/iiPiZglEqwIObh138JBUvbNG
   eB1st7g4TeA0j6Cvm9hddkFVTmkNdmYnUG7hbi7hkBn2pB7wk3Eo4rgVK
   w==;
X-CSE-ConnectionGUID: ocOfJqGORTaKSf/Af3ZaVw==
X-CSE-MsgGUID: dY85x9MHQpyuTRNOagiuYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5343465"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5343465"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:06:39 -0800
X-CSE-ConnectionGUID: GgzUZ/eaSeGZB1Ckt1jCQg==
X-CSE-MsgGUID: Eb4zgeNJTrOyWAzbKlfrCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14295998"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 21:06:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLVD-00000001jCL-2Jex;
	Fri, 04 Dec 2026 05:06:35 +0000
Date: Fri, 04 Dec 2026 13:06:33 +0800
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:xrp-ext 13/99] kernel/sched/ext/ext.c:9451:55:
 error: 'bpf_sched_ext_ops' undeclared; did you mean 'sched_ext_ops'?
Message-ID: <20261204125607.b000Sgop-lkp@intel.com>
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
head:   bde7908c2f1cfa233b5db05c39048d2bb294ecab
commit: 34d1cfa8ab9d26ab1db537cc5cd24c5c99b3f09a [13/99] sched_ext: Blame the right scheduler for a cancelled program
config: i386-buildonly-randconfig-1003-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204125607.b000Sgop-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204125607.b000Sgop-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204125607.b000Sgop-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:71:
   kernel/sched/ext/ext.c: In function 'scx_unknown_prog_cancelled':
>> kernel/sched/ext/ext.c:9451:55: error: 'bpf_sched_ext_ops' undeclared (first use in this function); did you mean 'sched_ext_ops'?
    9451 |         if (bpf_prog_get_assoc_struct_ops(prog->aux, &bpf_sched_ext_ops) ||
         |                                                       ^~~~~~~~~~~~~~~~~
         |                                                       sched_ext_ops
   kernel/sched/ext/ext.c:9451:55: note: each undeclared identifier is reported only once for each function it appears in
>> kernel/sched/ext/ext.c:9452:55: error: 'bpf_sched_ext_ops_cid' undeclared (first use in this function); did you mean 'sched_ext_ops_cid'?
    9452 |             bpf_prog_get_assoc_struct_ops(prog->aux, &bpf_sched_ext_ops_cid) ||
         |                                                       ^~~~~~~~~~~~~~~~~~~~~
         |                                                       sched_ext_ops_cid
   In file included from kernel/sched/build_policy.c:52:
   kernel/sched/rt.c: At top level:
   kernel/sched/rt.c:12:18: warning: 'max_rt_runtime' defined but not used [-Wunused-const-variable=]
      12 | static const u64 max_rt_runtime = MAX_BW;
         |                  ^~~~~~~~~~~~~~


vim +9451 kernel/sched/ext/ext.c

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
  9458		scx_error(root, "program %s (ops.%s, id %u) was unwound and its scheduler is not known; its stderr stream says why unless it called bpf_throw()",
  9459			  prog->aux->name, prog->aux->attach_func_name, prog->aux->id);
  9460	}
  9461	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

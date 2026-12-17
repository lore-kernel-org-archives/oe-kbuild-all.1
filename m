Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480766;
	b=bsPwi3vHCyVK6LHDBPmdyX0gfFjQ8zLqelbeeGRX1IlkCXN0HOxjV32571ohXD9tyBi0
	 5KCIGMGJ8b8KgS6e0+hwDqajR3lkT1uF1Uy+2a5GTPeSbRQWQ3pQ/5543ene7wcSZsioC
	 6/6d0PTftfHKI/oktNH3mSCCbK0RPJAhQrsf1y7wQcO3tyWevuWEBWG//XUVKWcLInYLo
	 sbYHlqwjBP3jKBGFpDdg1a+pOjchmlm6APsgjNgyI24V90t5U+fHoCNdVZDwjC/zxHWEF
	 4ggHBEGIhMGHwsKLape/76OKUQn0w6L2uTS1BZqMuGF+X2KvnWnhAGk0nwKE6Go7Y0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480766;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c0tL4WWkT2GhAjAn1yXkgb34JsTGRMvj6/yGPZ6nkCE=;
	b=pDlOONf40H0GYgicDGO+i4xbq9D4wJ+Pz8aRzVvJM1uC5Ln5o1U3tjbTvhE5CMMaQIe0
	 n2ZyxyvmbNtfB8xisc3ycynPbgIfULcFCbWXvBb54K8qCCKL3YzcxO6JWqmzC5NOGYFNs
	 t55Gsy0HHlLmGqr1OrcWpphd0VJ1B3eatnj9kxUpTdZwPe7UFXSor1VUYFjyoLyXRiZ/i
	 GSGbdFwDe5n3VBGLab6RLt26jHAjHuo1SizkUsmSKBJU3rmoz0I0Gf6YNNHLK78Gh1M8e
	 73wMgcmapKBAe7kj5TrhL2PTmJk427LD7q/3M24rOIHRMY/i5ybgvKnQO7Qdo1uIOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYadyIpP;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E22606A320
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 04:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E22606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYadyIpP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797480765; x=1829016765;
  h=date:from:to:cc:subject:message-id;
  bh=c0tL4WWkT2GhAjAn1yXkgb34JsTGRMvj6/yGPZ6nkCE=;
  b=AYadyIpPFGgHLywMoDdjVT0IPkZ24aF11WUw0ryhWRV592QXkltPIaV3
   4la7VepPvCsgk/LPojDK0vmP3gZETEu1xcbBH2D8aNJY/1k3oNrjExWiH
   hZYG4h9nKVUdXe1xBKGa8F6YEaXKkhqbfUxGklDCZLxWEWaRfIIv9NjBU
   IRHTsTuhf/2a8FHfGfKRBc68HgyQgwdWv/8zYkWwA0kpjOaBCOp52ejvn
   yWa9l2pSCNmffgT0TI89wDbX6i9e6yufIz7feQQuMToY5aOLe8avreNl9
   wK9qbwf/h7ieGtSy7BJRtRCnxiWel6sILtwwiFjNDovG/tp+z8wosqGJJ
   g==;
X-CSE-ConnectionGUID: g7qDH/5wSEic4LiJOM8+0w==
X-CSE-MsgGUID: X/gudWPMTrWbGipUVOdz8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6560831"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6560831"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 20:12:44 -0800
X-CSE-ConnectionGUID: 5KNf8ns8QZmNexq167qqZw==
X-CSE-MsgGUID: NLVuXSFPQwaSOBs/A3eD7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17602568"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 16 Dec 2026 20:12:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2rA-00000000425-0zaB;
	Thu, 17 Dec 2026 04:12:40 +0000
Date: Thu, 17 Dec 2026 05:12:10 +0100
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrea Righi <arighi@nvidia.com>
Subject: kernel/sched/ext/ext.c:7890 scx_enable() warn: inconsistent
 indenting
Message-ID: <20261217051127.tJ43Fbhf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   db76e4b3b62c3466ba829ce49da26324be6ae1f2
commit: bba2c3615bd6cfee7456d1130f2e6b01b3f4e9ba sched_ext: Move sources under kernel/sched/ext/
date:   6 months ago
config: sparc-randconfig-2200-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217051127.tJ43Fbhf-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bba2c3615bd6 ("sched_ext: Move sources under kernel/sched/ext/")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217051127.tJ43Fbhf-lkp@intel.com/

smatch warnings:
kernel/sched/ext/ext.c:7890 scx_enable() warn: inconsistent indenting

vim +7890 kernel/sched/ext/ext.c

ebeca1f930eac8 kernel/sched/ext.c Tejun Heo    2026-03-06  7859  
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29  7860  static s32 scx_enable(struct scx_enable_cmd *cmd, struct bpf_link *link)
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7861  {
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7862  	static struct kthread_worker *helper;
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7863  	static DEFINE_MUTEX(helper_mutex);
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7864  
6ae315d3792443 kernel/sched/ext.c Andrea Righi 2026-05-13  7865  	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT)) {
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7866  		pr_err("sched_ext: Not compatible with \"isolcpus=\" domain isolation\n");
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7867  		return -EINVAL;
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7868  	}
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7869  
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7870  	if (!READ_ONCE(helper)) {
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7871  		mutex_lock(&helper_mutex);
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7872  		if (!helper) {
2fcfe5951eb2e8 kernel/sched/ext.c zhidao su    2026-03-09  7873  			struct kthread_worker *w =
2fcfe5951eb2e8 kernel/sched/ext.c zhidao su    2026-03-09  7874  				kthread_run_worker(0, "scx_enable_helper");
2fcfe5951eb2e8 kernel/sched/ext.c zhidao su    2026-03-09  7875  			if (IS_ERR_OR_NULL(w)) {
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7876  				mutex_unlock(&helper_mutex);
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7877  				return -ENOMEM;
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7878  			}
2fcfe5951eb2e8 kernel/sched/ext.c zhidao su    2026-03-09  7879  			sched_set_fifo(w->task);
2fcfe5951eb2e8 kernel/sched/ext.c zhidao su    2026-03-09  7880  			WRITE_ONCE(helper, w);
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7881  		}
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7882  		mutex_unlock(&helper_mutex);
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7883  	}
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7884  
ebeca1f930eac8 kernel/sched/ext.c Tejun Heo    2026-03-06  7885  #ifdef CONFIG_EXT_SUB_SCHED
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29  7886  	if (cmd->ops->sub_cgroup_id > 1)
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29  7887  		kthread_init_work(&cmd->work, scx_sub_enable_workfn);
ebeca1f930eac8 kernel/sched/ext.c Tejun Heo    2026-03-06  7888  	else
ebeca1f930eac8 kernel/sched/ext.c Tejun Heo    2026-03-06  7889  #endif	/* CONFIG_EXT_SUB_SCHED */
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29 @7890  		kthread_init_work(&cmd->work, scx_root_enable_workfn);
b06ccbabe2506f kernel/sched/ext.c Tejun Heo    2026-03-03  7891  
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29  7892  	kthread_queue_work(READ_ONCE(helper), &cmd->work);
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29  7893  	kthread_flush_work(&cmd->work);
c97ce728bcc43a kernel/sched/ext.c Tejun Heo    2026-04-29  7894  	return cmd->ret;
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  7895  }
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  7896  

:::::: The code at line 7890 was first introduced by commit
:::::: c97ce728bcc43adcc861375f48433ac7adfd4e2e sched_ext: Make scx_enable() take scx_enable_cmd

:::::: TO: Tejun Heo <tj@kernel.org>
:::::: CC: Tejun Heo <tj@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

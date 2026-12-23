Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052559;
	b=oX4G84kGNwxn9GBAf/KfaV+7JHzMdrKd32IeZbU59e0/1yDna0WvVBvnqVkWCHs03OuH
	 KHsCKfOYGRYUhWoTzUOsLID2N7u6M1hSWoS8st1UgPwELfH7u3OYPZ7RD9gO0Qzg1S0CY
	 T+VzntTGYvI9UBkollfi1IiGZb9wSdBpGYHw0DqdgqYATLUEWseCnJodlIkkc8mNk4ZCt
	 ybC0wq6OC38vJtiGFJPPnyzuhlA7LXie8couAcmso3azZRCD8zqx8+jVoDZRYiHDo4DY0
	 CBiKg+cUH/F50IvUQRsUWh5MZ6hXhxvcNjNUvtRzsY0UVeUpgib9GCKNGkearU5WPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052559;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3ml5MyAXCIerTY+55XJ1U4a3BGil1yJRbF27VizLwxM=;
	b=kQ7T/x/W/QbNsg4KmcZnQZcSJnBywP4S7QXmpNGe3av95nTU033q7eJTCVWDGqvLIJCa
	 1vorVq/ET6bMOmNAIHGUWGXCjO53D1KdfHwuiN41koK5L8G5uAjyaQZROFP3yQ1iJCGzP
	 aqILP7KACnN3SF3en2zn/8F1zCknQOqjWxS1Rv6B77U2YEOx1eHBio704K6YT6vteqA0a
	 zOLEaRddtmcuZf1u9BWuK6ITzv46yL+KlCYzm3j8ofLdqV/iCR2rkiK/QF0ogy50y38RH
	 /mb8EhDzicRnMQ7PMmzrV/PhbbIOxHOHy0M3LMcP1VDTqAWtIbXUUWiOcxCjFNolxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RrnUGAh4;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D374A606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 19:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D374A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RrnUGAh4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798052559; x=1829588559;
  h=date:from:to:cc:subject:message-id;
  bh=3ml5MyAXCIerTY+55XJ1U4a3BGil1yJRbF27VizLwxM=;
  b=RrnUGAh4ydFzu3EJK9s0xpIFtwM/lfgCn+55wHzjgaIGetOtOpx5NPuq
   bgl7LMj/cQULsQDVspLL29hLvneXI6hZ5O+y0l1WNhHg9ulbwsexzPOLS
   BJl27zydJBdORikKVT4K9XLDYo4H/B9GX1jOjdLoOMUOqR1zTEIrTfg4H
   KoFK8XqW6hLzHX9E2KKhh+X+4KZZpURNeVs8AAI1TlfHTZrfq1EOhXuMf
   v70jq8T1SIyMg/2gu4ZgMfj3gGpVF2t7ByJKlEE6pZSP9W2IIEva0fJu1
   tKlUKjTC3LXJJrRY5UmICFmv+oSIYuhsqvL0PE5XBJE60FbUPUulDJ5J5
   Q==;
X-CSE-ConnectionGUID: MQLVkQ0CTKu1GImf5IfO6w==
X-CSE-MsgGUID: /CVG+K7CRDCLY0pmxYd72A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7110001"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7110001"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:02:38 -0800
X-CSE-ConnectionGUID: cVo/oN3GSya4ug1CkcCzFw==
X-CSE-MsgGUID: t6ebHGplTeWHPkclxLNgNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19083253"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 23 Dec 2026 11:02:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgRbd-000000001R1-3SIq;
	Wed, 23 Dec 2026 19:02:33 +0000
Date: Wed, 23 Dec 2026 20:02:25 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18] fs/f2fs/super.c:2753:1:
 warning: unused label 'restore_holder'
Message-ID: <20261223195339.68jSrzC7-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 6a1fe611bc8a41b78dba6496f50f22be372354fe [18/18] UPSTREAM: f2fs: quota: fix stale lock holder on remount failure
config: i386-randconfig-2009-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223195339.68jSrzC7-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223195339.68jSrzC7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223195339.68jSrzC7-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/f2fs/super.c:2753:1: warning: unused label 'restore_holder' [-Wunused-label]
    2753 | restore_holder:
         | ^~~~~~~~~~~~~~~
   1 warning generated.


vim +/restore_holder +2753 fs/f2fs/super.c

  2522	
  2523		/* flush outstanding errors before changing fs state */
  2524		flush_work(&sbi->s_error_work);
  2525	
  2526		/*
  2527		 * Previous and new state of filesystem is RO,
  2528		 * so skip checking GC and FLUSH_MERGE conditions.
  2529		 */
  2530		if (f2fs_readonly(sb) && (*flags & SB_RDONLY))
  2531			goto skip;
  2532	
  2533		if (f2fs_dev_is_readonly(sbi) && !(*flags & SB_RDONLY)) {
  2534			err = -EROFS;
  2535			goto restore_opts;
  2536		}
  2537	
  2538	#ifdef CONFIG_QUOTA
  2539		if (!f2fs_readonly(sb) && (*flags & SB_RDONLY)) {
  2540			err = dquot_suspend(sb, -1);
  2541			if (err < 0)
  2542				goto restore_opts;
  2543		} else if (f2fs_readonly(sb) && !(*flags & SB_RDONLY)) {
  2544			/* dquot_resume needs RW */
  2545			sb->s_flags &= ~SB_RDONLY;
  2546			if (sb_any_quota_suspended(sb)) {
  2547				dquot_resume(sb, -1);
  2548			} else if (f2fs_sb_has_quota_ino(sbi)) {
  2549				err = f2fs_enable_quotas(sb);
  2550				if (err)
  2551					goto restore_opts;
  2552			}
  2553		}
  2554	#endif
  2555		if (f2fs_lfs_mode(sbi) && !IS_F2FS_IPU_DISABLE(sbi)) {
  2556			err = -EINVAL;
  2557			f2fs_warn(sbi, "LFS is not compatible with IPU");
  2558			goto restore_opts;
  2559		}
  2560	
  2561		/* disallow enable atgc dynamically */
  2562		if (no_atgc == !!test_opt(sbi, ATGC)) {
  2563			err = -EINVAL;
  2564			f2fs_warn(sbi, "switch atgc option is not allowed");
  2565			goto restore_opts;
  2566		}
  2567	
  2568		/* disallow enable/disable extent_cache dynamically */
  2569		if (no_read_extent_cache == !!test_opt(sbi, READ_EXTENT_CACHE)) {
  2570			err = -EINVAL;
  2571			f2fs_warn(sbi, "switch extent_cache option is not allowed");
  2572			goto restore_opts;
  2573		}
  2574		/* disallow enable/disable age extent_cache dynamically */
  2575		if (no_age_extent_cache == !!test_opt(sbi, AGE_EXTENT_CACHE)) {
  2576			err = -EINVAL;
  2577			f2fs_warn(sbi, "switch age_extent_cache option is not allowed");
  2578			goto restore_opts;
  2579		}
  2580	
  2581		if (no_compress_cache == !!test_opt(sbi, COMPRESS_CACHE)) {
  2582			err = -EINVAL;
  2583			f2fs_warn(sbi, "switch compress_cache option is not allowed");
  2584			goto restore_opts;
  2585		}
  2586	
  2587		if (block_unit_discard != f2fs_block_unit_discard(sbi)) {
  2588			err = -EINVAL;
  2589			f2fs_warn(sbi, "switch discard_unit option is not allowed");
  2590			goto restore_opts;
  2591		}
  2592	
  2593		if ((*flags & SB_RDONLY) && test_opt(sbi, DISABLE_CHECKPOINT)) {
  2594			err = -EINVAL;
  2595			f2fs_warn(sbi, "disabling checkpoint not compatible with read-only");
  2596			goto restore_opts;
  2597		}
  2598	
  2599		/*
  2600		 * We stop the GC thread if FS is mounted as RO
  2601		 * or if background_gc = off is passed in mount
  2602		 * option. Also sync the filesystem.
  2603		 */
  2604		if ((*flags & SB_RDONLY) ||
  2605				(F2FS_OPTION(sbi).bggc_mode == BGGC_MODE_OFF &&
  2606				!test_opt(sbi, GC_MERGE))) {
  2607			if (sbi->gc_thread.f2fs_gc_task) {
  2608				f2fs_stop_gc_thread(sbi);
  2609				need_restart_gc = true;
  2610			}
  2611		} else if (!sbi->gc_thread.f2fs_gc_task) {
  2612			err = f2fs_start_gc_thread(sbi);
  2613			if (err)
  2614				goto restore_opts;
  2615			need_stop_gc = true;
  2616		}
  2617	
  2618		if (*flags & SB_RDONLY) {
  2619			sync_inodes_sb(sb);
  2620	
  2621			set_sbi_flag(sbi, SBI_IS_DIRTY);
  2622			set_sbi_flag(sbi, SBI_IS_CLOSE);
  2623			f2fs_sync_fs(sb, 1);
  2624			clear_sbi_flag(sbi, SBI_IS_CLOSE);
  2625		}
  2626	
  2627		/*
  2628		 * We stop issue flush thread if FS is mounted as RO
  2629		 * or if flush_merge is not passed in mount option.
  2630		 */
  2631		if ((*flags & SB_RDONLY) || !test_opt(sbi, FLUSH_MERGE)) {
  2632			clear_opt(sbi, FLUSH_MERGE);
  2633			f2fs_destroy_flush_cmd_control(sbi, false);
  2634			need_restart_flush = true;
  2635		} else {
  2636			err = f2fs_create_flush_cmd_control(sbi);
  2637			if (err)
  2638				goto restore_gc;
  2639			need_stop_flush = true;
  2640		}
  2641	
  2642		if (no_discard == !!test_opt(sbi, DISCARD)) {
  2643			if (test_opt(sbi, DISCARD)) {
  2644				err = f2fs_start_discard_thread(sbi);
  2645				if (err)
  2646					goto restore_flush;
  2647				need_stop_discard = true;
  2648			} else {
  2649				f2fs_stop_discard_thread(sbi);
  2650				/*
  2651				 * f2fs_ioc_fitrim() won't race w/ "remount ro"
  2652				 * so it's safe to check discard_cmd_cnt in
  2653				 * f2fs_issue_discard_timeout().
  2654				 */
  2655				f2fs_issue_discard_timeout(sbi, *flags & SB_RDONLY);
  2656				need_restart_discard = true;
  2657			}
  2658		}
  2659	
  2660		adjust_unusable_cap_perc(sbi);
  2661		if (enable_checkpoint == !!test_opt(sbi, DISABLE_CHECKPOINT)) {
  2662			if (test_opt(sbi, DISABLE_CHECKPOINT)) {
  2663				err = f2fs_disable_checkpoint(sbi);
  2664				if (err)
  2665					goto restore_discard;
  2666				need_enable_checkpoint = true;
  2667			} else {
  2668				err = f2fs_enable_checkpoint(sbi);
  2669				if (err)
  2670					goto restore_discard;
  2671				need_disable_checkpoint = true;
  2672			}
  2673		}
  2674	
  2675		/*
  2676		 * Place this routine at the end, since a new checkpoint would be
  2677		 * triggered while remount and we need to take care of it before
  2678		 * returning from remount.
  2679		 */
  2680		if ((*flags & SB_RDONLY) || test_opt(sbi, DISABLE_CHECKPOINT) ||
  2681				!test_opt(sbi, MERGE_CHECKPOINT)) {
  2682			f2fs_stop_ckpt_thread(sbi);
  2683		} else {
  2684			/* Flush if the prevous checkpoint, if exists. */
  2685			f2fs_flush_ckpt_thread(sbi);
  2686	
  2687			err = f2fs_start_ckpt_thread(sbi);
  2688			if (err) {
  2689				f2fs_err(sbi,
  2690				    "Failed to start F2FS issue_checkpoint_thread (%d)",
  2691				    err);
  2692				goto restore_checkpoint;
  2693			}
  2694		}
  2695	
  2696	skip:
  2697	#ifdef CONFIG_QUOTA
  2698		/* Release old quota file names */
  2699		for (i = 0; i < MAXQUOTAS; i++)
  2700			kfree(org_mount_opt.s_qf_names[i]);
  2701	#endif
  2702		/* Update the POSIXACL Flag */
  2703		sb->s_flags = (sb->s_flags & ~SB_POSIXACL) |
  2704			(test_opt(sbi, POSIX_ACL) ? SB_POSIXACL : 0);
  2705	
  2706		f2fs_adjust_pinned_area_boundary(sbi);
  2707		limit_reserve_root(sbi);
  2708		*flags = (*flags & ~SB_LAZYTIME) | (sb->s_flags & SB_LAZYTIME);
  2709	
  2710		sbi->umount_lock_holder = NULL;
  2711		return 0;
  2712	restore_checkpoint:
  2713		if (need_enable_checkpoint) {
  2714			if (f2fs_enable_checkpoint(sbi))
  2715				f2fs_warn(sbi, "checkpoint has not been enabled");
  2716		} else if (need_disable_checkpoint) {
  2717			if (f2fs_disable_checkpoint(sbi))
  2718				f2fs_warn(sbi, "checkpoint has not been disabled");
  2719		}
  2720	restore_discard:
  2721		if (need_restart_discard) {
  2722			if (f2fs_start_discard_thread(sbi))
  2723				f2fs_warn(sbi, "discard has been stopped");
  2724		} else if (need_stop_discard) {
  2725			f2fs_stop_discard_thread(sbi);
  2726		}
  2727	restore_flush:
  2728		if (need_restart_flush) {
  2729			if (f2fs_create_flush_cmd_control(sbi))
  2730				f2fs_warn(sbi, "background flush thread has stopped");
  2731		} else if (need_stop_flush) {
  2732			clear_opt(sbi, FLUSH_MERGE);
  2733			f2fs_destroy_flush_cmd_control(sbi, false);
  2734		}
  2735	restore_gc:
  2736		if (need_restart_gc) {
  2737			if (f2fs_start_gc_thread(sbi))
  2738				f2fs_warn(sbi, "background gc thread has stopped");
  2739		} else if (need_stop_gc) {
  2740			f2fs_stop_gc_thread(sbi);
  2741		}
  2742	restore_opts:
  2743	#ifdef CONFIG_QUOTA
  2744		F2FS_OPTION(sbi).s_jquota_fmt = org_mount_opt.s_jquota_fmt;
  2745		for (i = 0; i < MAXQUOTAS; i++) {
  2746			kfree(F2FS_OPTION(sbi).s_qf_names[i]);
  2747			F2FS_OPTION(sbi).s_qf_names[i] = org_mount_opt.s_qf_names[i];
  2748		}
  2749	#endif
  2750		sbi->mount_opt = org_mount_opt;
  2751		sb->s_flags = old_sb_flags;
  2752	
> 2753	restore_holder:
  2754		sbi->umount_lock_holder = NULL;
  2755		return err;
  2756	}
  2757	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

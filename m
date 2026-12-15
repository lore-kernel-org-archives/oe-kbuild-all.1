Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318880;
	b=HxPQd7a/iIoEjSuPR0r92eMZAORVxfVTulXxOVcCqaGYTBEX0DNmjx0zXVfNzM6sQskf
	 Z9zYtRxTscCOZ3nRLoleUTbI8CHNPvosfvIGLpSq6J/lGBqsV3/u1C96Fc2DoksB79Xbb
	 icDNXMCu5MQIU3Ja2DE4EHMgxgGRNfDlZs7XW5thfqjgUaaducrWi2BJDU7M/ODqhIaLy
	 iWKaqsN5emCU0iyfZ7xnpauQQLOLvD+p17iBmiNfZSAB8DQ4vSzH0Zrw/dDgFObt7DoLz
	 n/TZnXtPbVi7fNdtEOhhVOddRIfV9TEF05P6y9xEb7C5oz3zNMgVFDBKDWTZi9s13GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318880;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OjUY2yAXh60CBSabXx/MNQx9cfKPffGZB/YLMdMRNnQ=;
	b=yx4LuExD9NmseAo2tFW/lrESugMcojJgBplWlKGB4cmLLaSkkMq7FeKAEZ4eNQiPGUcY
	 KZbyP9PCifam/KwCthxg6HUMskojBTWol9rjksL7MY62qeOh6mWDLjpCGgVMwyf3y//hy
	 0alRctlxnej3EuRTNJ0iBDQk4BNMBA6xdjpT4mIsDfrpNOGsbIeQYaoS/s1Lk7pO2+Kcn
	 9wAdlxMdi+rklS+e8Ny9C7W0lEDhTSQmBWwoKAfjkSixza3s1vnUU0KOZSfy/6VKcrm9L
	 df8bvQI5vrDzbLiYoV+XftAzyQ/YsviYQDmITsmpEBg4B42adEqsmM4c+I9I6laANFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bN70mtK5;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0585606A324
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 07:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0585606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bN70mtK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797318880; x=1828854880;
  h=date:from:to:cc:subject:message-id;
  bh=nSQ/pp+x0numB9JIihFc34Q89O/Vn7PHRfBt+gcC53c=;
  b=bN70mtK5mohqB0KnwMVnP0l+hsSDMifWfA9fKw+HQyTfn5spA143HG74
   uRVeN1aE6qrICPFRpw0r9enmSOpZKQQD6XsGjDYnovHPeG8Z0mnm3608b
   2RnDphUs4HRnwvnYNCMwgbO/ecYCQpOnEK2/Y04ME1msYrqOlMjLsTLRF
   YLsMbackrlODlUgsD0zsZak6ojMfhceTHoHZ0ojqQ48JxKFoyJfPC3pn8
   GQQfMUWXJGGHAsZIskudbC3ExheMM2ud8s5vSongSVrx1/3agmPQhuJ5/
   4kHL3KwA7kAX3uGZ0eLIMzPe4wmAJwTUsTK4fZzlotGGEiEdj/ispzSVR
   A==;
X-CSE-ConnectionGUID: QN/h/K+/SsOhj2HRjqSk0Q==
X-CSE-MsgGUID: cqItojykTNWsNSSZ3oJb9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="636188"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="636188"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:14:38 -0800
X-CSE-ConnectionGUID: ZQIYM7uGRXax+A+AjxIy9w==
X-CSE-MsgGUID: pzo2hWq2RrCgEgbPXgXFyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="8413121"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 23:14:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdMk6-000000003A5-1vpu;
	Tue, 15 Dec 2026 07:14:34 +0000
Date: Tue, 15 Dec 2026 08:14:19 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 31/39]
 kernel/fork.c:2485:32: sparse: sparse: incorrect type in assignment
 (different address spaces)
Message-ID: <20261215080458.h4KeehYI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   58d6318dc97dabfb10e17eb77e04462e6dd2ff1e
commit: 6efc00b9c0d95f53bcb0ea8dbe0b69c351436bcb [31/39] smpboot: distribute boot idle-task creation across online CPUs
config: sh-randconfig-r2305-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215080458.h4KeehYI-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215080458.h4KeehYI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215080458.h4KeehYI-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/fork.c:3175:2: sparse: sparse: clone3() entry point is missing, please fix
   kernel/fork.c:1705:38: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct refcount_struct [usertype] *r @@     got struct refcount_struct [noderef] __rcu * @@
   kernel/fork.c:1705:38: sparse:     expected struct refcount_struct [usertype] *r
   kernel/fork.c:1705:38: sparse:     got struct refcount_struct [noderef] __rcu *
   kernel/fork.c:1714:31: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:1714:31: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:1714:31: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:1715:36: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const *__from @@     got struct k_sigaction [noderef] __rcu * @@
   kernel/fork.c:1715:36: sparse:     expected void const *__from
   kernel/fork.c:1715:36: sparse:     got struct k_sigaction [noderef] __rcu *
   kernel/fork.c:1716:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:1716:33: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:1716:33: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:2134:31: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2134:31: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2134:31: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:2138:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2138:33: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2138:33: sparse:     got struct spinlock [noderef] __rcu *
>> kernel/fork.c:2485:32: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct [noderef] __rcu *real_parent @@     got struct task_struct *idle_leader @@
   kernel/fork.c:2485:32: sparse:     expected struct task_struct [noderef] __rcu *real_parent
   kernel/fork.c:2485:32: sparse:     got struct task_struct *idle_leader
   kernel/fork.c:2501:32: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct [noderef] __rcu *real_parent @@     got struct task_struct *task @@
   kernel/fork.c:2501:32: sparse:     expected struct task_struct [noderef] __rcu *real_parent
   kernel/fork.c:2501:32: sparse:     got struct task_struct *task
   kernel/fork.c:2510:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2510:27: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2510:27: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:2571:54: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected struct list_head *head @@     got struct list_head [noderef] __rcu * @@
   kernel/fork.c:2571:54: sparse:     expected struct list_head *head
   kernel/fork.c:2571:54: sparse:     got struct list_head [noderef] __rcu *
   kernel/fork.c:2591:29: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2591:29: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2591:29: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:2617:29: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2617:29: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2617:29: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:2646:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sighand_struct *sighand @@     got struct sighand_struct [noderef] __rcu *sighand @@
   kernel/fork.c:2646:28: sparse:     expected struct sighand_struct *sighand
   kernel/fork.c:2646:28: sparse:     got struct sighand_struct [noderef] __rcu *sighand
   kernel/fork.c:2679:31: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2679:31: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2679:31: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:2681:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/fork.c:2681:33: sparse:     expected struct spinlock [usertype] *lock
   kernel/fork.c:2681:33: sparse:     got struct spinlock [noderef] __rcu *
   kernel/fork.c:3215:24: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *[assigned] parent @@     got struct task_struct [noderef] __rcu *real_parent @@
   kernel/fork.c:3215:24: sparse:     expected struct task_struct *[assigned] parent
   kernel/fork.c:3215:24: sparse:     got struct task_struct [noderef] __rcu *real_parent
   kernel/fork.c:3297:43: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct refcount_struct const [usertype] *r @@     got struct refcount_struct [noderef] __rcu * @@
   kernel/fork.c:3297:43: sparse:     expected struct refcount_struct const [usertype] *r
   kernel/fork.c:3297:43: sparse:     got struct refcount_struct [noderef] __rcu *
   kernel/fork.c:2191:22: sparse: sparse: dereference of noderef expression
   kernel/fork.c: note: in included file (through include/linux/ftrace.h, include/linux/bpf.h, include/linux/security.h):
   include/linux/ptrace.h:211:45: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected struct task_struct *new_parent @@     got struct task_struct [noderef] __rcu *parent @@
   include/linux/ptrace.h:211:45: sparse:     expected struct task_struct *new_parent
   include/linux/ptrace.h:211:45: sparse:     got struct task_struct [noderef] __rcu *parent
   include/linux/ptrace.h:211:62: sparse: sparse: incorrect type in argument 3 (different address spaces) @@     expected struct cred const *ptracer_cred @@     got struct cred const [noderef] __rcu *ptracer_cred @@
   include/linux/ptrace.h:211:62: sparse:     expected struct cred const *ptracer_cred
   include/linux/ptrace.h:211:62: sparse:     got struct cred const [noderef] __rcu *ptracer_cred
   kernel/fork.c:2567:59: sparse: sparse: dereference of noderef expression
   kernel/fork.c:2568:59: sparse: sparse: dereference of noderef expression

vim +2485 kernel/fork.c

  2431	
  2432		/*
  2433		 * Ensure that the cgroup subsystem policies allow the new process to be
  2434		 * forked. It should be noted that the new process's css_set can be changed
  2435		 * between here and cgroup_post_fork() if an organisation operation is in
  2436		 * progress.
  2437		 */
  2438		retval = cgroup_can_fork(p, args);
  2439		if (retval)
  2440			goto bad_fork_put_pidfd;
  2441	
  2442		/*
  2443		 * Now that the cgroups are pinned, re-clone the parent cgroup and put
  2444		 * the new task on the correct runqueue. All this *before* the task
  2445		 * becomes visible.
  2446		 *
  2447		 * This isn't part of ->can_fork() because while the re-cloning is
  2448		 * cgroup specific, it unconditionally needs to place the task on a
  2449		 * runqueue.
  2450		 */
  2451		retval = sched_cgroup_fork(p, args);
  2452		if (retval)
  2453			goto bad_fork_cancel_cgroup;
  2454	
  2455		if (need_futex_hash_allocate_default(clone_flags)) {
  2456			retval = futex_hash_allocate_default();
  2457			if (retval)
  2458				goto bad_fork_cancel_cgroup;
  2459			/*
  2460			 * If we fail beyond this point we don't free the allocated
  2461			 * futex hash map. We assume that another thread will be created
  2462			 * and makes use of it. The hash map will be freed once the main
  2463			 * thread terminates.
  2464			 */
  2465		}
  2466		/*
  2467		 * From this point on we must avoid any synchronous user-space
  2468		 * communication until we take the tasklist-lock. In particular, we do
  2469		 * not want user-space to be able to predict the process start-time by
  2470		 * stalling fork(2) after we recorded the start_time but before it is
  2471		 * visible to the system.
  2472		 */
  2473	
  2474		p->start_time = ktime_get_ns();
  2475		p->start_boottime = ktime_get_boottime_ns();
  2476	
  2477		/*
  2478		 * Make it visible to the rest of the system, but dont wake it up yet.
  2479		 * Need tasklist lock for parent etc handling!
  2480		 */
  2481		write_lock_irq(&tasklist_lock);
  2482	
  2483		if (unlikely(idle_leader)) {
  2484			/* PID-zero tasks skip ptrace_init_task(), unlike their constructors. */
> 2485			p->real_parent = idle_leader;
  2486			p->parent = idle_leader->parent;
  2487			p->parent_exec_id = idle_leader->self_exec_id;
  2488			p->exit_signal = args->exit_signal;
  2489			INIT_LIST_HEAD(&p->tasks);
  2490			INIT_LIST_HEAD(&p->ptrace_entry);
  2491			INIT_LIST_HEAD(&p->ptraced);
  2492		} else if (clone_flags & (CLONE_PARENT|CLONE_THREAD)) {
  2493			/* CLONE_PARENT re-uses the old parent. */
  2494			p->real_parent = current->real_parent;
  2495			p->parent_exec_id = current->parent_exec_id;
  2496			if (clone_flags & CLONE_THREAD)
  2497				p->exit_signal = -1;
  2498			else
  2499				p->exit_signal = current->group_leader->exit_signal;
  2500		} else {
  2501			p->real_parent = current;
  2502			p->parent_exec_id = current->self_exec_id;
  2503			p->exit_signal = args->exit_signal;
  2504		}
  2505	
  2506		klp_copy_process(p);
  2507	
  2508		sched_core_fork(p);
  2509	
  2510		spin_lock(&current->sighand->siglock);
  2511	
  2512		rv_task_fork(p);
  2513	
  2514		rseq_fork(p, clone_flags);
  2515	
  2516		/*
  2517		 * If zap_pid_ns_processes() was called after alloc_pid(), the new
  2518		 * child missed SIGKILL.  If current is not in the same namespace,
  2519		 * we can't rely on fatal_signal_pending() below.
  2520		 */
  2521		if (unlikely(!(ns_of_pid(pid)->pid_allocated & PIDNS_ADDING))) {
  2522			retval = -ENOMEM;
  2523			goto bad_fork_core_free;
  2524		}
  2525	
  2526		/* Let kill terminate clone/fork in the middle */
  2527		if (fatal_signal_pending(current)) {
  2528			retval = -EINTR;
  2529			goto bad_fork_core_free;
  2530		}
  2531	
  2532		/* No more failure paths after this point. */
  2533	
  2534		/*
  2535		 * Copy seccomp details explicitly here, in case they were changed
  2536		 * before holding sighand lock.
  2537		 */
  2538		copy_seccomp(p);
  2539	
  2540		if (clone_flags & CLONE_NNP)
  2541			task_set_no_new_privs(p);
  2542	
  2543		init_task_pid_links(p);
  2544		if (likely(p->pid)) {
  2545			ptrace_init_task(p, (clone_flags & CLONE_PTRACE) || trace);
  2546	
  2547			init_task_pid(p, PIDTYPE_PID, pid);
  2548			if (thread_group_leader(p)) {
  2549				init_task_pid(p, PIDTYPE_TGID, pid);
  2550				init_task_pid(p, PIDTYPE_PGID, task_pgrp(current));
  2551				init_task_pid(p, PIDTYPE_SID, task_session(current));
  2552	
  2553				if (is_child_reaper(pid)) {
  2554					struct pid_namespace *ns = ns_of_pid(pid);
  2555	
  2556					ASSERT_EXCLUSIVE_WRITER(ns->child_reaper);
  2557					WRITE_ONCE(ns->child_reaper, p);
  2558					p->signal->flags |= SIGNAL_UNKILLABLE;
  2559				}
  2560				p->signal->shared_pending.signal = delayed.signal;
  2561				p->signal->tty = tty_kref_get(current->signal->tty);
  2562				/*
  2563				 * Inherit has_child_subreaper flag under the same
  2564				 * tasklist_lock with adding child to the process tree
  2565				 * for propagate_has_child_subreaper optimization.
  2566				 */
  2567				p->signal->has_child_subreaper = p->real_parent->signal->has_child_subreaper ||
  2568								 p->real_parent->signal->is_child_subreaper;
  2569				if (clone_flags & CLONE_AUTOREAP)
  2570					p->signal->autoreap = 1;
  2571				list_add_tail(&p->sibling, &p->real_parent->children);
  2572				list_add_tail_rcu(&p->tasks, &init_task.tasks);
  2573				attach_pid(p, PIDTYPE_TGID);
  2574				attach_pid(p, PIDTYPE_PGID);
  2575				attach_pid(p, PIDTYPE_SID);
  2576				__this_cpu_inc(process_counts);
  2577			} else {
  2578				current->signal->nr_threads++;
  2579				current->signal->quick_threads++;
  2580				atomic_inc(&current->signal->live);
  2581				refcount_inc(&current->signal->sigcnt);
  2582				task_join_group_stop(p);
  2583				list_add_tail_rcu(&p->thread_node,
  2584						  &p->signal->thread_head);
  2585			}
  2586			attach_pid(p, PIDTYPE_PID);
  2587			nr_threads++;
  2588		}
  2589		total_forks++;
  2590		hlist_del_init(&delayed.node);
  2591		spin_unlock(&current->sighand->siglock);
  2592		syscall_tracepoint_update(p);
  2593		write_unlock_irq(&tasklist_lock);
  2594	
  2595		if (pidfile)
  2596			fd_install(pidfd, pidfile);
  2597	
  2598		proc_fork_connector(p);
  2599		/*
  2600		 * sched_ext needs @p to be associated with its cgroup in its post_fork
  2601		 * hook. cgroup_post_fork() should come before sched_post_fork().
  2602		 */
  2603		cgroup_post_fork(p, args);
  2604		sched_post_fork(p);
  2605		perf_event_fork(p);
  2606	
  2607		trace_task_newtask(p, clone_flags);
  2608		uprobe_copy_process(p, clone_flags);
  2609		user_events_fork(p, clone_flags);
  2610	
  2611		copy_oom_score_adj(clone_flags, p);
  2612	
  2613		return p;
  2614	
  2615	bad_fork_core_free:
  2616		sched_core_free(p);
  2617		spin_unlock(&current->sighand->siglock);
  2618		write_unlock_irq(&tasklist_lock);
  2619	bad_fork_cancel_cgroup:
  2620		cgroup_cancel_fork(p, args);
  2621	bad_fork_put_pidfd:
  2622		if (clone_flags & CLONE_PIDFD) {
  2623			fput(pidfile);
  2624			put_unused_fd(pidfd);
  2625		}
  2626	bad_fork_free_pid:
  2627		if (pid != &init_struct_pid)
  2628			free_pid(pid);
  2629	bad_fork_cleanup_thread:
  2630		exit_thread(p);
  2631	bad_fork_cleanup_io:
  2632		if (p->io_context)
  2633			exit_io_context(p);
  2634	bad_fork_cleanup_namespaces:
  2635		exit_nsproxy_namespaces(p);
  2636	bad_fork_cleanup_mm:
  2637		sched_cache_fork_cleanup(p);
  2638		if (p->mm) {
  2639			mm_clear_owner(p->mm, p);
  2640			mmput(p->mm);
  2641		}
  2642	bad_fork_cleanup_signal:
  2643		if (!(clone_flags & CLONE_THREAD))
  2644			free_signal_struct(p->signal);
  2645	bad_fork_cleanup_sighand:
  2646		__cleanup_sighand(p->sighand);
  2647	bad_fork_cleanup_fs:
  2648		exit_fs(p); /* blocking */
  2649	bad_fork_cleanup_files:
  2650		exit_files(p); /* blocking */
  2651	bad_fork_cleanup_semundo:
  2652		exit_sem(p);
  2653	bad_fork_cleanup_security:
  2654		security_task_free(p);
  2655	bad_fork_cleanup_audit:
  2656		audit_free(p);
  2657	bad_fork_cleanup_perf:
  2658		perf_event_free_task(p);
  2659	bad_fork_sched_cancel_fork:
  2660		sched_cancel_fork(p);
  2661	bad_fork_cleanup_policy:
  2662		lockdep_free_task(p);
  2663	#ifdef CONFIG_NUMA
  2664		mpol_put(p->mempolicy);
  2665	#endif
  2666	bad_fork_cleanup_delayacct:
  2667		io_uring_free(p);
  2668		delayacct_tsk_free(p);
  2669	bad_fork_cleanup_count:
  2670		dec_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
  2671		exit_cred_namespaces(p);
  2672		exit_creds(p);
  2673	bad_fork_free:
  2674		WRITE_ONCE(p->__state, TASK_DEAD);
  2675		exit_task_stack_account(p);
  2676		put_task_stack(p);
  2677		delayed_free_task(p);
  2678	fork_out:
  2679		spin_lock_irq(&current->sighand->siglock);
  2680		hlist_del_init(&delayed.node);
  2681		spin_unlock_irq(&current->sighand->siglock);
  2682		return ERR_PTR(retval);
  2683	}
  2684	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

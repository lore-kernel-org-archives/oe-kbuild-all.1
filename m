Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036534;
	b=Jg7kyijba8SbI7q4ENJwcg2yu6BuKxoEdMmfP4/EHhjK5gDv6jrGXvbenh78RdQGIpuD
	 pXzYPL7/B7syQxwwwgrFDNUKGxEyU7wfTCJzyyrXZU77X9bAkOdLAipVgG4Yif5woBBgp
	 iOBaRzGPWNzO1aAL8vevlKXrn1Y5goLJcvCX837YjOjjtaG6PvxP2Th+Iyr4x0HdGNGha
	 f78h4kCUadqEkWvMyz1LM+vp9FtfC4NSEecIqgX2Kxkz0DN42703xbhvn7q6+efiZX65r
	 q2GRO0kV1Qhzj8GF/3dgBGUy31XTEPLhnETcSflc2A5k4ew55rBpXygZz4JsFNmcQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MgotyfzAqI1ha6gRP/HkMGnZmQYHmGwAhv5iwD2z0m0=;
	b=1UIAEdvIeKMstUKYFRuizsYvFI97Q4p/XQ0hn5jXr4f+1xDSPeEohkwuVbMHdWYYdw64
	 730X4aipWKdW+GJXDXiolhCo7Pb7QgY3YF/wpFsJdD+BR4zlGUka4dpk+VOu9JVx/zVSW
	 f7P6xTzpa4F+RgZqrIUBtl1OUEOjwYxJrGaoRFU5K7yH9WEejyf9x6sEkE9vNbjJYN96j
	 L0+N3hzNC8+0iA/sf+fiVA1oWC6opliGuIGeFK39aZEqKyE83SlbSkbnS7iLX+KZARLXx
	 yM/zCv44Oqbsd2qlZn7TQsGQZ9CDbnKO5p4X6UCRk/PHoFmykVrHjziOteGNdi5fiVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZcjaNkLw;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49615606A33B
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49615606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZcjaNkLw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798036532; x=1829572532;
  h=date:from:to:cc:subject:message-id;
  bh=MgotyfzAqI1ha6gRP/HkMGnZmQYHmGwAhv5iwD2z0m0=;
  b=ZcjaNkLwgyE8zKGIZQoHRPpCmtDFhxJbAunZb7OlYBMgIMZgh4lU4B47
   4e/+nKp2wuXKTXJA8NHUNkOq2TWV/4p17rgx+uA5ArWUwCIYUYe5dXlKv
   PDKzlzo8PxfNR2AqHhWwm+bM7C6qN0oiIwCWGHtdqnQsnBB+WQjnxFt+4
   wtZTBfI7/RRoU0OcT6lwQwthWG0d3QokQ10uriqsjGX4sE89ooC2ABYC/
   SBai/gSUfLnINIkpayr+Dk0sn52WZCHYtWvRCHAmN65HoleNHIgxsbAH3
   L2uiNrJUFRDP/O9UaEY0BrUJBWiIqloGEL6ddREXBJcRzFvfYToxy3iFy
   A==;
X-CSE-ConnectionGUID: cX6uMtrIRV+f19AtJXZMIw==
X-CSE-MsgGUID: tQmOoeXZQUGoQBvGtpp2Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7172003"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7172003"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:35:31 -0800
X-CSE-ConnectionGUID: ZRgRFFWITFS8dHFrkFRdUA==
X-CSE-MsgGUID: uUNgvoJJTayvPQGy49X/Gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19473884"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 06:35:30 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgNRA-000000001LL-0oFa;
	Wed, 23 Dec 2026 14:35:28 +0000
Date: Wed, 23 Dec 2026 15:34:45 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1] kernel/panic.c:335:
 warning: expecting prototype for panic(). Prototype was for vpanic() instead
Message-ID: <20261223152448.ut3PC5wP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   414423a66f0e5d71b9867c1bdaf2d78d90d2fd3e
commit: 0c77b9985754d3fd9096fc6c5abc56391174d553 [1/1] panic: Add vpanic()
config: arm-spear6xx_defconfig (https://download.01.org/0day-ci/archive/20261223/20261223152448.ut3PC5wP-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223152448.ut3PC5wP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223152448.ut3PC5wP-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/panic.c:335: warning: expecting prototype for panic(). Prototype was for vpanic() instead


vim +335 kernel/panic.c

b905039e428d639 Guilherme G. Piccoli 2023-02-26  326  
^1da177e4c3f415 Linus Torvalds       2005-04-16  327  /**
^1da177e4c3f415 Linus Torvalds       2005-04-16  328   * panic - halt the system
^1da177e4c3f415 Linus Torvalds       2005-04-16  329   * @fmt: The text string to print
0c77b9985754d3f Nam Cao              2026-11-11  330   * @args: Arguments for the format string
^1da177e4c3f415 Linus Torvalds       2005-04-16  331   *
15fff39bc39d1a7 Sravan Kumar Gundu   2026-11-11  332   * Display a message, then perform cleanups. This function never returns.
^1da177e4c3f415 Linus Torvalds       2005-04-16  333   */
0c77b9985754d3f Nam Cao              2026-11-11  334  void vpanic(const char *fmt, va_list args)
^1da177e4c3f415 Linus Torvalds       2005-04-16 @335  {
^1da177e4c3f415 Linus Torvalds       2005-04-16  336  	static char buf[1024];
b49dec1cf8ff1e0 Borislav Petkov      2018-10-30  337  	long i, i_next = 0, len;
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  338  	int state = 0;
1717f2096b543ce Hidehiro Kawai       2015-12-14  339  	int old_cpu, this_cpu;
b26e27ddfd2a986 Hidehiro Kawai       2016-08-02  340  	bool _crash_kexec_post_notifiers = crash_kexec_post_notifiers;
^1da177e4c3f415 Linus Torvalds       2005-04-16  341  
1a2383e8b84c045 Tiezhu Yang          2022-03-23  342  	if (panic_on_warn) {
1a2383e8b84c045 Tiezhu Yang          2022-03-23  343  		/*
1a2383e8b84c045 Tiezhu Yang          2022-03-23  344  		 * This thread may hit another WARN() in the panic path.
1a2383e8b84c045 Tiezhu Yang          2022-03-23  345  		 * Resetting this prevents additional WARN() from panicking the
1a2383e8b84c045 Tiezhu Yang          2022-03-23  346  		 * system on this thread.  Other threads are blocked by the
1a2383e8b84c045 Tiezhu Yang          2022-03-23  347  		 * panic_mutex in panic().
1a2383e8b84c045 Tiezhu Yang          2022-03-23  348  		 */
1a2383e8b84c045 Tiezhu Yang          2022-03-23  349  		panic_on_warn = 0;
1a2383e8b84c045 Tiezhu Yang          2022-03-23  350  	}
1a2383e8b84c045 Tiezhu Yang          2022-03-23  351  
190320c3b6640d4 Vikram Mulukutla     2012-07-30  352  	/*
190320c3b6640d4 Vikram Mulukutla     2012-07-30  353  	 * Disable local interrupts. This will prevent panic_smp_self_stop
190320c3b6640d4 Vikram Mulukutla     2012-07-30  354  	 * from deadlocking the first cpu that invokes the panic, since
190320c3b6640d4 Vikram Mulukutla     2012-07-30  355  	 * there is nothing to prevent an interrupt handler (that runs
1717f2096b543ce Hidehiro Kawai       2015-12-14  356  	 * after setting panic_cpu) from invoking panic() again.
190320c3b6640d4 Vikram Mulukutla     2012-07-30  357  	 */
190320c3b6640d4 Vikram Mulukutla     2012-07-30  358  	local_irq_disable();
20bb759a66be52c Will Deacon          2019-10-06  359  	preempt_disable_notrace();
190320c3b6640d4 Vikram Mulukutla     2012-07-30  360  
dc009d92435f994 Eric W. Biederman    2005-06-25  361  	/*
c95dbf27e201587 Ingo Molnar          2009-03-13  362  	 * It's possible to come here directly from a panic-assertion and
c95dbf27e201587 Ingo Molnar          2009-03-13  363  	 * not have preempt disabled. Some functions called from here want
dc009d92435f994 Eric W. Biederman    2005-06-25  364  	 * preempt to be disabled. No point enabling it later though...
93e13a360ba3319 Michael Holzheu      2012-01-12  365  	 *
93e13a360ba3319 Michael Holzheu      2012-01-12  366  	 * Only one CPU is allowed to execute the panic code from here. For
93e13a360ba3319 Michael Holzheu      2012-01-12  367  	 * multiple parallel invocations of panic, all other CPUs either
93e13a360ba3319 Michael Holzheu      2012-01-12  368  	 * stop themself or will wait until they are stopped by the 1st CPU
93e13a360ba3319 Michael Holzheu      2012-01-12  369  	 * with smp_send_stop().
1717f2096b543ce Hidehiro Kawai       2015-12-14  370  	 *
9734fe4dc22052d Uros Bizjak          2023-09-04  371  	 * cmpxchg success means this is the 1st CPU which comes here,
9734fe4dc22052d Uros Bizjak          2023-09-04  372  	 * so go ahead.
1717f2096b543ce Hidehiro Kawai       2015-12-14  373  	 * `old_cpu == this_cpu' means we came from nmi_panic() which sets
1717f2096b543ce Hidehiro Kawai       2015-12-14  374  	 * panic_cpu to this CPU.  In this case, this is also the 1st CPU.
dc009d92435f994 Eric W. Biederman    2005-06-25  375  	 */
9734fe4dc22052d Uros Bizjak          2023-09-04  376  	old_cpu = PANIC_CPU_INVALID;
1717f2096b543ce Hidehiro Kawai       2015-12-14  377  	this_cpu = raw_smp_processor_id();
1717f2096b543ce Hidehiro Kawai       2015-12-14  378  
9734fe4dc22052d Uros Bizjak          2023-09-04  379  	/* atomic_try_cmpxchg updates old_cpu on failure */
9734fe4dc22052d Uros Bizjak          2023-09-04  380  	if (atomic_try_cmpxchg(&panic_cpu, &old_cpu, this_cpu)) {
9734fe4dc22052d Uros Bizjak          2023-09-04  381  		/* go ahead */
9734fe4dc22052d Uros Bizjak          2023-09-04  382  	} else if (old_cpu != this_cpu)
93e13a360ba3319 Michael Holzheu      2012-01-12  383  		panic_smp_self_stop();
dc009d92435f994 Eric W. Biederman    2005-06-25  384  
5b530fc18324602 Anton Blanchard      2010-05-26  385  	console_verbose();
^1da177e4c3f415 Linus Torvalds       2005-04-16  386  	bust_spinlocks(1);
b49dec1cf8ff1e0 Borislav Petkov      2018-10-30  387  	len = vscnprintf(buf, sizeof(buf), fmt, args);
b49dec1cf8ff1e0 Borislav Petkov      2018-10-30  388  
b49dec1cf8ff1e0 Borislav Petkov      2018-10-30  389  	if (len && buf[len - 1] == '\n')
b49dec1cf8ff1e0 Borislav Petkov      2018-10-30  390  		buf[len - 1] = '\0';
b49dec1cf8ff1e0 Borislav Petkov      2018-10-30  391  
d7c0847fe3682a0 Fabian Frederick     2014-04-07  392  	pr_emerg("Kernel panic - not syncing: %s\n", buf);
5cb273013e182a3 Ingo Molnar          2008-02-14  393  #ifdef CONFIG_DEBUG_BUGVERBOSE
6e6f0a1f0fa6bba Andi Kleen           2012-01-12  394  	/*
6e6f0a1f0fa6bba Andi Kleen           2012-01-12  395  	 * Avoid nested stack-dumping if a panic occurs during oops processing
6e6f0a1f0fa6bba Andi Kleen           2012-01-12  396  	 */
026ee1f66aaa7f0 Jason Wessel         2012-04-12  397  	if (!test_taint(TAINT_DIE) && oops_in_progress <= 1)
5cb273013e182a3 Ingo Molnar          2008-02-14  398  		dump_stack();
5cb273013e182a3 Ingo Molnar          2008-02-14  399  #endif
^1da177e4c3f415 Linus Torvalds       2005-04-16  400  
7d92bda271ddcbb Douglas Anderson     2019-09-25  401  	/*
7d92bda271ddcbb Douglas Anderson     2019-09-25  402  	 * If kgdb is enabled, give it a chance to run before we stop all
7d92bda271ddcbb Douglas Anderson     2019-09-25  403  	 * the other CPUs or else we won't be able to debug processes left
7d92bda271ddcbb Douglas Anderson     2019-09-25  404  	 * running on them.
7d92bda271ddcbb Douglas Anderson     2019-09-25  405  	 */
7d92bda271ddcbb Douglas Anderson     2019-09-25  406  	kgdb_panic(buf);
7d92bda271ddcbb Douglas Anderson     2019-09-25  407  
dc009d92435f994 Eric W. Biederman    2005-06-25  408  	/*
dc009d92435f994 Eric W. Biederman    2005-06-25  409  	 * If we have crashed and we have a crash kernel loaded let it handle
dc009d92435f994 Eric W. Biederman    2005-06-25  410  	 * everything else.
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  411  	 * If we want to run this after calling panic_notifiers, pass
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  412  	 * the "crash_kexec_post_notifiers" option to the kernel.
7bbee5ca3896f69 Hidehiro Kawai       2015-12-14  413  	 *
7bbee5ca3896f69 Hidehiro Kawai       2015-12-14  414  	 * Bypass the panic_cpu check and call __crash_kexec directly.
dc009d92435f994 Eric W. Biederman    2005-06-25  415  	 */
b905039e428d639 Guilherme G. Piccoli 2023-02-26  416  	if (!_crash_kexec_post_notifiers)
7bbee5ca3896f69 Hidehiro Kawai       2015-12-14  417  		__crash_kexec(NULL);
dc009d92435f994 Eric W. Biederman    2005-06-25  418  
b905039e428d639 Guilherme G. Piccoli 2023-02-26  419  	panic_other_cpus_shutdown(_crash_kexec_post_notifiers);
^1da177e4c3f415 Linus Torvalds       2005-04-16  420  
e35a8884270bae1 John Ogness          2024-08-20  421  	printk_legacy_allow_panic_sync();
e35a8884270bae1 John Ogness          2024-08-20  422  
6723734cdff1521 Kees Cook            2013-09-11  423  	/*
6723734cdff1521 Kees Cook            2013-09-11  424  	 * Run any panic handlers, including those that might need to
6723734cdff1521 Kees Cook            2013-09-11  425  	 * add information to the kmsg dump output.
6723734cdff1521 Kees Cook            2013-09-11  426  	 */
e041c683412d5bf Alan Stern           2006-03-27  427  	atomic_notifier_call_chain(&panic_notifier_list, 0, buf);
^1da177e4c3f415 Linus Torvalds       2005-04-16  428  
f953f140f318a64 Guilherme G. Piccoli 2022-03-23  429  	panic_print_sys_info(false);
f953f140f318a64 Guilherme G. Piccoli 2022-03-23  430  
e1a261ba599eec9 Jocelyn Falempe      2024-07-02  431  	kmsg_dump_desc(KMSG_DUMP_PANIC, buf);
6723734cdff1521 Kees Cook            2013-09-11  432  
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  433  	/*
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  434  	 * If you doubt kdump always works fine in any situation,
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  435  	 * "crash_kexec_post_notifiers" offers you a chance to run
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  436  	 * panic_notifiers and dumping kmsg before kdump.
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  437  	 * Note: since some panic_notifiers can make crashed kernel
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  438  	 * more unstable, it can increase risks of the kdump failure too.
7bbee5ca3896f69 Hidehiro Kawai       2015-12-14  439  	 *
7bbee5ca3896f69 Hidehiro Kawai       2015-12-14  440  	 * Bypass the panic_cpu check and call __crash_kexec directly.
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  441  	 */
b26e27ddfd2a986 Hidehiro Kawai       2016-08-02  442  	if (_crash_kexec_post_notifiers)
7bbee5ca3896f69 Hidehiro Kawai       2015-12-14  443  		__crash_kexec(NULL);
f06e5153f4ae2e2 Masami Hiramatsu     2014-06-06  444  
c7c3f05e341a9a2 Sergey Senozhatsky   2018-10-25  445  	console_unblank();
d014e8894dfc523 Aaro Koskinen        2009-10-02  446  
08d78658f393fef Vitaly Kuznetsov     2015-11-06  447  	/*
08d78658f393fef Vitaly Kuznetsov     2015-11-06  448  	 * We may have ended up stopping the CPU holding the lock (in
08d78658f393fef Vitaly Kuznetsov     2015-11-06  449  	 * smp_send_stop()) while still having some valuable data in the console
08d78658f393fef Vitaly Kuznetsov     2015-11-06  450  	 * buffer.  Try to acquire the lock then release it regardless of the
7625b3a0007decf Vitaly Kuznetsov     2015-11-20  451  	 * result.  The release will also print the buffers out.  Locks debug
7625b3a0007decf Vitaly Kuznetsov     2015-11-20  452  	 * should be disabled to avoid reporting bad unlock balance when
7625b3a0007decf Vitaly Kuznetsov     2015-11-20  453  	 * panic() is not being callled from OOPS.
08d78658f393fef Vitaly Kuznetsov     2015-11-06  454  	 */
7625b3a0007decf Vitaly Kuznetsov     2015-11-20  455  	debug_locks_off();
de6da1e8bcf0dd2 Feng Tang            2019-05-17  456  	console_flush_on_panic(CONSOLE_FLUSH_PENDING);
08d78658f393fef Vitaly Kuznetsov     2015-11-06  457  
f953f140f318a64 Guilherme G. Piccoli 2022-03-23  458  	panic_print_sys_info(true);
d999bd9392dea7c Feng Tang            2019-01-03  459  
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  460  	if (!panic_blink)
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  461  		panic_blink = no_blink;
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  462  
dc009d92435f994 Eric W. Biederman    2005-06-25  463  	if (panic_timeout > 0) {
^1da177e4c3f415 Linus Torvalds       2005-04-16  464  		/*
^1da177e4c3f415 Linus Torvalds       2005-04-16  465  		 * Delay timeout seconds before rebooting the machine.
c95dbf27e201587 Ingo Molnar          2009-03-13  466  		 * We can't use the "normal" timers since we just panicked.
^1da177e4c3f415 Linus Torvalds       2005-04-16  467  		 */
ff7a28a074ccbea Jiri Slaby           2017-01-24  468  		pr_emerg("Rebooting in %d seconds..\n", panic_timeout);
c95dbf27e201587 Ingo Molnar          2009-03-13  469  
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  470  		for (i = 0; i < panic_timeout * 1000; i += PANIC_TIMER_STEP) {
^1da177e4c3f415 Linus Torvalds       2005-04-16  471  			touch_nmi_watchdog();
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  472  			if (i >= i_next) {
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  473  				i += panic_blink(state ^= 1);
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  474  				i_next = i + 3600 / PANIC_BLINK_SPD;
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  475  			}
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  476  			mdelay(PANIC_TIMER_STEP);
^1da177e4c3f415 Linus Torvalds       2005-04-16  477  		}
4302fbc8ec2ccae Hugh Dickins         2011-07-26  478  	}
4302fbc8ec2ccae Hugh Dickins         2011-07-26  479  	if (panic_timeout != 0) {
c95dbf27e201587 Ingo Molnar          2009-03-13  480  		/*
c95dbf27e201587 Ingo Molnar          2009-03-13  481  		 * This will not be a clean reboot, with everything
2f048ea81df94f7 Eric W. Biederman    2005-07-26  482  		 * shutting down.  But if there is a chance of
2f048ea81df94f7 Eric W. Biederman    2005-07-26  483  		 * rebooting the system it will be rebooted.
^1da177e4c3f415 Linus Torvalds       2005-04-16  484  		 */
b287a25a7148a89 Aaro Koskinen        2019-05-14  485  		if (panic_reboot_mode != REBOOT_UNDEFINED)
b287a25a7148a89 Aaro Koskinen        2019-05-14  486  			reboot_mode = panic_reboot_mode;
2f048ea81df94f7 Eric W. Biederman    2005-07-26  487  		emergency_restart();
^1da177e4c3f415 Linus Torvalds       2005-04-16  488  	}
^1da177e4c3f415 Linus Torvalds       2005-04-16  489  #ifdef __sparc__
^1da177e4c3f415 Linus Torvalds       2005-04-16  490  	{
^1da177e4c3f415 Linus Torvalds       2005-04-16  491  		extern int stop_a_enabled;
a271c241a6036d4 Tom 'spot' Callaway  2005-04-24  492  		/* Make sure the user can actually press Stop-A (L1-A) */
^1da177e4c3f415 Linus Torvalds       2005-04-16  493  		stop_a_enabled = 1;
7db60d05e5ccc0a Vijay Kumar          2017-02-01  494  		pr_emerg("Press Stop-A (L1-A) from sun keyboard or send break\n"
7db60d05e5ccc0a Vijay Kumar          2017-02-01  495  			 "twice on console to return to the boot prom\n");
^1da177e4c3f415 Linus Torvalds       2005-04-16  496  	}
^1da177e4c3f415 Linus Torvalds       2005-04-16  497  #endif
347a8dc3b815f0c Martin Schwidefsky   2006-01-06  498  #if defined(CONFIG_S390)
98587c2d894c34c Martin Schwidefsky   2019-04-30  499  	disabled_wait();
^1da177e4c3f415 Linus Torvalds       2005-04-16  500  #endif
5ad751053704df3 Borislav Petkov      2018-03-06  501  	pr_emerg("---[ end Kernel panic - not syncing: %s ]---\n", buf);
c39ea0b9dd24bf1 Feng Tang            2019-05-14  502  
c39ea0b9dd24bf1 Feng Tang            2019-05-14  503  	/* Do not scroll important messages printed above */
c39ea0b9dd24bf1 Feng Tang            2019-05-14  504  	suppress_printk = 1;
d988d9a9b9d180b John Ogness          2024-02-07  505  
d988d9a9b9d180b John Ogness          2024-02-07  506  	/*
d988d9a9b9d180b John Ogness          2024-02-07  507  	 * The final messages may not have been printed if in a context that
d988d9a9b9d180b John Ogness          2024-02-07  508  	 * defers printing (such as NMI) and irq_work is not available.
d988d9a9b9d180b John Ogness          2024-02-07  509  	 * Explicitly flush the kernel log buffer one last time.
d988d9a9b9d180b John Ogness          2024-02-07  510  	 */
d988d9a9b9d180b John Ogness          2024-02-07  511  	console_flush_on_panic(CONSOLE_FLUSH_PENDING);
5dde3b735413384 John Ogness          2024-08-20  512  	nbcon_atomic_flush_unsafe();
d988d9a9b9d180b John Ogness          2024-02-07  513  
^1da177e4c3f415 Linus Torvalds       2005-04-16  514  	local_irq_enable();
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  515  	for (i = 0; ; i += PANIC_TIMER_STEP) {
c22db9412736204 Jan Beulich          2006-02-10  516  		touch_softlockup_watchdog();
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  517  		if (i >= i_next) {
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  518  			i += panic_blink(state ^= 1);
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  519  			i_next = i + 3600 / PANIC_BLINK_SPD;
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  520  		}
c7ff0d9c92435e8 TAMUKI Shoichi       2010-08-10  521  		mdelay(PANIC_TIMER_STEP);
^1da177e4c3f415 Linus Torvalds       2005-04-16  522  	}
^1da177e4c3f415 Linus Torvalds       2005-04-16  523  }
0c77b9985754d3f Nam Cao              2026-11-11  524  EXPORT_SYMBOL(vpanic);
^1da177e4c3f415 Linus Torvalds       2005-04-16  525  

:::::: The code at line 335 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368599;
	b=1W9ggplam6ulriQ4hDvkCPZ2kIl8upxzBCP7Tpi7KXcZiY6psjOH/bnlGiOOsgabs04a
	 F1MQaGo/Fzm5qyGTcFWNVqPh29jC+HNHGYauw9Z4j56891/CGJsEBFCsprZIU2J6zjm83
	 lqtXCzPIRHz2zanfceYhByVNd/BcIkLSzOb80/UMy/c+yLoaBnNW9heCUXJcK4irTVeVx
	 lg0bMJ3br0xuCZV69nmWHPyfZKtsYIuquk2A56xTmOP4Vu2bOmWSgbfzzy9E7ef0vyuMg
	 XzYvjErMdL0eJ/v3C5eZAAajXnTzEpxoPgSF2KQ5T+RFIW+s1yhUAXT/kiegbF9J3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/zypHIE5dZ5g+mb8RFRqWXfPAe7TN9kpbILgKN8irco=;
	b=ILUZx4hXF1y9tlVhg7v5fN6lZZWc8WJmVFyPV7nEkevlk+OcUHZlfnUAYL8NbYXgrRak
	 Ced6GmO+Ld+aA1xpLxBbktGOW7SuAm6b1Um4BmPBSJ7x9IYjPfqrPCTogrLaEqdKtHMct
	 e8mhoQb683TKxnm10bdM+4LbYpP9HdNgOP7d2UCtes3W1Aits4g9go6EIQhcKDQw/5bqA
	 uVcv56ke2Cz8s7xzpcwkTVlyiDTmxeGYGGwoik/dldZS2ak1CXC05IefN5VhzAy66OGDD
	 c5onQswCzjAH03T7W4QDQJ3z9NV0oRoIrKJ981C7nkNcAM3Rgk6uwAQ85yCbT7IndYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XlDzwtFL;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6771606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 21:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6771606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XlDzwtFL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797368597; x=1828904597;
  h=date:from:to:cc:subject:message-id;
  bh=/zypHIE5dZ5g+mb8RFRqWXfPAe7TN9kpbILgKN8irco=;
  b=XlDzwtFLRFmpuVWaR7Jzk4ax3Ct/CsIKuF7XbvKefmyhqNLR7dyHIhdZ
   h+cd/x3R3B0m/RtNer9Cu1piwP/5uP9Scem+h6JIJZKoHs3J5sTLAPsP4
   bpXf3aj35/qIVVVIZ+q9+f8Oc90LV9MX/abNUfUDzZWoujmkHuaPE4/Ui
   XX1rSi03CL6ZTXo5OVurFri6pMhLcLqskJebki941+0xynaKx6Ao2ZSul
   8SBVhRucHNhpOztFSjYJurp5iIOYXBtktB+g3mEqZULysmJY9dEGajcUE
   p6A6L/SBMgQXWWcNDw4Ypdj1F03Yk3FXyLdKscajq5v8vWGI9d4fLZEu/
   Q==;
X-CSE-ConnectionGUID: XSY4Dv14R9am/Pw9N+M2Qw==
X-CSE-MsgGUID: OvqOoh/NTGK0KBwTqFaX3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6336936"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6336936"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:03:17 -0800
X-CSE-ConnectionGUID: kYeqMVb2RC+r1UD1am0PDg==
X-CSE-MsgGUID: OOWiPa6MStmINm+nnsNOrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17288566"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 15 Dec 2026 13:03:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdZg1-000000003PJ-1HUM;
	Tue, 15 Dec 2026 21:03:13 +0000
Date: Tue, 15 Dec 2026 22:02:13 +0100
From: kernel test robot <lkp@intel.com>
To: Christian Brauner <brauner@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Christian Brauner <christianvanbrauner@gmail.com>
Subject: [brauner-vfs:work.lockdep.nofault 7/10] ERROR: modpost:
 vmlinux: local symbol 'lockdep_set_lock_wait_type' was exported
Message-ID: <20261215215553.yGDTyedb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git work.lockdep.nofault
head:   0afa9c6b41c394eac84eb1211bf48fa8468d37c9
commit: 2e179a88b5c0790cee5274ee6fde35bfeeee6675 [7/10] lockdep: add lockdep_set_nofault()
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215215553.yGDTyedb-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215215553.yGDTyedb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215215553.yGDTyedb-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: vmlinux: local symbol '__wait_on_bit_lock' was exported
ERROR: modpost: vmlinux: local symbol 'out_of_line_wait_on_bit_lock' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_bit' was exported
ERROR: modpost: vmlinux: local symbol 'wake_up_bit' was exported
ERROR: modpost: vmlinux: local symbol '__var_waitqueue' was exported
ERROR: modpost: vmlinux: local symbol 'init_wait_var_entry' was exported
ERROR: modpost: vmlinux: local symbol 'wake_up_var' was exported
ERROR: modpost: vmlinux: local symbol 'bit_wait' was exported
ERROR: modpost: vmlinux: local symbol 'bit_wait_io' was exported
ERROR: modpost: vmlinux: local symbol 'bit_wait_timeout' was exported
ERROR: modpost: vmlinux: local symbol '__init_waitqueue_head' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue_priority' was exported
ERROR: modpost: vmlinux: local symbol 'add_wait_queue_priority_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'remove_wait_queue' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_locked' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_locked_key' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_sync_key' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_locked_sync_key' was exported
ERROR: modpost: vmlinux: local symbol '__wake_up_sync' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_wait' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_wait_exclusive' was exported
ERROR: modpost: vmlinux: local symbol 'init_wait_entry' was exported
ERROR: modpost: vmlinux: local symbol 'prepare_to_wait_event' was exported
ERROR: modpost: vmlinux: local symbol 'do_wait_intr' was exported
ERROR: modpost: vmlinux: local symbol 'do_wait_intr_irq' was exported
ERROR: modpost: vmlinux: local symbol 'finish_wait' was exported
ERROR: modpost: vmlinux: local symbol 'autoremove_wake_function' was exported
ERROR: modpost: vmlinux: local symbol 'wait_woken' was exported
ERROR: modpost: vmlinux: local symbol 'woken_wake_function' was exported
ERROR: modpost: vmlinux: local symbol 'woken_wake_bit_function' was exported
ERROR: modpost: vmlinux: local symbol 'psi_memstall_enter' was exported
ERROR: modpost: vmlinux: local symbol 'psi_memstall_leave' was exported
ERROR: modpost: vmlinux: local symbol 'sched_autogroup_create_attach' was exported
ERROR: modpost: vmlinux: local symbol 'sched_autogroup_detach' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_is_locked' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_init_lockdep' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_mutex_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol '_mutex_lock_killable' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_lock_interruptible_nested' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_lock_io_nested' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_lock' was exported
ERROR: modpost: vmlinux: local symbol 'ww_mutex_lock_interruptible' was exported
ERROR: modpost: vmlinux: local symbol '_mutex_trylock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_contention_begin' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_contention_begin' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_contention_begin' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_contention_end' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_contention_end' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_contention_end' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_contended_release' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_contended_release' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_contended_release' was exported
ERROR: modpost: vmlinux: local symbol 'atomic_dec_and_mutex_lock' was exported
ERROR: modpost: vmlinux: local symbol 'down' was exported
ERROR: modpost: vmlinux: local symbol 'down_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'down_killable' was exported
ERROR: modpost: vmlinux: local symbol 'down_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'down_timeout' was exported
ERROR: modpost: vmlinux: local symbol 'up' was exported
ERROR: modpost: vmlinux: local symbol '__init_rwsem' was exported
ERROR: modpost: vmlinux: local symbol 'down_read' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_killable' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'down_write' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_killable' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'up_read' was exported
ERROR: modpost: vmlinux: local symbol 'up_write' was exported
ERROR: modpost: vmlinux: local symbol 'downgrade_write' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_nested' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_killable_nested' was exported
ERROR: modpost: vmlinux: local symbol '_down_write_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'down_read_non_owner' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_nested' was exported
ERROR: modpost: vmlinux: local symbol 'down_write_killable_nested' was exported
ERROR: modpost: vmlinux: local symbol 'up_read_non_owner' was exported
ERROR: modpost: vmlinux: local symbol '__percpu_init_rwsem' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_free_rwsem' was exported
ERROR: modpost: vmlinux: local symbol '__percpu_down_read' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_is_read_locked' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_down_write' was exported
ERROR: modpost: vmlinux: local symbol 'percpu_up_write' was exported
ERROR: modpost: vmlinux: local symbol '__percpu_up_read' was exported
ERROR: modpost: vmlinux: local symbol 'warn_bogus_irq_restore' was exported
ERROR: modpost: vmlinux: local symbol '__devm_mutex_init' was exported
ERROR: modpost: vmlinux: local symbol 'mutex_destroy' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_recursion' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_register_key' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_hardirqs_on_prepare' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_hardirqs_on' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_hardirqs_off' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_init_map_type' was exported
>> ERROR: modpost: vmlinux: local symbol 'lockdep_set_lock_wait_type' was exported
ERROR: modpost: vmlinux: local symbol '__lockdep_no_validate__' was exported
ERROR: modpost: vmlinux: local symbol '__lockdep_no_track__' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_set_lock_cmp_fn' was exported
ERROR: modpost: vmlinux: local symbol 'lock_set_class' was exported
ERROR: modpost: vmlinux: local symbol 'lock_downgrade' was exported
ERROR: modpost: vmlinux: local symbol 'read_lock_is_recursive' was exported
ERROR: modpost: vmlinux: local symbol 'lock_acquire' was exported
ERROR: modpost: vmlinux: local symbol 'lock_release' was exported
ERROR: modpost: vmlinux: local symbol 'lock_sync' was exported
ERROR: modpost: vmlinux: local symbol 'lock_is_held_type' was exported
ERROR: modpost: vmlinux: local symbol 'lock_pin_lock' was exported
ERROR: modpost: vmlinux: local symbol 'lock_repin_lock' was exported
ERROR: modpost: vmlinux: local symbol 'lock_unpin_lock' was exported
ERROR: modpost: vmlinux: local symbol 'lock_sequence' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_unregister_key' was exported
ERROR: modpost: vmlinux: local symbol 'debug_check_no_locks_freed' was exported
ERROR: modpost: vmlinux: local symbol 'debug_check_no_locks_held' was exported
ERROR: modpost: vmlinux: local symbol 'debug_show_all_locks' was exported
ERROR: modpost: vmlinux: local symbol 'debug_show_held_locks' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_rcu_suspicious' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_trylock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_trylock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irqsave' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irq_disable' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_irqrestore' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_irq_enable' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_unlock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_trylock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock_irqsave' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_lock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock_irqrestore' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_read_unlock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_trylock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_irqsave' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_lock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock_irqrestore' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock_irq' was exported
ERROR: modpost: vmlinux: local symbol '_raw_write_unlock_bh' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_irqsave_nested' was exported
ERROR: modpost: vmlinux: local symbol '_raw_spin_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'in_lock_functions' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_base_init' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_rt_mutex_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_killable' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol '__rt_mutex_init' was exported
ERROR: modpost: vmlinux: local symbol '__raw_spin_lock_init' was exported
ERROR: modpost: vmlinux: local symbol '__rwlock_init' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_add_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_update_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_remove_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_add_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_remove_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'lock_system_sleep' was exported
ERROR: modpost: vmlinux: local symbol 'unlock_system_sleep' was exported
ERROR: modpost: vmlinux: local symbol 'ksys_sync_helper' was exported
ERROR: modpost: vmlinux: local symbol 'register_pm_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'unregister_pm_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'pm_report_hw_sleep_time' was exported
ERROR: modpost: vmlinux: local symbol 'pm_report_max_hw_sleep' was exported
ERROR: modpost: vmlinux: local symbol 'pm_wq' was exported
ERROR: modpost: vmlinux: local symbol 'pm_vt_switch_required' was exported
ERROR: modpost: vmlinux: local symbol 'pm_vt_switch_unregister' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend_target_state' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend_global_flags' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend_default_s2idle' was exported
ERROR: modpost: vmlinux: local symbol 's2idle_wake' was exported
ERROR: modpost: vmlinux: local symbol 'suspend_set_ops' was exported
ERROR: modpost: vmlinux: local symbol 'suspend_valid_only_mem' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend' was exported
ERROR: modpost: vmlinux: local symbol 'pm_hibernation_mode_is_suspend' was exported
ERROR: modpost: vmlinux: local symbol 'hibernation_set_ops' was exported
ERROR: modpost: vmlinux: local symbol 'system_entering_hibernation' was exported
ERROR: modpost: vmlinux: local symbol 'hibernate_quiet_exec' was exported
ERROR: modpost: vmlinux: local symbol 'console_printk' was exported
ERROR: modpost: vmlinux: local symbol 'ignore_console_lock_warning' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_console' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_console' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_console' was exported
ERROR: modpost: vmlinux: local symbol 'oops_in_progress' was exported
ERROR: modpost: vmlinux: local symbol 'console_list' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_assert_console_list_lock_held' was exported
ERROR: modpost: vmlinux: local symbol 'console_srcu_read_lock_is_held' was exported

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

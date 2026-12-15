Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329992;
	b=R2St5P1m5se3iBAtiZ31tegjkUH+lCpRPs0Kzt3Vz3QjR2xbaWCs8SYcbysnw3GkGc8D
	 PJDIFEUE+tokpi6geQgX52Q7ZxiAXZmzZgBbW+cLyUqdjYuRC/NeMirQx36IRruQTiOXl
	 YnCjiV9viixwfDVCOEAdc3rSYbC8F7eK50IbEn7NWN3bD5Tk5RBRThyQ2EIf4iZPFmaXJ
	 QJ6r3QVN9oBX5lsGvGGUylUFPYt4oIOM3fZXiw/dPFIFKIE+ZQBDOkNTFI/CpXwXQml/a
	 yZE7UwJWDjm1Lz0aAKHO2qL7R6jwfsnxgi5t6I3GhH8D9Ta5Sw0060GHTeby/jSeBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329992;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XtmZVh0GzphwOh6onKcz1Az65morA0zzHXq7ffgtBMI=;
	b=zqIAq3cq1t1WH+k10U9qLhBuQMX0rUD2B5Lu5EcRE2uMcLh+gndNtCLY9FoRt9TbyumH
	 E+abhwMjrsuMXwTyUHgBX/aBoMuJCc2egoDK8SN17+fTAWeTaKE6NlvafbDjHwqisirKZ
	 ogEdhAa4GoSi9NITfdoCjbe2wbYkxjEsSCX/Nkrj4PK4JiEHVXefZ7lHr2bS3YaHCAiGF
	 T2PgoRmArhe9W8TZRotHKiB1oC9NVOcwPpUGfEKDeJskmgN9zyEg7BZ3Hx6rBit7/42Qj
	 Ums2aId5FD6vvuDH47/55S/IHK0JCH1YvGff76C+LEReyT3f3UZZlXpnzLq2JVqg5tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CPO6c02I;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959EC606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 10:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CPO6c02I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797329991; x=1828865991;
  h=date:from:to:cc:subject:message-id;
  bh=XtmZVh0GzphwOh6onKcz1Az65morA0zzHXq7ffgtBMI=;
  b=CPO6c02IdK7uAvOUBEHxUMpuwL9h2lnKB7ZF8cY7C4Cl5P1tHpcqA3L1
   EU4CMQ6WvqCEUv9566tKl9a0C9LJ2YPvdMX5aZDUcq8bs+86/vLQ+AVTf
   moo8A3N2RUzDu2yOwKRTXVbBM78p/rm+EkizYaxBk0P+8ADdAFpdt5ZNB
   BeriqXBWRQH2Avtz+lJCsDhOpQEL0tGlmCoyjt5lv/vy7hhtYMJOv83vs
   O2Oikqn5nXxl7YNYOSxQRZk4/Po9XXxxJisein9oIk6xjW4CcR3ZujZ0E
   GrkJogRq8FRxlRL2p1Ec7ic2AEmCT48mFvR359ZL5f7CafBdgumC2s2oU
   A==;
X-CSE-ConnectionGUID: pUEB47JWRKWVwgyC3r5dOQ==
X-CSE-MsgGUID: X2uZhpQrQeixFFjcvoEuPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6375473"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6375473"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:19:51 -0800
X-CSE-ConnectionGUID: BvN8eA13T+aiJXyZM4YHxw==
X-CSE-MsgGUID: peo9xkzZQOiRkIThxSvhWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17173045"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 02:19:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdPdI-000000003F3-3KxE;
	Tue, 15 Dec 2026 10:19:44 +0000
Date: Tue, 15 Dec 2026 11:19:11 +0100
From: kernel test robot <lkp@intel.com>
To: Huiwen He <hehuiwen@kylinos.cn>
Cc: oe-kbuild-all@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>,
 Ian Bridges <icb@fastmail.org>, ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [linkinjeon-smb:ksmbd-for-next 67/91] ERROR: modpost:
 vmlinux: local symbol 'free_workqueue_attrs' was exported
Message-ID: <20261215111734.S379SxiS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git ksmbd-for-next
head:   9d42f13410d56c330a938865d0200a681f6f8f91
commit: 9dd730f5958cddf3267250c05cace31c68e873a9 [67/91] workqueue: export attribute and sysfs setup helpers
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215111734.S379SxiS-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215111734.S379SxiS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215111734.S379SxiS-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: vmlinux: local symbol 'walk_soft_reserve_res' was exported
ERROR: modpost: vmlinux: local symbol 'page_is_ram' was exported
ERROR: modpost: vmlinux: local symbol 'region_intersects' was exported
ERROR: modpost: vmlinux: local symbol 'region_intersects_soft_reserve' was exported
ERROR: modpost: vmlinux: local symbol 'find_resource_space' was exported
ERROR: modpost: vmlinux: local symbol 'allocate_resource' was exported
ERROR: modpost: vmlinux: local symbol 'insert_resource' was exported
ERROR: modpost: vmlinux: local symbol 'insert_resource_expand_to_fit' was exported
ERROR: modpost: vmlinux: local symbol 'remove_resource' was exported
ERROR: modpost: vmlinux: local symbol 'adjust_resource' was exported
ERROR: modpost: vmlinux: local symbol '__request_region' was exported
ERROR: modpost: vmlinux: local symbol '__release_region' was exported
ERROR: modpost: vmlinux: local symbol 'devm_request_resource' was exported
ERROR: modpost: vmlinux: local symbol 'devm_release_resource' was exported
ERROR: modpost: vmlinux: local symbol '__devm_request_region' was exported
ERROR: modpost: vmlinux: local symbol '__devm_release_region' was exported
ERROR: modpost: vmlinux: local symbol 'resource_list_create_entry' was exported
ERROR: modpost: vmlinux: local symbol 'resource_list_free' was exported
ERROR: modpost: vmlinux: local symbol 'sysctl_vals' was exported
ERROR: modpost: vmlinux: local symbol 'sysctl_long_vals' was exported
ERROR: modpost: vmlinux: local symbol 'proc_dou8vec_minmax' was exported
ERROR: modpost: vmlinux: local symbol 'proc_dobool' was exported
ERROR: modpost: vmlinux: local symbol 'proc_dointvec' was exported
ERROR: modpost: vmlinux: local symbol 'proc_douintvec' was exported
ERROR: modpost: vmlinux: local symbol 'proc_dointvec_minmax' was exported
ERROR: modpost: vmlinux: local symbol 'proc_douintvec_minmax' was exported
ERROR: modpost: vmlinux: local symbol 'proc_dostring' was exported
ERROR: modpost: vmlinux: local symbol 'proc_doulongvec_minmax' was exported
ERROR: modpost: vmlinux: local symbol 'proc_do_large_bitmap' was exported
ERROR: modpost: vmlinux: local symbol 'ns_capable' was exported
ERROR: modpost: vmlinux: local symbol 'ns_capable_noaudit' was exported
ERROR: modpost: vmlinux: local symbol 'ns_capable_setid' was exported
ERROR: modpost: vmlinux: local symbol 'capable' was exported
ERROR: modpost: vmlinux: local symbol 'capable_noaudit' was exported
ERROR: modpost: vmlinux: local symbol 'file_ns_capable' was exported
ERROR: modpost: vmlinux: local symbol 'capable_wrt_inode_uidgid' was exported
ERROR: modpost: vmlinux: local symbol 'task_user_regset_view' was exported
ERROR: modpost: vmlinux: local symbol 'init_binfmt_misc' was exported
ERROR: modpost: vmlinux: local symbol 'init_user_ns' was exported
ERROR: modpost: vmlinux: local symbol 'free_uid' was exported
ERROR: modpost: vmlinux: local symbol 'recalc_sigpending' was exported
ERROR: modpost: vmlinux: local symbol 'flush_signals' was exported
ERROR: modpost: vmlinux: local symbol 'dequeue_signal' was exported
ERROR: modpost: vmlinux: local symbol 'kill_pid_usb_asyncio' was exported
ERROR: modpost: vmlinux: local symbol 'send_sig_info' was exported
ERROR: modpost: vmlinux: local symbol 'send_sig' was exported
ERROR: modpost: vmlinux: local symbol 'force_sig' was exported
ERROR: modpost: vmlinux: local symbol 'send_sig_mceerr' was exported
ERROR: modpost: vmlinux: local symbol 'kill_pgrp' was exported
ERROR: modpost: vmlinux: local symbol 'kill_pid' was exported
ERROR: modpost: vmlinux: local symbol 'kill_cad_pid' was exported
ERROR: modpost: vmlinux: local symbol 'sigprocmask' was exported
ERROR: modpost: vmlinux: local symbol 'kernel_sigaction' was exported
ERROR: modpost: vmlinux: local symbol 'overflowuid' was exported
ERROR: modpost: vmlinux: local symbol 'overflowgid' was exported
ERROR: modpost: vmlinux: local symbol 'fs_overflowuid' was exported
ERROR: modpost: vmlinux: local symbol 'fs_overflowgid' was exported
ERROR: modpost: vmlinux: local symbol 'usermodehelper_read_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'usermodehelper_read_lock_wait' was exported
ERROR: modpost: vmlinux: local symbol 'usermodehelper_read_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'call_usermodehelper_setup' was exported
ERROR: modpost: vmlinux: local symbol 'call_usermodehelper_exec' was exported
ERROR: modpost: vmlinux: local symbol 'call_usermodehelper' was exported
ERROR: modpost: vmlinux: local symbol 'system_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_percpu_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_highpri_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_long_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_unbound_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_dfl_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_freezable_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_power_efficient_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_freezable_power_efficient_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_bh_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_bh_highpri_wq' was exported
ERROR: modpost: vmlinux: local symbol 'system_dfl_long_wq' was exported
ERROR: modpost: vmlinux: local symbol '__init_work' was exported
ERROR: modpost: vmlinux: local symbol 'destroy_work_on_stack' was exported
ERROR: modpost: vmlinux: local symbol 'destroy_delayed_work_on_stack' was exported
ERROR: modpost: vmlinux: local symbol 'queue_work_on' was exported
ERROR: modpost: vmlinux: local symbol 'queue_work_node' was exported
ERROR: modpost: vmlinux: local symbol 'delayed_work_timer_fn' was exported
ERROR: modpost: vmlinux: local symbol 'queue_delayed_work_on' was exported
ERROR: modpost: vmlinux: local symbol 'mod_delayed_work_on' was exported
ERROR: modpost: vmlinux: local symbol 'queue_rcu_work' was exported
ERROR: modpost: vmlinux: local symbol '__flush_workqueue' was exported
ERROR: modpost: vmlinux: local symbol 'drain_workqueue' was exported
ERROR: modpost: vmlinux: local symbol 'flush_work' was exported
ERROR: modpost: vmlinux: local symbol 'flush_delayed_work' was exported
ERROR: modpost: vmlinux: local symbol 'flush_rcu_work' was exported
ERROR: modpost: vmlinux: local symbol 'cancel_work' was exported
ERROR: modpost: vmlinux: local symbol 'cancel_work_sync' was exported
ERROR: modpost: vmlinux: local symbol 'cancel_delayed_work' was exported
ERROR: modpost: vmlinux: local symbol 'cancel_delayed_work_sync' was exported
ERROR: modpost: vmlinux: local symbol 'disable_work' was exported
ERROR: modpost: vmlinux: local symbol 'disable_work_sync' was exported
ERROR: modpost: vmlinux: local symbol 'enable_work' was exported
ERROR: modpost: vmlinux: local symbol 'disable_delayed_work' was exported
ERROR: modpost: vmlinux: local symbol 'disable_delayed_work_sync' was exported
ERROR: modpost: vmlinux: local symbol 'enable_delayed_work' was exported
ERROR: modpost: vmlinux: local symbol 'execute_in_process_context' was exported
>> ERROR: modpost: vmlinux: local symbol 'free_workqueue_attrs' was exported
>> ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_attrs_noprof' was exported
>> ERROR: modpost: vmlinux: local symbol 'apply_workqueue_attrs' was exported
ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_noprof' was exported
ERROR: modpost: vmlinux: local symbol 'devm_alloc_workqueue_noprof' was exported
ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_lockdep_map' was exported
ERROR: modpost: vmlinux: local symbol 'destroy_workqueue' was exported
ERROR: modpost: vmlinux: local symbol 'workqueue_set_max_active' was exported
ERROR: modpost: vmlinux: local symbol 'current_work' was exported
ERROR: modpost: vmlinux: local symbol 'current_is_workqueue_mem_reclaim' was exported
ERROR: modpost: vmlinux: local symbol 'workqueue_congested' was exported
ERROR: modpost: vmlinux: local symbol 'work_busy' was exported
ERROR: modpost: vmlinux: local symbol 'set_worker_desc' was exported
>> ERROR: modpost: vmlinux: local symbol 'workqueue_sysfs_register' was exported
ERROR: modpost: vmlinux: local symbol '__warn_flushing_systemwide_wq' was exported
ERROR: modpost: vmlinux: local symbol 'init_pid_ns' was exported
ERROR: modpost: vmlinux: local symbol 'put_pid' was exported
ERROR: modpost: vmlinux: local symbol 'find_pid_ns' was exported
ERROR: modpost: vmlinux: local symbol 'find_vpid' was exported
ERROR: modpost: vmlinux: local symbol 'pid_task' was exported
ERROR: modpost: vmlinux: local symbol 'get_task_pid' was exported
ERROR: modpost: vmlinux: local symbol 'get_pid_task' was exported
ERROR: modpost: vmlinux: local symbol 'find_get_pid' was exported
ERROR: modpost: vmlinux: local symbol 'pid_nr_ns' was exported
ERROR: modpost: vmlinux: local symbol 'pid_vnr' was exported
ERROR: modpost: vmlinux: local symbol '__task_pid_nr_ns' was exported
ERROR: modpost: vmlinux: local symbol 'task_active_pid_ns' was exported
ERROR: modpost: vmlinux: local symbol 'find_ge_pid' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_byte' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_byte' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_byte' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_short' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_short' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_short' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_ushort' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_ushort' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_ushort' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_int' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_int' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_int' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_uint' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_uint' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_uint' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_long' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_long' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_long' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_ulong' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_ulong' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_ulong' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_ullong' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_ullong' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_ullong' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_hexint' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_hexint' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_hexint' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_uint_minmax' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_charp' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_charp' was exported
ERROR: modpost: vmlinux: local symbol 'param_free_charp' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_charp' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_bool' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_bool' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_bool' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_bool_enable_only' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_bool_enable_only' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_invbool' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_invbool' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_invbool' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_bint' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_bint' was exported
ERROR: modpost: vmlinux: local symbol 'param_array_ops' was exported
ERROR: modpost: vmlinux: local symbol 'param_set_copystring' was exported
ERROR: modpost: vmlinux: local symbol 'param_get_string' was exported
ERROR: modpost: vmlinux: local symbol 'param_ops_string' was exported
ERROR: modpost: vmlinux: local symbol 'kernel_param_lock' was exported
ERROR: modpost: vmlinux: local symbol 'kernel_param_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_should_stop' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_should_park' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_freezable_should_stop' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_func' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_data' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_parkme' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_complete_and_exit' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_create_on_node' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_bind' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_create_on_cpu' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_unpark' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_park' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_stop' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_stop_put' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_affine_preferred' was exported
ERROR: modpost: vmlinux: local symbol '__kthread_init_worker' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_worker_fn' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_create_worker_on_node' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_create_worker_on_cpu' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_queue_work' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_delayed_work_timer_fn' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_queue_delayed_work' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_flush_work' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_mod_delayed_work' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_cancel_work_sync' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_cancel_delayed_work_sync' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_flush_worker' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_destroy_worker' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_use_mm' was exported
ERROR: modpost: vmlinux: local symbol 'kthread_unuse_mm' was exported
ERROR: modpost: vmlinux: local symbol 'net_ns_tree' was exported
ERROR: modpost: vmlinux: local symbol '__ns_tree_remove' was exported
ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_register' was exported
ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_register_unique_prio' was exported
ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_unregister' was exported
ERROR: modpost: vmlinux: local symbol 'devm_atomic_notifier_chain_register' was exported
ERROR: modpost: vmlinux: local symbol 'atomic_notifier_call_chain' was exported
ERROR: modpost: vmlinux: local symbol 'blocking_notifier_chain_register' was exported

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386164;
	b=LryCS2HZqZ8fe+msG/9wVrVYhmVMwmmUNB46znpD0MmcHziJA1svdjqcpv+4JvVEZSY7
	 nmyrM8BSdKvKTQn2YF0FfBYxzRsAAoehYw7HeMuJU93du4L1m+Pz4nHTqHZxNgJGTI+Q7
	 2c1+V3z6PiJFJp1dYeyWO4uSb9IZobs7Ax4jsoPQ3ATpwvbwiLhRyvx5nYeJVs5nIXrvh
	 ulqS7oMMJeme6GS1ncJGGU3HrP2ti7caBgsQuAwcNgZARiLgSgInD3uSmVtuLsedsVAqv
	 GTDLCjebhjt2H8zHvImQhMBdB2UBNSknzQ76KxNzXzcf6rgx4O8/WS4nOhxmDq8b4DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386164;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VS0tJ1sl3W4bt3VXjCUM2vGlV1GVoDbA3VFDcspRBjk=;
	b=Gu2K9FujXPsxm3YsLe0I5/TwTWlMQVxtRBbUNUxFJNeWEYcODTaSgvh6qHRGYS61ZU7N
	 3N0Qjm15cgg7uNnv566h6YoUYE2/5K5jLYESogVCNZ3z+yhaEQhCi3Z/TZlYJfdOj6Qcw
	 3dEeeayw55lfYlbe9DZ1VuMi43SJ6kmtQOc+bWAJqdGDvpvK3bu8W6Rz7Mk7NYyQs8mD/
	 ulbZSImN0zqSNtqdjNZ/yBxxCgOrj7oJQc8FrKV+jZ56/pnC+kzYZJwki9JCq9OiErDMU
	 YVfPJpF6YOmkdI2v4NBCsmRIifb8USRsTHIgNHOywIt8XgtT+ZALItRRpr4KR/jKozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443AA606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 01:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: d27f9448f8f311f19a56ed5b684f684d-20261216
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_TXT, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_LANG, HR_MAILER_MTBG, HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN
	HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE
	HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED
	SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO
	GTI_C_BU, AMN_T1, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ccd2ab1e-459a-4f17-acda-ca7786c02cee,IP:15,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ccd2ab1e-459a-4f17-acda-ca7786c02cee,IP:15,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:d81411e5f17cb08a35710b07bcb6710b,BulkI
	D:2612160955563D6CQFEK,BulkQuantity:0,SF:10|64|66|78|80|81|82|83|102|127|1
	53|841|865|898,TC:nil,Content:0|15|52|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT
	:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d27f9448f8f311f19a56ed5b684f684d-20261216
X-User: hehuiwen@kylinos.cn
Received: from [192.168.3.165] [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <hehuiwen@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1727531556; Wed, 16 Dec 2026 09:55:51 +0800
Message-ID: <1774bf7f-af41-44e0-88ca-f617d38b5f06@kylinos.cn>
Date: Wed, 16 Dec 2026 09:55:28 +0800
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [linkinjeon-smb:ksmbd-for-next 67/91] ERROR: modpost: vmlinux:
 local symbol 'free_workqueue_attrs' was exported
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>,
 Ian Bridges <icb@fastmail.org>, ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20261215111734.S379SxiS-lkp@intel.com>
Content-Language: en-US
From: Huiwen He <hehuiwen@kylinos.cn>
In-Reply-To: <20261215111734.S379SxiS-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi all,

I reproduced this issue with the reported config and GCC 16.2.0.
The parent commit also fails with the same errors. This patch only
adds four more exports to the list.

The config builds a 32-bit LoongArch kernel with DWARF5 enabled.
The resulting vmlinux.o contains over 19 million symbols, exceeding
the 24-bit symbol index limit of ELF32 relocations.

I checked the relocation entries and found that the symbol indices
were truncated, causing modpost to reference local symbols instead
of the actual exported symbols.

Relinking vmlinux.o with --strip-debug also makes modpost pass.

This appears to be a pre-existing build issue unrelated to this
patch.

Thanks,
Huiwen

在 2026/12/15 18:19, kernel test robot 写道:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git ksmbd-for-next
> head:   9d42f13410d56c330a938865d0200a681f6f8f91
> commit: 9dd730f5958cddf3267250c05cace31c68e873a9 [67/91] workqueue: export attribute and sysfs setup helpers
> config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215111734.S379SxiS-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215111734.S379SxiS-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215111734.S379SxiS-lkp@intel.com/
> 
> All errors (new ones prefixed by >>, old ones prefixed by <<):
> 
> ERROR: modpost: vmlinux: local symbol 'walk_soft_reserve_res' was exported
> ERROR: modpost: vmlinux: local symbol 'page_is_ram' was exported
> ERROR: modpost: vmlinux: local symbol 'region_intersects' was exported
> ERROR: modpost: vmlinux: local symbol 'region_intersects_soft_reserve' was exported
> ERROR: modpost: vmlinux: local symbol 'find_resource_space' was exported
> ERROR: modpost: vmlinux: local symbol 'allocate_resource' was exported
> ERROR: modpost: vmlinux: local symbol 'insert_resource' was exported
> ERROR: modpost: vmlinux: local symbol 'insert_resource_expand_to_fit' was exported
> ERROR: modpost: vmlinux: local symbol 'remove_resource' was exported
> ERROR: modpost: vmlinux: local symbol 'adjust_resource' was exported
> ERROR: modpost: vmlinux: local symbol '__request_region' was exported
> ERROR: modpost: vmlinux: local symbol '__release_region' was exported
> ERROR: modpost: vmlinux: local symbol 'devm_request_resource' was exported
> ERROR: modpost: vmlinux: local symbol 'devm_release_resource' was exported
> ERROR: modpost: vmlinux: local symbol '__devm_request_region' was exported
> ERROR: modpost: vmlinux: local symbol '__devm_release_region' was exported
> ERROR: modpost: vmlinux: local symbol 'resource_list_create_entry' was exported
> ERROR: modpost: vmlinux: local symbol 'resource_list_free' was exported
> ERROR: modpost: vmlinux: local symbol 'sysctl_vals' was exported
> ERROR: modpost: vmlinux: local symbol 'sysctl_long_vals' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_dou8vec_minmax' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_dobool' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_dointvec' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_douintvec' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_dointvec_minmax' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_douintvec_minmax' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_dostring' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_doulongvec_minmax' was exported
> ERROR: modpost: vmlinux: local symbol 'proc_do_large_bitmap' was exported
> ERROR: modpost: vmlinux: local symbol 'ns_capable' was exported
> ERROR: modpost: vmlinux: local symbol 'ns_capable_noaudit' was exported
> ERROR: modpost: vmlinux: local symbol 'ns_capable_setid' was exported
> ERROR: modpost: vmlinux: local symbol 'capable' was exported
> ERROR: modpost: vmlinux: local symbol 'capable_noaudit' was exported
> ERROR: modpost: vmlinux: local symbol 'file_ns_capable' was exported
> ERROR: modpost: vmlinux: local symbol 'capable_wrt_inode_uidgid' was exported
> ERROR: modpost: vmlinux: local symbol 'task_user_regset_view' was exported
> ERROR: modpost: vmlinux: local symbol 'init_binfmt_misc' was exported
> ERROR: modpost: vmlinux: local symbol 'init_user_ns' was exported
> ERROR: modpost: vmlinux: local symbol 'free_uid' was exported
> ERROR: modpost: vmlinux: local symbol 'recalc_sigpending' was exported
> ERROR: modpost: vmlinux: local symbol 'flush_signals' was exported
> ERROR: modpost: vmlinux: local symbol 'dequeue_signal' was exported
> ERROR: modpost: vmlinux: local symbol 'kill_pid_usb_asyncio' was exported
> ERROR: modpost: vmlinux: local symbol 'send_sig_info' was exported
> ERROR: modpost: vmlinux: local symbol 'send_sig' was exported
> ERROR: modpost: vmlinux: local symbol 'force_sig' was exported
> ERROR: modpost: vmlinux: local symbol 'send_sig_mceerr' was exported
> ERROR: modpost: vmlinux: local symbol 'kill_pgrp' was exported
> ERROR: modpost: vmlinux: local symbol 'kill_pid' was exported
> ERROR: modpost: vmlinux: local symbol 'kill_cad_pid' was exported
> ERROR: modpost: vmlinux: local symbol 'sigprocmask' was exported
> ERROR: modpost: vmlinux: local symbol 'kernel_sigaction' was exported
> ERROR: modpost: vmlinux: local symbol 'overflowuid' was exported
> ERROR: modpost: vmlinux: local symbol 'overflowgid' was exported
> ERROR: modpost: vmlinux: local symbol 'fs_overflowuid' was exported
> ERROR: modpost: vmlinux: local symbol 'fs_overflowgid' was exported
> ERROR: modpost: vmlinux: local symbol 'usermodehelper_read_trylock' was exported
> ERROR: modpost: vmlinux: local symbol 'usermodehelper_read_lock_wait' was exported
> ERROR: modpost: vmlinux: local symbol 'usermodehelper_read_unlock' was exported
> ERROR: modpost: vmlinux: local symbol 'call_usermodehelper_setup' was exported
> ERROR: modpost: vmlinux: local symbol 'call_usermodehelper_exec' was exported
> ERROR: modpost: vmlinux: local symbol 'call_usermodehelper' was exported
> ERROR: modpost: vmlinux: local symbol 'system_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_percpu_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_highpri_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_long_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_unbound_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_dfl_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_freezable_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_power_efficient_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_freezable_power_efficient_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_bh_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_bh_highpri_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'system_dfl_long_wq' was exported
> ERROR: modpost: vmlinux: local symbol '__init_work' was exported
> ERROR: modpost: vmlinux: local symbol 'destroy_work_on_stack' was exported
> ERROR: modpost: vmlinux: local symbol 'destroy_delayed_work_on_stack' was exported
> ERROR: modpost: vmlinux: local symbol 'queue_work_on' was exported
> ERROR: modpost: vmlinux: local symbol 'queue_work_node' was exported
> ERROR: modpost: vmlinux: local symbol 'delayed_work_timer_fn' was exported
> ERROR: modpost: vmlinux: local symbol 'queue_delayed_work_on' was exported
> ERROR: modpost: vmlinux: local symbol 'mod_delayed_work_on' was exported
> ERROR: modpost: vmlinux: local symbol 'queue_rcu_work' was exported
> ERROR: modpost: vmlinux: local symbol '__flush_workqueue' was exported
> ERROR: modpost: vmlinux: local symbol 'drain_workqueue' was exported
> ERROR: modpost: vmlinux: local symbol 'flush_work' was exported
> ERROR: modpost: vmlinux: local symbol 'flush_delayed_work' was exported
> ERROR: modpost: vmlinux: local symbol 'flush_rcu_work' was exported
> ERROR: modpost: vmlinux: local symbol 'cancel_work' was exported
> ERROR: modpost: vmlinux: local symbol 'cancel_work_sync' was exported
> ERROR: modpost: vmlinux: local symbol 'cancel_delayed_work' was exported
> ERROR: modpost: vmlinux: local symbol 'cancel_delayed_work_sync' was exported
> ERROR: modpost: vmlinux: local symbol 'disable_work' was exported
> ERROR: modpost: vmlinux: local symbol 'disable_work_sync' was exported
> ERROR: modpost: vmlinux: local symbol 'enable_work' was exported
> ERROR: modpost: vmlinux: local symbol 'disable_delayed_work' was exported
> ERROR: modpost: vmlinux: local symbol 'disable_delayed_work_sync' was exported
> ERROR: modpost: vmlinux: local symbol 'enable_delayed_work' was exported
> ERROR: modpost: vmlinux: local symbol 'execute_in_process_context' was exported
>>> ERROR: modpost: vmlinux: local symbol 'free_workqueue_attrs' was exported
>>> ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_attrs_noprof' was exported
>>> ERROR: modpost: vmlinux: local symbol 'apply_workqueue_attrs' was exported
> ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_noprof' was exported
> ERROR: modpost: vmlinux: local symbol 'devm_alloc_workqueue_noprof' was exported
> ERROR: modpost: vmlinux: local symbol 'alloc_workqueue_lockdep_map' was exported
> ERROR: modpost: vmlinux: local symbol 'destroy_workqueue' was exported
> ERROR: modpost: vmlinux: local symbol 'workqueue_set_max_active' was exported
> ERROR: modpost: vmlinux: local symbol 'current_work' was exported
> ERROR: modpost: vmlinux: local symbol 'current_is_workqueue_mem_reclaim' was exported
> ERROR: modpost: vmlinux: local symbol 'workqueue_congested' was exported
> ERROR: modpost: vmlinux: local symbol 'work_busy' was exported
> ERROR: modpost: vmlinux: local symbol 'set_worker_desc' was exported
>>> ERROR: modpost: vmlinux: local symbol 'workqueue_sysfs_register' was exported
> ERROR: modpost: vmlinux: local symbol '__warn_flushing_systemwide_wq' was exported
> ERROR: modpost: vmlinux: local symbol 'init_pid_ns' was exported
> ERROR: modpost: vmlinux: local symbol 'put_pid' was exported
> ERROR: modpost: vmlinux: local symbol 'find_pid_ns' was exported
> ERROR: modpost: vmlinux: local symbol 'find_vpid' was exported
> ERROR: modpost: vmlinux: local symbol 'pid_task' was exported
> ERROR: modpost: vmlinux: local symbol 'get_task_pid' was exported
> ERROR: modpost: vmlinux: local symbol 'get_pid_task' was exported
> ERROR: modpost: vmlinux: local symbol 'find_get_pid' was exported
> ERROR: modpost: vmlinux: local symbol 'pid_nr_ns' was exported
> ERROR: modpost: vmlinux: local symbol 'pid_vnr' was exported
> ERROR: modpost: vmlinux: local symbol '__task_pid_nr_ns' was exported
> ERROR: modpost: vmlinux: local symbol 'task_active_pid_ns' was exported
> ERROR: modpost: vmlinux: local symbol 'find_ge_pid' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_byte' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_byte' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_byte' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_short' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_short' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_short' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_ushort' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_ushort' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_ushort' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_int' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_int' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_int' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_uint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_uint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_uint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_long' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_long' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_long' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_ulong' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_ulong' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_ulong' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_ullong' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_ullong' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_ullong' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_hexint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_hexint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_hexint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_uint_minmax' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_charp' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_charp' was exported
> ERROR: modpost: vmlinux: local symbol 'param_free_charp' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_charp' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_bool' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_bool' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_bool' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_bool_enable_only' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_bool_enable_only' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_invbool' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_invbool' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_invbool' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_bint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_bint' was exported
> ERROR: modpost: vmlinux: local symbol 'param_array_ops' was exported
> ERROR: modpost: vmlinux: local symbol 'param_set_copystring' was exported
> ERROR: modpost: vmlinux: local symbol 'param_get_string' was exported
> ERROR: modpost: vmlinux: local symbol 'param_ops_string' was exported
> ERROR: modpost: vmlinux: local symbol 'kernel_param_lock' was exported
> ERROR: modpost: vmlinux: local symbol 'kernel_param_unlock' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_should_stop' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_should_park' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_freezable_should_stop' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_func' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_data' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_parkme' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_complete_and_exit' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_create_on_node' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_bind' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_create_on_cpu' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_unpark' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_park' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_stop' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_stop_put' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_affine_preferred' was exported
> ERROR: modpost: vmlinux: local symbol '__kthread_init_worker' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_worker_fn' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_create_worker_on_node' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_create_worker_on_cpu' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_queue_work' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_delayed_work_timer_fn' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_queue_delayed_work' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_flush_work' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_mod_delayed_work' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_cancel_work_sync' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_cancel_delayed_work_sync' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_flush_worker' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_destroy_worker' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_use_mm' was exported
> ERROR: modpost: vmlinux: local symbol 'kthread_unuse_mm' was exported
> ERROR: modpost: vmlinux: local symbol 'net_ns_tree' was exported
> ERROR: modpost: vmlinux: local symbol '__ns_tree_remove' was exported
> ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_register' was exported
> ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_register_unique_prio' was exported
> ERROR: modpost: vmlinux: local symbol 'atomic_notifier_chain_unregister' was exported
> ERROR: modpost: vmlinux: local symbol 'devm_atomic_notifier_chain_register' was exported
> ERROR: modpost: vmlinux: local symbol 'atomic_notifier_call_chain' was exported
> ERROR: modpost: vmlinux: local symbol 'blocking_notifier_chain_register' was exported
> 


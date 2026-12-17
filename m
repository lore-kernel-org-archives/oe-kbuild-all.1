Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485629;
	b=iXrS3ibzcvqKFDAS17mj+35SBfQfxbuRLnBUYf5du0tefWfjILbHCLAfaTu36ELcj0zG
	 TSF3a3wCMdPBvCCs6vVMn3rSJli9+zfh1F1h+ZOWciXvisT/OpDC56IB0tTnOqPG+nkoB
	 T8EIEjZ8ue4IijlIvc3+/5VNTHv+IWggCiwDjKJbst8+GnyhB88Ctu2nc1VM4nFUo0KtN
	 qew2zTPZSC5KEOHtKbA4IFAqH+c6GP+BQcgzJdXx4cW6x0tz3f01T87CMKgaiTFeEjcBm
	 +yT2fLI3GbR2qYdqzQ5Vi2fX/u7mxKdixNzJ7+zzVDh2w7J8RLGu258kQ6GlPxbmLhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485629;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QGj6bubLZ6yH5vYzq+1td1NgGoNwHi8lz3f4cDTiWsc=;
	b=dfq+F9MflmZ942byWaREJgWQ2JFdSATB7+sIIKSd4iaMkZT22NYhGtb6cAR0HK2X4eH6
	 ecFBaDOGiLDGYE1YJdQOH2SjE2pzIh2CnQ1YEHGypEB8GIwAduVjxS9KNMmBk2imlnSbj
	 vb2qyr2jnAIXp/J5esj3K4TQbgwlGnqLLiDr5Y6l8/CiaLkUznj9rdrFzLrafneVv8lTm
	 lz4N+9kFW+Ze3MMLZ1S/MrB4GC6iE7WIZvUWUhIESDmzR6mXIFM3omFKQdaHrZXeDD9Jq
	 sov7lxCIF19KxHpw8tZHYi8UyPZ/iONrDIbE7NVAaS7rkLK7HIl3aS7JwWevh08hoLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mJEUpu/0";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6781D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 05:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6781D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJEUpu/0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797485628; x=1829021628;
  h=date:from:to:cc:subject:message-id;
  bh=QGj6bubLZ6yH5vYzq+1td1NgGoNwHi8lz3f4cDTiWsc=;
  b=mJEUpu/0+j+Do4TOQd+V619oDDQ9ychGY0NNaPXckpFvkLekyHqGJmQ4
   EZITh/S0HPguF5We4aVpviEoc5K7nFoJ+OqpJEs50lJ7JlFRihKD4E2Cc
   C0zY5idOs5YmD8vSYiA3dtF4GOml6VcgSCVMpm/6f6EdR0KMaOzzcp0py
   MUKUeC51KsmPTU5NCzy1RsjrpCa2Cr4pnlSmYQlmSAFrga0QllaycSRMS
   3qRubplc8VLpRfRFKzPEqrYbCStBnsMlzLpCjqQ/Dv0rsS+CUtDpDKCzu
   /iiv37q7doNs8zk+lH584qTmDpQeZDIXU9tVVNyOiT0dFdFZ53tZdwC8O
   w==;
X-CSE-ConnectionGUID: 4zRRdwabRpejU4ZwtMabWA==
X-CSE-MsgGUID: d5amiSrkQxair/iQPkMi5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6598598"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6598598"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 21:33:47 -0800
X-CSE-ConnectionGUID: tIcB6LvETPCIPp3fTene+g==
X-CSE-MsgGUID: QUox6hwsSB+ySpjpjNem/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19554055"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 16 Dec 2026 21:33:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe47c-0000000042r-0Yxh;
	Thu, 17 Dec 2026 05:33:44 +0000
Date: Thu, 17 Dec 2026 06:33:29 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/11]
 include/trace/hooks/fs.h:65:1: sparse: sparse: incorrect type in assignment
 (different address spaces)
Message-ID: <20261217062750.Y92To4Kp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   2541bd86a54a17b951edd5c36b568fa40224ee51
commit: 40f6a120de68c51979874552d42baa1a203a4f06 [0/11] ANDROID: writeback: add vendor hooks to do a hierarchical writeback control
config: i386-randconfig-2302-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217062750.Y92To4Kp-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217062750.Y92To4Kp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217062750.Y92To4Kp-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/fcntl.c:1059:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   fs/fcntl.c:1059:9: sparse:    struct fasync_struct [noderef] __rcu *
   fs/fcntl.c:1059:9: sparse:    struct fasync_struct *
   fs/fcntl.c:1137:22: sparse: sparse: incompatible types in comparison expression (different address spaces):
   fs/fcntl.c:1137:22: sparse:    struct fasync_struct [noderef] __rcu *
   fs/fcntl.c:1137:22: sparse:    struct fasync_struct *
   fs/fcntl.c:1148:33: sparse: sparse: incompatible types in comparison expression (different address spaces):
   fs/fcntl.c:1148:33: sparse:    struct fasync_struct [noderef] __rcu *
   fs/fcntl.c:1148:33: sparse:    struct fasync_struct *
   fs/fcntl.c:300:9: sparse: sparse: context imbalance in 'f_getown_ex' - different lock contexts for basic block
   fs/fcntl.c: note: in included file:
>> include/trace/hooks/fs.h:65:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/fs.h:65:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/fs.h:65:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs

vim +65 include/trace/hooks/fs.h

    14	
    15	DECLARE_HOOK(android_vh_ep_create_wakeup_source,
    16		TP_PROTO(char *name, int len),
    17		TP_ARGS(name, len));
    18	
    19	DECLARE_HOOK(android_vh_timerfd_create,
    20		TP_PROTO(char *name, int len),
    21		TP_ARGS(name, len));
    22	
    23	DECLARE_HOOK(android_vh_f2fs_printk,
    24		TP_PROTO(unsigned long s_flag, struct va_format *vaf, int level, bool limit_rate),
    25		TP_ARGS(s_flag, vaf, level, limit_rate));
    26	
    27	DECLARE_HOOK(android_vh_f2fs_create,
    28		TP_PROTO(struct inode *inode, struct dentry *dentry),
    29		TP_ARGS(inode, dentry));
    30	
    31	DECLARE_HOOK(android_vh_f2fs_set_bio_flag,
    32		TP_PROTO(struct folio *folio, struct bio *bio),
    33		TP_ARGS(folio, bio));
    34	
    35	DECLARE_HOOK(android_vh_wb_dirty_limits,
    36		TP_PROTO(unsigned long *thresh, struct bdi_writeback *wb),
    37		TP_ARGS(thresh, wb));
    38	
    39	DECLARE_HOOK(android_vh_evict,
    40		TP_PROTO(struct inode *inode),
    41		TP_ARGS(inode));
    42	
    43	DECLARE_HOOK(android_vh_inode_io_list_del,
    44		TP_PROTO(struct inode *inode, struct bdi_writeback *wb),
    45		TP_ARGS(inode, wb));
    46	
    47	DECLARE_HOOK(android_vh_redirty_tail_locked,
    48		TP_PROTO(struct list_head **target_list, struct inode *inode,
    49			 struct bdi_writeback *wb),
    50		TP_ARGS(target_list, inode, wb));
    51	
    52	DECLARE_HOOK(android_vh_queue_io,
    53		TP_PROTO(struct bdi_writeback *wb, unsigned int for_kupdate,
    54			 unsigned long dirtied_before, int *moved),
    55		TP_ARGS(wb, for_kupdate, dirtied_before, moved));
    56	
    57	DECLARE_HOOK(android_vh_mark_inode_dirty,
    58		TP_PROTO(struct inode *inode, struct bdi_writeback *wb, struct list_head **dirty_list),
    59		TP_ARGS(inode, wb, dirty_list));
    60	
    61	DECLARE_HOOK(android_vh_vfs_fsync_range,
    62		TP_PROTO(struct inode *inode, unsigned long *cut_off),
    63		TP_ARGS(inode, cut_off));
    64	
  > 65	DECLARE_RESTRICTED_HOOK(android_rvh_do_fcntl,
    66		TP_PROTO(struct file *filp, unsigned int cmd, unsigned long arg, long *err),
    67		TP_ARGS(filp, cmd, arg, err), 1);
    68	#endif /* _TRACE_HOOK_FS_H */
    69	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

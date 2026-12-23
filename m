Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070028;
	b=PWZd9bKdku90vN9bElE6DDd35IGm7Ji035teRR90OrPGDVFZgDUB364r2R7MbC4dNty8
	 Ry8jEzGXeKWAs5vxXVEF473zpOjUPvEii7J6+15oleMRmV3iM6RnAcy/VD1z4WaK+/zK0
	 qM4YjwLWqlkkMJecy9xYyvD0BKxaf256Ft3yEFDOuCHUlBKFRDsRWtBzlRFZwIfNHkA0g
	 WFLYb9g23BhH6h5NZABRue8jcLdJiaoaIY0xw/agaSVmhKiaJcbZ3vHbAI75VsIDgo9fQ
	 6HOApXknCu+Y105Q4lbiA0AtG+htF0/nC4uxtwogdj5fRa0eYpO5B823dk0b5MiI+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8QqU4eFJIObLfiSS4JmRvzvnuV7/UL52MnASd0N7enw=;
	b=cbnEc/vbzFS7A/80M/oTx2UBupWs9/Z4fw0plNJm1ktw5nXuOrRzp/MvP+BfKoEkmir7
	 FAHB+ZTfl2154vcn3ZsZQC6WWYEeHKj1dJXeOY0TGu9f03tELLqWqF3GADsK/+KlvSrXT
	 nE+A2XJHkmR9KpI88ZAl98vc4Cm2MoBsCflmewsDQtQJxw37dfkCCUVeFmj4PPlXQdWfM
	 ZkImn9OgFw+OYB6l4adgF982qflEK+HNngEKkx5uPLWTxLnx8h7WdwaR9LhRphOM9E/+q
	 3B5KiSUpceWPcrP5MiROUV1dVm+PJAhnyEaflIOLvaFPnotNF3fWltdAeDTqD8SzmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R67aYAau;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353F1606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 23:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R67aYAau
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798070027; x=1829606027;
  h=date:from:to:cc:subject:message-id;
  bh=8QqU4eFJIObLfiSS4JmRvzvnuV7/UL52MnASd0N7enw=;
  b=R67aYAau7984AHn7bCr/vGeWadQq4ilQehBLwWiQLmdYz8DzSdvBvp5Y
   qdlmn5fvIy2uPyu8xifrcoWUv/ltAiIEr+8pAFXmA7i2I6n8CiHo9C+ul
   ZhbBucRI5MqJe9LGBLnhs700MwkD37bnb6YvvBzI0frE4OpRw7e7SRs+z
   pGKxguvYMC3FoLM54JFgcBsqgJAIP1HowMRMZzs4hIQgkFsrxXYlNANcj
   SlvFZ+zR6kGirrGSucAgZwlNhm7/fu8m1QwrA5lE+cZKb8pqF5Hko1tSh
   ZUacZrzfQizSzjdOKLWOA5hfC/uJOk3PaOTFyRYa0dIK/iRMTZkcC7kvK
   w==;
X-CSE-ConnectionGUID: Dq+2NAI8T4OBz30+OpBmMg==
X-CSE-MsgGUID: Of3TAWheRYSIJuda9huhHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7251814"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7251814"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:53:47 -0800
X-CSE-ConnectionGUID: CIYS8QTSRaitlWMYizn38Q==
X-CSE-MsgGUID: pg++ZtV3Q9eFiSSvmK4Y1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19124577"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 23 Dec 2026 15:53:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgW9O-000000001Zb-3ZMM;
	Wed, 23 Dec 2026 23:53:42 +0000
Date: Thu, 24 Dec 2026 00:52:57 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-2026-09 1/1]
 drivers/virt/gunyah/vm_mgr_mem.c:43:22: sparse: sparse: incorrect type in
 assignment (different base types)
Message-ID: <20261224004255.ORjebAU8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-09
head:   82eee82057d8cc5988b3526b36ff144a09e31883
commit: 72fead00db10b0ef65952020297ebb71fb7f5b79 [1/1] ANDROID: gunyah: vm_mgr: Coalesce folios being shared with the VM
config: arm64-randconfig-r2303-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224004255.ORjebAU8-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224004255.ORjebAU8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224004255.ORjebAU8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/virt/gunyah/vm_mgr_mem.c:43:22: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long long [usertype] size @@     got restricted __le64 [usertype] size @@
   drivers/virt/gunyah/vm_mgr_mem.c:43:22: sparse:     expected unsigned long long [usertype] size
   drivers/virt/gunyah/vm_mgr_mem.c:43:22: sparse:     got restricted __le64 [usertype] size
>> drivers/virt/gunyah/vm_mgr_mem.c:567:20: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long entry_size @@     got restricted __le64 [usertype] @@
   drivers/virt/gunyah/vm_mgr_mem.c:567:20: sparse:     expected unsigned long entry_size
   drivers/virt/gunyah/vm_mgr_mem.c:567:20: sparse:     got restricted __le64 [usertype]
>> drivers/virt/gunyah/vm_mgr_mem.c:573:44: sparse: sparse: invalid assignment: +=
   drivers/virt/gunyah/vm_mgr_mem.c:573:44: sparse:    left side has type unsigned long
   drivers/virt/gunyah/vm_mgr_mem.c:573:44: sparse:    right side has type restricted __le64
>> drivers/virt/gunyah/vm_mgr_mem.c:576:67: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __le64 [usertype] size @@     got unsigned long entry_size @@
   drivers/virt/gunyah/vm_mgr_mem.c:576:67: sparse:     expected restricted __le64 [usertype] size
   drivers/virt/gunyah/vm_mgr_mem.c:576:67: sparse:     got unsigned long entry_size
   drivers/virt/gunyah/vm_mgr_mem.c:579:44: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long entry_size @@     got restricted __le64 [usertype] @@
   drivers/virt/gunyah/vm_mgr_mem.c:579:44: sparse:     expected unsigned long entry_size
   drivers/virt/gunyah/vm_mgr_mem.c:579:44: sparse:     got restricted __le64 [usertype]
   drivers/virt/gunyah/vm_mgr_mem.c:587:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __le64 [usertype] size @@     got unsigned long entry_size @@
   drivers/virt/gunyah/vm_mgr_mem.c:587:43: sparse:     expected restricted __le64 [usertype] size
   drivers/virt/gunyah/vm_mgr_mem.c:587:43: sparse:     got unsigned long entry_size

vim +43 drivers/virt/gunyah/vm_mgr_mem.c

    24	
    25	int gunyah_vm_parcel_to_paged(struct gunyah_vm *ghvm,
    26				      struct gunyah_rm_mem_parcel *parcel, u64 gfn,
    27				      u64 nr)
    28	{
    29		struct gunyah_rm_mem_entry *entry;
    30		unsigned long i, tag = 0;
    31		struct folio *folio;
    32		pgoff_t off = 0;
    33		u64 size;
    34		int ret;
    35	
    36		if (parcel->n_acl_entries > 1)
    37			tag |= SHARE_TAG;
    38		if (parcel->acl_entries[0].perms & GUNYAH_RM_ACL_W)
    39			tag |= WRITE_TAG;
    40	
    41		for (i = 0; i < parcel->n_mem_entries; i++) {
    42			entry = &parcel->mem_entries[i];
  > 43			size = entry->size;
    44			folio = pfn_folio(PHYS_PFN(le64_to_cpu(entry->phys_addr)));
    45			while (size > 0) {
    46				ret = mtree_insert_range(&ghvm->mm, gfn + off,
    47							 gfn + off + folio_nr_pages(folio) - 1,
    48							 xa_tag_pointer(folio, tag),
    49							 GFP_KERNEL);
    50				if (ret) {
    51					WARN_ON(ret != -ENOMEM);
    52					gunyah_vm_mm_erase_range(ghvm, gfn, off - 1);
    53					return ret;
    54				}
    55				off += folio_nr_pages(folio);
    56				size -= folio_size(folio);
    57				folio = folio_next(folio);
    58			}
    59		}
    60		BUG_ON(off != nr);
    61	
    62		return 0;
    63	}
    64	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

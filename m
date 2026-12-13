Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195049;
	b=i/RxnaXul6OWns+Im5qViVXx/qHV0pTk+Qbvm9rSI0WZF1RNUQfbw+t2Yc81uCFKdkWi
	 il2E9nzRI4JfncQbY7YGGQZXwqVqb6JcgNMzLZks8lKqOn/Lt3GSLMvDn3em85V+Gm2i/
	 G2kiYteUEMHbI0CMlP2uMZCpesISkhSevEuyI5lnsh5gYF+/85H1YUS7a11hoAEb9d08t
	 EouIS3BJW9AJYhWbJCBHaT3+82RvXxVW3EWezj+YuEiNR54rGqcGQZXeJWcQE78UyGGlw
	 LXlAaTwA48HSliVo3M2RkweZARDbITDZqfwcd5QKc4KAsucXlaGVY0JYsz+j+hakENA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195049;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ybFIbiFYx9Y933LqPWUYesIqRe39Wud/TvF0/LKj86A=;
	b=ZFYALqZD8vhSbyLYgEtyrKzyMCq5tI41bqdsMev06PK1RV3193X5jM1KZnWnExpLzvlA
	 3FhW/NidhY5VfBM7sgYCJANRH75TQc2ckB9Rio/Vo10yMzkEOA/gWn0zrw1+EEybXBMnf
	 cOfJVZn+kRj6iiYQHIpQJa94INCgD4j/RNpIy+XmqkvRGzggygN2ZbB3CKSa5jAyRuTPT
	 sbSVYNbgUZsWaW9FWodaXgEPb/DC5G/MRhqeXnQvrpZuoKT9Y/4QeV26hg9JB4L9k6vdA
	 AMYsLSqnqfUVXkd8WfmdQA9iT6OVOuqnbZxTpFQeWLIBNvIhkfDOTjOZwSY2QPb9F1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FTfd4auX;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FC4606A32C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 20:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FC4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FTfd4auX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797195049; x=1828731049;
  h=date:from:to:cc:subject:message-id;
  bh=ybFIbiFYx9Y933LqPWUYesIqRe39Wud/TvF0/LKj86A=;
  b=FTfd4auXPyoo/Tqy78pUd75wGt6iD9p3YNYCNRXKR+gn+zrIiGEeJncF
   8SFVLYItO/oIXpv6IsPY0aDlIeC7aecSP/B9e/qZKcdULL9LXAsF+UPwJ
   zbZfW3PFnP/MwAf4pZ1M44mwwiW7uuD/zisio4dzT0w6J8NTFSO/mYepL
   roMkHmYo8qCyTSPoegJd9tzdUWlX381yFagjaIoeN2AdrX3OSnHFYXATj
   gMrmERyB7Sbbf1JuuA35Cxzs8edAQ8WEgHUNhu2RNDW1L21oI5PzT16T9
   wr15PBxCmSG1bwIAClIuxYgLCuisBtaLCKi0obwu8N5jRu3QmfY+kh9Mh
   A==;
X-CSE-ConnectionGUID: vhcamObQQ7On1ZQ3UCHF9A==
X-CSE-MsgGUID: 8meTp+AnS7mNnVLodbO2HQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6130909"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6130909"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 12:50:47 -0800
X-CSE-ConnectionGUID: OM8xRp+JT7KawAAYSaQEsg==
X-CSE-MsgGUID: oD2o9VW1SGKKHuNFV+thLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16896718"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 13 Dec 2026 12:50:46 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcqWp-000000002eN-19Jf;
	Sun, 13 Dec 2026 20:50:43 +0000
Date: Sun, 13 Dec 2026 21:50:29 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: [mm:for-test 6/7] mm/userfaultfd.c:648:29: warning: variable
 'dst_ptep' is uninitialized when used here
Message-ID: <20261213214650.Rkq3PdLG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git for-test
head:   68784161be9b7c5c6e1be441163f41ef137c9477
commit: 5c0e1e8a9b6bdb94774c81baffc50e64a4ebc1f2 [6/7] Merge https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new into for-test
config: powerpc-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213214650.Rkq3PdLG-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/userfaultfd.c:648:29: warning: variable 'dst_ptep' is uninitialized when used here [-Wuninitialized]
     648 |                 if (pte_is_uffd_wp_marker(dst_ptep))
         |                                           ^~~~~~~~
   mm/userfaultfd.c:627:36: note: initialize the variable 'dst_ptep' to silence this warning
     627 |         pte_t _dst_pte, *dst_pte, dst_ptep;
         |                                           ^
         |                                            = 0
   1 warning generated.


vim +/dst_ptep +648 mm/userfaultfd.c

c1a4de99fada21 Andrea Arcangeli          2015-09-04  621  
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  622) static int mfill_atomic_pte_zeropage(struct mfill_state *state)
c1a4de99fada21 Andrea Arcangeli          2015-09-04  623  {
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  624) 	struct vm_area_struct *dst_vma = state->vma;
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  625) 	unsigned long dst_addr = state->dst_addr;
db0062d2c0357e Mike Rapoport (Microsoft  2026-04-02  626) 	pmd_t *dst_pmd = state->pmd;
5f5e18b41a3bee Andrew Morton             2026-12-11  627  	pte_t _dst_pte, *dst_pte, dst_ptep;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  628  	spinlock_t *ptl;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  629  	int ret;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  630  
f74991b4e3836d Mike Rapoport (Microsoft  2026-04-02  631) 	if (mm_forbids_zeropage(dst_vma->vm_mm) ||
f74991b4e3836d Mike Rapoport (Microsoft  2026-04-02  632) 	    (dst_vma->vm_flags & VM_SHARED))
6a55175732f80e Tal Zussman               2026-11-17  633  		return mfill_atomic_pte_folio(state);
90a7592da14951 David Hildenbrand         2024-04-11  634  
9a1d0c738b45ea Mike Rapoport (Microsoft  2026-02-11  635) 	_dst_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
c1a4de99fada21 Andrea Arcangeli          2015-09-04  636  					 dst_vma->vm_page_prot));
3622d3cde30898 Hugh Dickins              2023-06-08  637  	ret = -EAGAIN;
61c5004022f56c Axel Rasmussen            2023-03-14  638  	dst_pte = pte_offset_map_lock(dst_vma->vm_mm, dst_pmd, dst_addr, &ptl);
3622d3cde30898 Hugh Dickins              2023-06-08  639  	if (!dst_pte)
3622d3cde30898 Hugh Dickins              2023-06-08  640  		goto out;
435cdb41a76fcf Axel Rasmussen            2023-07-07  641  	if (mfill_file_over_size(dst_vma, dst_addr)) {
e2a50c1f64145a Andrea Arcangeli          2018-11-30  642  		ret = -EFAULT;
e2a50c1f64145a Andrea Arcangeli          2018-11-30  643  		goto out_unlock;
e2a50c1f64145a Andrea Arcangeli          2018-11-30  644  	}
e2a50c1f64145a Andrea Arcangeli          2018-11-30  645  	ret = -EEXIST;
5f5e18b41a3bee Andrew Morton             2026-12-11  646  	/* A uffd-wp marker holds no data, only the protection: keep that */
5f5e18b41a3bee Andrew Morton             2026-12-11  647  	if (unlikely(!pte_none(dst_ptep))) {
5f5e18b41a3bee Andrew Morton             2026-12-11 @648  		if (pte_is_uffd_wp_marker(dst_ptep))
5f5e18b41a3bee Andrew Morton             2026-12-11  649  			_dst_pte = pte_mkuffd(_dst_pte);
5f5e18b41a3bee Andrew Morton             2026-12-11  650  		else
c1a4de99fada21 Andrea Arcangeli          2015-09-04  651  			goto out_unlock;
5f5e18b41a3bee Andrew Morton             2026-12-11  652  	}
d145571ba0780b David Hildenbrand (Arm    2026-12-04  653) 	if (!vma_may_populate_pgtable(dst_vma)) {
d145571ba0780b David Hildenbrand (Arm    2026-12-04  654) 		ret = -EFAULT;
d145571ba0780b David Hildenbrand (Arm    2026-12-04  655) 		goto out_unlock;
d145571ba0780b David Hildenbrand (Arm    2026-12-04  656) 	}
61c5004022f56c Axel Rasmussen            2023-03-14  657  	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
c1a4de99fada21 Andrea Arcangeli          2015-09-04  658  	/* No need to invalidate - it was non-present before */
c1a4de99fada21 Andrea Arcangeli          2015-09-04  659  	update_mmu_cache(dst_vma, dst_addr, dst_pte);
c1a4de99fada21 Andrea Arcangeli          2015-09-04  660  	ret = 0;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  661  out_unlock:
c1a4de99fada21 Andrea Arcangeli          2015-09-04  662  	pte_unmap_unlock(dst_pte, ptl);
3622d3cde30898 Hugh Dickins              2023-06-08  663  out:
c1a4de99fada21 Andrea Arcangeli          2015-09-04  664  	return ret;
c1a4de99fada21 Andrea Arcangeli          2015-09-04  665  }
c1a4de99fada21 Andrea Arcangeli          2015-09-04  666  

:::::: The code at line 648 was first introduced by commit
:::::: 5f5e18b41a3bee559522cfd09212a05fbe303941 userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker

:::::: TO: Andrew Morton <akpm@linux-foundation.org>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

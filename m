Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256810;
	b=QBhbRFL9KxnR63KhLj2l0NVLIgz8udc9Ym7PyKeyDW3y0Pe3aDrf6g+BbkGs4GYI+kmW
	 wjzHWDlPMI54EBFrLFXDndvhwrRb6zZ9dGz9U9iy9kfvtMYHIGYZObDfu+M/nTKOgfmsO
	 1AyzgY9VKfgk3eic/jb5RV4h5Nv3i03KCi8rKHpX0SoLb/9ke1oJR5KuUGKuXNEA2RF/a
	 PiyfPnTIJjwVcKG/w45DYSTi5KvWxY6bKAu74Z+n3nJI/jXacIxRT+AJoBq4NEZZElCEj
	 UIT8e/lH1UGg/sVPgKOKy9Nv6aQZ0EiWCNPqvhaOZ3NWHp6P4tgdN508jcnZ9S+ZrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gaPWAYBiwhnc55OFUoxZbM5LkT1CKX4HadDWHt9/a38=;
	b=Est/kZLsZPX0Xq0VJSuAO5juXRHIZDdnPrXRfY+S5LS6J9UjNa0MLDOZvUyz2DT/H4FV
	 UqVt9hydv39pE4F+YlRUeq+vFY8i0E8Z3CRWz1LtqN0J0CwE87dZllpo2TpfvrDj+HWu5
	 AblaisAnhp2pR2QB0Liy03Iu1u/asOLzXG/ZpIIRSyyzvb4TSaHFSxkwBLEhUSJlg5OC5
	 pEPe1w4COC24EjlXjMfqL7VXLO2DO3mVybOXm7iv4jk5ohepYr6w1fXw/u6Umc1v9oAjo
	 v7ocg3DnjLZ9urwP/ME60GNsKkJoqiDBHpRxEYQZtwRWGK7o4Pq+DqXrZeNLKCPPyXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkexfSHE;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0B2606A331
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 14:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0B2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkexfSHE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256810; x=1828792810;
  h=date:from:to:cc:subject:message-id;
  bh=gaPWAYBiwhnc55OFUoxZbM5LkT1CKX4HadDWHt9/a38=;
  b=GkexfSHEUjeIm+UlTLEi++AD09DGR6v5bnuwhFekUrEk76TkWEj91ujp
   v13Q/XNnFmsG6XwmgZUJMjyHCIPDFKiZR9fWyN7CBhViZly14QqWUiVHT
   KP586RqgSz7enZs4DeCJjVa5MWuS69IIZtcL45tNHIAnCL5yQHhAWmHEA
   J9L4iHcRvKlQp4DbWqF/WpSmduMSYpzwTSOzraxhvanemF2i80XVGuT6H
   q0F8MROE45PA8rTRi1iCMpeb8pfcmpaS1c8fjCeL/tK7YRKM55xJVBZp+
   RemV0kNgMvDdCSOm68n13r/mOGbhhuelFpy3bw/5bBm1+Bo5FPoe6JDpB
   A==;
X-CSE-ConnectionGUID: /KUr6sFUTuuZLbgC4EGV6Q==
X-CSE-MsgGUID: ZH5nxXPkTOeGLpASbm0pCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6398741"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6398741"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:00:09 -0800
X-CSE-ConnectionGUID: cKLKj8ypSXi6niTxq5YlcQ==
X-CSE-MsgGUID: elJST5+VR7+KbhWzHTwxKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16584863"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 14 Dec 2026 06:00:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd6ay-000000002td-0WOp;
	Mon, 14 Dec 2026 14:00:04 +0000
Date: Mon, 14 Dec 2026 14:59:58 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 134/134] mm/gup.c:879:22:
 sparse: sparse: cast truncates bits from constant value (80000000000000
 becomes 0)
Message-ID: <20261214145052.vOYQVINq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   46fb4c9be100f0ed27a98c022346bc2d833d1299
commit: 3c77682d80d07e673c7e6eb04f2211688ab494c4 [134/134] mm: move alloc tag to mm
config: arm-randconfig-r2308-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214145052.vOYQVINq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214145052.vOYQVINq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3c77682d80d0 ("mm: move alloc tag to mm")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214145052.vOYQVINq-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/gup.c:879:22: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
   mm/gup.c:2857:21: sparse: sparse: cast truncates bits from constant value (100000000000000 becomes 0)

vim +879 mm/gup.c

19be0eaffa3ac7 Linus Torvalds          2016-10-13  801  
69e68b4f03135d Kiryl Shutsemau         2014-06-04  802  static struct page *follow_page_pte(struct vm_area_struct *vma,
d3f7922b929a92 Alistair Popple         2025-09-04  803  		unsigned long address, pmd_t *pmd, unsigned int flags)
69e68b4f03135d Kiryl Shutsemau         2014-06-04  804  {
69e68b4f03135d Kiryl Shutsemau         2014-06-04  805  	struct mm_struct *mm = vma->vm_mm;
b967c64890d293 David Hildenbrand       2024-07-29  806  	struct folio *folio;
69e68b4f03135d Kiryl Shutsemau         2014-06-04  807  	struct page *page;
69e68b4f03135d Kiryl Shutsemau         2014-06-04  808  	spinlock_t *ptl;
69e68b4f03135d Kiryl Shutsemau         2014-06-04  809  	pte_t *ptep, pte;
f28d43636d6f94 Claudio Imbrenda        2020-04-01  810  	int ret;
69e68b4f03135d Kiryl Shutsemau         2014-06-04  811  
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  812  	ptep = pte_offset_map_lock(mm, pmd, address, &ptl);
04dee9e85cf50a Hugh Dickins            2023-06-08  813  	if (!ptep)
878b0c4516210b Peter Xu                2024-03-27  814  		return no_page_table(vma, flags, address);
c33c794828f212 Ryan Roberts            2023-06-12  815  	pte = ptep_get(ptep);
f7355e99d9f71f David Hildenbrand       2022-10-21  816  	if (!pte_present(pte))
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  817  		goto no_page;
d74943a2f3cdad David Hildenbrand       2023-08-03  818  	if (pte_protnone(pte) && !gup_can_follow_protnone(vma, flags))
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  819  		goto no_page;
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  820  
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  821  	page = vm_normal_page(vma, address, pte);
5535be30997176 David Hildenbrand       2022-08-09  822  
5535be30997176 David Hildenbrand       2022-08-09  823  	/*
fd2825b0760a10 Alistair Popple         2025-06-19  824  	 * We only care about anon pages in can_follow_write_pte().
5535be30997176 David Hildenbrand       2022-08-09  825  	 */
5535be30997176 David Hildenbrand       2022-08-09  826  	if ((flags & FOLL_WRITE) &&
5535be30997176 David Hildenbrand       2022-08-09  827  	    !can_follow_write_pte(pte, page, vma, flags)) {
5535be30997176 David Hildenbrand       2022-08-09  828  		page = NULL;
5535be30997176 David Hildenbrand       2022-08-09  829  		goto out;
5535be30997176 David Hildenbrand       2022-08-09  830  	}
5535be30997176 David Hildenbrand       2022-08-09  831  
fd2825b0760a10 Alistair Popple         2025-06-19  832  	if (unlikely(!page)) {
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  833  		if (flags & FOLL_DUMP) {
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  834  			/* Avoid special (like zero) pages in core dumps */
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  835  			page = ERR_PTR(-EFAULT);
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  836  			goto out;
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  837  		}
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  838  
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  839  		if (is_zero_pfn(pte_pfn(pte))) {
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  840  			page = pte_page(pte);
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  841  		} else {
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  842  			ret = follow_pfn_pte(vma, address, ptep, flags);
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  843  			page = ERR_PTR(ret);
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  844  			goto out;
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  845  		}
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  846  	}
b967c64890d293 David Hildenbrand       2024-07-29  847  	folio = page_folio(page);
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  848  
84209e87c6963f David Hildenbrand       2022-11-16  849  	if (!pte_write(pte) && gup_must_unshare(vma, flags, page)) {
a7f226604170ac David Hildenbrand       2022-05-09  850  		page = ERR_PTR(-EMLINK);
a7f226604170ac David Hildenbrand       2022-05-09  851  		goto out;
a7f226604170ac David Hildenbrand       2022-05-09  852  	}
b6a2619c60b41a David Hildenbrand       2022-05-09  853  
792b429db7e021 David Hildenbrand       2025-06-04  854  	VM_WARN_ON_ONCE_PAGE((flags & FOLL_PIN) && PageAnon(page) &&
b6a2619c60b41a David Hildenbrand       2022-05-09  855  			     !PageAnonExclusive(page), page);
b6a2619c60b41a David Hildenbrand       2022-05-09  856  
f442fa6141379a Yang Shi                2024-06-28  857  	/* try_grab_folio() does nothing unless FOLL_GET or FOLL_PIN is set. */
b967c64890d293 David Hildenbrand       2024-07-29  858  	ret = try_grab_folio(folio, 1, flags);
0f0892356fa174 Logan Gunthorpe         2022-10-21  859  	if (unlikely(ret)) {
0f0892356fa174 Logan Gunthorpe         2022-10-21  860  		page = ERR_PTR(ret);
8fde12ca79aff9 Linus Torvalds          2019-04-11  861  		goto out;
8fde12ca79aff9 Linus Torvalds          2019-04-11  862  	}
4003f107fa2eab Logan Gunthorpe         2022-10-21  863  
f28d43636d6f94 Claudio Imbrenda        2020-04-01  864  	/*
f28d43636d6f94 Claudio Imbrenda        2020-04-01  865  	 * We need to make the page accessible if and only if we are going
f28d43636d6f94 Claudio Imbrenda        2020-04-01  866  	 * to access its content (the FOLL_PIN case).  Please see
f28d43636d6f94 Claudio Imbrenda        2020-04-01  867  	 * Documentation/core-api/pin_user_pages.rst for details.
f28d43636d6f94 Claudio Imbrenda        2020-04-01  868  	 */
f28d43636d6f94 Claudio Imbrenda        2020-04-01  869  	if (flags & FOLL_PIN) {
b967c64890d293 David Hildenbrand       2024-07-29  870  		ret = arch_make_folio_accessible(folio);
f28d43636d6f94 Claudio Imbrenda        2020-04-01  871  		if (ret) {
f28d43636d6f94 Claudio Imbrenda        2020-04-01  872  			unpin_user_page(page);
f28d43636d6f94 Claudio Imbrenda        2020-04-01  873  			page = ERR_PTR(ret);
f28d43636d6f94 Claudio Imbrenda        2020-04-01  874  			goto out;
f28d43636d6f94 Claudio Imbrenda        2020-04-01  875  		}
f28d43636d6f94 Claudio Imbrenda        2020-04-01  876  	}
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  877  	if (flags & FOLL_TOUCH) {
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  878  		if ((flags & FOLL_WRITE) &&
f0327de7067c00 Matthew Wilcox (Oracle  2024-10-02 @879) 		    !pte_dirty(pte) && !folio_test_dirty(folio))
f0327de7067c00 Matthew Wilcox (Oracle  2024-10-02  880) 			folio_mark_dirty(folio);
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  881  		/*
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  882  		 * pte_mkyoung() would be more correct here, but atomic care
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  883  		 * is needed to avoid losing the dirty bit: it is easier to use
f0327de7067c00 Matthew Wilcox (Oracle  2024-10-02  884) 		 * folio_mark_accessed().
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  885  		 */
f0327de7067c00 Matthew Wilcox (Oracle  2024-10-02  886) 		folio_mark_accessed(folio);
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  887  	}
1027e4436b6a5c Kiryl Shutsemau         2015-09-04  888  out:
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  889  	pte_unmap_unlock(ptep, ptl);
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  890  	return page;
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  891  no_page:
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  892  	pte_unmap_unlock(ptep, ptl);
4bbd4c776a63a0 Kiryl Shutsemau         2014-06-04  893  	if (!pte_none(pte))
69e68b4f03135d Kiryl Shutsemau         2014-06-04  894  		return NULL;
878b0c4516210b Peter Xu                2024-03-27  895  	return no_page_table(vma, flags, address);
69e68b4f03135d Kiryl Shutsemau         2014-06-04  896  }
69e68b4f03135d Kiryl Shutsemau         2014-06-04  897  

:::::: The code at line 879 was first introduced by commit
:::::: f0327de7067c008088d96592198ec6df045c5a1b gup: convert FOLL_TOUCH case in follow_page_pte() to folio

:::::: TO: Matthew Wilcox (Oracle) <willy@infradead.org>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

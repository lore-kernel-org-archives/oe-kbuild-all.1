Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876198;
	b=NPYVodFbXjssassCPoSx+K2AAs+TW2OweA3I2hAYh/c2snhSf7qFzgD7WJqZ90bQSR9s
	 nRdxrFyC44HlcZ4sDQc2hJHOdnQlZfNGMcW8WL0PoYbS5oFbC8R6lAj4sL/iVaXXXgPD/
	 n/zWkWikt7KqATbPYwybRtrtOATOGtaapgT66+LN/00v6JzxmwOPclN5Yz8VSSGlqBPOH
	 Fbv+LYOtUsQVk8Fj45A+jyeFo/LLG+yiMocjVCIY7I6QjQ4EcSv0cck8RRwM4eXmYeUtL
	 xZlIYtLhqW7WTCnqO9kJpfkmC1qjzsT9xYgrKbUBoG4x2OvTGOMpLKW0K5jHaDW0sgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876198;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Rfa4BFFkANzmd74LLfuE1JyHmxOC6XuNBMmNn5w+Vzg=;
	b=B4eYTINZkdijZOxHsUliyYv/M8o2gV6hbsZokrJhQ58SDBUSgZDPGtOhHXm7FBgLKszG
	 HXOOtxnutwZIqnyqNi00NfJ2r1Dc7Thh0o6e3cWLKWAL5BIaaPghnJCUg+YeRAGVSZQRB
	 uev4YyBrR6+iyS9d9I2NwUGitTxOdA2Tnnj7R5ksO83eFiy6U4AxYZOq3iFuiRkoX0Ugw
	 4P+1sXdZOhadu0yFRycPTB41yn/rKM29oAYX8EASm7hQz4jyzK/hZwTUi5+sEpxAgcddv
	 tISDzaOXbvWbLP+Z/kA07ww/zgf6Fomfl8QJTHO9x4sO5uy+P/Vw/3BAWb3G/5MxyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b86vJJ4P;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F5606A33D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 18:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90F5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b86vJJ4P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797876198; x=1829412198;
  h=date:from:to:cc:subject:message-id;
  bh=Rfa4BFFkANzmd74LLfuE1JyHmxOC6XuNBMmNn5w+Vzg=;
  b=b86vJJ4PBj+7Z6/aoZIVijf8db2nYyG7agTLjn5jnLnIPsQQ/3BHo16D
   nXzLR+fGgV07nHrx/j2M2SvyL5stsLTBXO6GAeykliuxEATqibNYH5FT3
   FbDTD3mNmSdVoYCrarXaUf2GsOoPhsHir0vnKV8R0Ecl3gB/izZ7QFvQf
   /joIkSt8T43nvB5pLz7MAY4eQDjSpsYhI+Q1ZV81Om+E709Ts5YQk7weH
   gX5lbAEGn7bqiyXU5Ofje2e7O3YLbwKv9TTdujmWz00WwEh4CnKJYtpEP
   u0LfTMImCxncTjnNNldXXnSjKv6lAf99VUeW1CH7as9WOzKkK5CPhDCz7
   A==;
X-CSE-ConnectionGUID: 79itxG/qRx+m8WdzoijbmA==
X-CSE-MsgGUID: CkQnwJ7fQnaJZ93+v1lolQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6832640"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6832640"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 10:03:17 -0800
X-CSE-ConnectionGUID: SSFdWzvhS/i9I6E2yBzcrQ==
X-CSE-MsgGUID: 1ECuIEFZRdukjUuqxbRKUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19104934"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 21 Dec 2026 10:03:16 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfhj7-000000000T1-2cPA;
	Mon, 21 Dec 2026 18:03:13 +0000
Date: Mon, 21 Dec 2026 19:02:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.15 1/1] mm/vmscan.c:3401:21:
 sparse: sparse: cast truncates bits from constant value (100000000000000
 becomes 0)
Message-ID: <20261221190116.1m32ytKh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   36acb32bc10dc2cc5630e28a91706e566a6a68c3
commit: afd94c9ef99092b459213b50c61a0c65e2882cde [1/1] FROMLIST: mm: multi-gen LRU: exploit locality in rmap
config: arm-randconfig-r2311-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221190116.1m32ytKh-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221190116.1m32ytKh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221190116.1m32ytKh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: incorrect type in argument 3 (different base types) @@     expected unsigned long flags @@     got restricted gfp_t [usertype] gfp_flags @@
   include/trace/events/vmscan.h:101:1: sparse:     expected unsigned long flags
   include/trace/events/vmscan.h:101:1: sparse:     got restricted gfp_t [usertype] gfp_flags
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: incorrect type in argument 3 (different base types) @@     expected unsigned long flags @@     got restricted gfp_t [usertype] gfp_flags @@
   include/trace/events/vmscan.h:185:1: sparse:     expected unsigned long flags
   include/trace/events/vmscan.h:185:1: sparse:     got restricted gfp_t [usertype] gfp_flags
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast from restricted gfp_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: incorrect type in argument 3 (different base types) @@     expected unsigned long flags @@     got restricted gfp_t [usertype] gfp_flags @@
   include/trace/events/vmscan.h:426:1: sparse:     expected unsigned long flags
   include/trace/events/vmscan.h:426:1: sparse:     got restricted gfp_t [usertype] gfp_flags
   mm/vmscan.c: note: in included file (through include/trace/trace_events.h, include/trace/define_trace.h, include/trace/events/vmscan.h):
   include/trace/events/vmscan.h:75:1: sparse: sparse: cast to restricted gfp_t
   include/trace/events/vmscan.h:101:1: sparse: sparse: cast to restricted gfp_t
   include/trace/events/vmscan.h:185:1: sparse: sparse: cast to restricted gfp_t
   include/trace/events/vmscan.h:267:1: sparse: sparse: cast to restricted isolate_mode_t
   include/trace/events/vmscan.h:426:1: sparse: sparse: cast to restricted gfp_t
   mm/vmscan.c:2113:39: sparse: sparse: context imbalance in 'isolate_lru_page' - unexpected unlock
   mm/vmscan.c:2176:40: sparse: sparse: context imbalance in 'move_pages_to_lru' - unexpected unlock
>> mm/vmscan.c:3401:21: sparse: sparse: cast truncates bits from constant value (100000000000000 becomes 0)
   mm/vmscan.c:3421:21: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
   mm/vmscan.c: note: in included file (through include/linux/swap.h):
   include/linux/memcontrol.h:1566:39: sparse: sparse: context imbalance in 'check_move_unevictable_pages' - unexpected unlock

vim +3401 mm/vmscan.c

  3348	
  3349	/*
  3350	 * This function exploits spatial locality when shrink_page_list() walks the
  3351	 * rmap. It scans the adjacent PTEs of a young PTE and promotes hot pages.
  3352	 */
  3353	void lru_gen_look_around(struct page_vma_mapped_walk *pvmw)
  3354	{
  3355		int i;
  3356		pte_t *pte;
  3357		unsigned long start;
  3358		unsigned long end;
  3359		unsigned long addr;
  3360		struct page *page;
  3361		unsigned long bitmap[BITS_TO_LONGS(MIN_LRU_BATCH)] = {};
  3362		struct mem_cgroup *memcg = page_memcg(pvmw->page);
  3363		struct pglist_data *pgdat = page_pgdat(pvmw->page);
  3364		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
  3365		DEFINE_MAX_SEQ(lruvec);
  3366		int old_gen, new_gen = lru_gen_from_seq(max_seq);
  3367	
  3368		lockdep_assert_held(pvmw->ptl);
  3369		VM_BUG_ON_PAGE(PageLRU(pvmw->page), pvmw->page);
  3370	
  3371		if (spin_is_contended(pvmw->ptl))
  3372			return;
  3373	
  3374		start = max(pvmw->address & PMD_MASK, pvmw->vma->vm_start);
  3375		end = pmd_addr_end(pvmw->address, pvmw->vma->vm_end);
  3376	
  3377		if (end - start > MIN_LRU_BATCH * PAGE_SIZE) {
  3378			if (pvmw->address - start < MIN_LRU_BATCH * PAGE_SIZE / 2)
  3379				end = start + MIN_LRU_BATCH * PAGE_SIZE;
  3380			else if (end - pvmw->address < MIN_LRU_BATCH * PAGE_SIZE / 2)
  3381				start = end - MIN_LRU_BATCH * PAGE_SIZE;
  3382			else {
  3383				start = pvmw->address - MIN_LRU_BATCH * PAGE_SIZE / 2;
  3384				end = pvmw->address + MIN_LRU_BATCH * PAGE_SIZE / 2;
  3385			}
  3386		}
  3387	
  3388		pte = pvmw->pte - (pvmw->address - start) / PAGE_SIZE;
  3389	
  3390		rcu_read_lock();
  3391		arch_enter_lazy_mmu_mode();
  3392	
  3393		for (i = 0, addr = start; addr != end; i++, addr += PAGE_SIZE) {
  3394			unsigned long pfn = pte_pfn(pte[i]);
  3395	
  3396			VM_BUG_ON(addr < pvmw->vma->vm_start || addr >= pvmw->vma->vm_end);
  3397	
  3398			if (!pte_present(pte[i]) || is_zero_pfn(pfn))
  3399				continue;
  3400	
> 3401			if (WARN_ON_ONCE(pte_devmap(pte[i]) || pte_special(pte[i])))
  3402				continue;
  3403	
  3404			if (!pte_young(pte[i]))
  3405				continue;
  3406	
  3407			VM_BUG_ON(!pfn_valid(pfn));
  3408			if (pfn < pgdat->node_start_pfn || pfn >= pgdat_end_pfn(pgdat))
  3409				continue;
  3410	
  3411			page = compound_head(pfn_to_page(pfn));
  3412			if (page_to_nid(page) != pgdat->node_id)
  3413				continue;
  3414	
  3415			if (page_memcg_rcu(page) != memcg)
  3416				continue;
  3417	
  3418			if (!ptep_test_and_clear_young(pvmw->vma, addr, pte + i))
  3419				continue;
  3420	
  3421			if (pte_dirty(pte[i]) && !PageDirty(page) &&
  3422			    !(PageAnon(page) && PageSwapBacked(page) && !PageSwapCache(page)))
  3423				set_page_dirty(page);
  3424	
  3425			old_gen = page_lru_gen(page);
  3426			if (old_gen < 0)
  3427				SetPageReferenced(page);
  3428			else if (old_gen != new_gen)
  3429				__set_bit(i, bitmap);
  3430		}
  3431	
  3432		arch_leave_lazy_mmu_mode();
  3433		rcu_read_unlock();
  3434	
  3435		if (bitmap_weight(bitmap, MIN_LRU_BATCH) < PAGEVEC_SIZE) {
  3436			for_each_set_bit(i, bitmap, MIN_LRU_BATCH)
  3437				activate_page(pte_page(pte[i]));
  3438			return;
  3439		}
  3440	
  3441		/* page_update_gen() requires stable page_memcg() */
  3442		if (!mem_cgroup_trylock_pages(memcg))
  3443			return;
  3444	
  3445		spin_lock_irq(&lruvec->lru_lock);
  3446		new_gen = lru_gen_from_seq(lruvec->lrugen.max_seq);
  3447	
  3448		for_each_set_bit(i, bitmap, MIN_LRU_BATCH) {
  3449			page = compound_head(pte_page(pte[i]));
  3450			if (page_memcg_rcu(page) != memcg)
  3451				continue;
  3452	
  3453			old_gen = page_update_gen(page, new_gen);
  3454			if (old_gen < 0 || old_gen == new_gen)
  3455				continue;
  3456	
  3457			lru_gen_update_size(lruvec, page, old_gen, new_gen);
  3458		}
  3459	
  3460		spin_unlock_irq(&lruvec->lru_lock);
  3461	
  3462		mem_cgroup_unlock_pages();
  3463	}
  3464	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

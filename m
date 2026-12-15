Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322011;
	b=iu1yCY8h4VbyhgQn2B1+A1RqK5saHwUCmaII/TZUA2/6OKMHdJ1fgTS78HNNMOvYLdMY
	 WX8Fd8xliIpgBm81OPfOEBHVfaBKDSwFbt2rBIX8klJ7mBK/U3gmKmK6OxckK6KEL405k
	 xYFo8oRpz/dygkr9tRPIldBsAPGY047dVMm4fPfNNTuBW8Y//iWVtQQ9nuDq3KkowGB4x
	 Zl8sEy2pGv5VLQvY1HfqyUn1cHSGI0Lse4oJ8n8ROsb8hzicMh3RxVJaI1qYPaTUOyYJb
	 UkG4eYqivSlhsMUGSbVjf9h7+WLpXjVzM1ZihHLCmCJOpxbteRBtKU8QOjHwjsGCN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2B3VPFTBYqklCwaRuWatzydOdId0NWaoGBex2ssjIds=;
	b=N76lJGEHgcS1AELKP45AOJgioZbwoU9RHPyDsF/jYb7xClPPGFEDmEGtRONTMvEjUgW7
	 cDNtZAsmSQYfp3yz9lPVw7hd4hdDXST400Gdhd4Z1IoicV3A/F7m5EWMosIbizyEDW4ha
	 KLvV41RfAgLBVWIPTlhOkrhmeps/0njgYYXS/Y6wz9MAcBUDzzyXA3dv1tt5RrRk+pPZw
	 9tAG0kyj2xUorf89M2viv29DI2yIomkdPELHnRnJYM90NMEMR7lNJ9a4PPGOJeJ2GbGfI
	 433/WUPe6tvEg6t48310mN4bCuzhbQUmOAWl969Zqvuik5OMeWr+Mpd6FIqDNzM9skw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhXsSISg;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF5D606A322
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 08:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhXsSISg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797322012; x=1828858012;
  h=date:from:to:cc:subject:message-id;
  bh=2B3VPFTBYqklCwaRuWatzydOdId0NWaoGBex2ssjIds=;
  b=FhXsSISgBaHuddqjr/d583LfxRdryz9VqDaYv+6LmSmBO8GuBjSOFv77
   mG/7m7sKT++asjrfB3Y6SZuEg1JzCo+Zl6sl8EHqdpcoDlO5GEeuH62QL
   oIK9QAlPuHCa/pLauOW3TQeNbBpzS/jXwax6yQhCX6V9eiSLEsrgMf31z
   PV9n39+qe4jq3PQlT9rJqpC1jGeFipl4Xv091SYlneI4YEYpKwSOJGDg2
   +qb9QEByRYZyJUNO26JG3pMqznqI/nFNVAdP3kdZBJu9q4uATuvEl5PG2
   oc5Mf3DsdWxsm3Yk7dKrpKfL5wKZy4fV6akkt8AcxdZ1NNW+LiSN33loE
   Q==;
X-CSE-ConnectionGUID: 3G19cjtfRMKpC0ZbmcJCVA==
X-CSE-MsgGUID: L6kJJXixQcWbmZ0JAIGIaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6286422"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6286422"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:06:40 -0800
X-CSE-ConnectionGUID: bLUmdnNSR8qFUWk/oRasAw==
X-CSE-MsgGUID: OjoshSvkTAWI/2oJyw/Eog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16709862"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 15 Dec 2026 00:06:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdNYR-000000003Aj-3mN2;
	Tue, 15 Dec 2026 08:06:35 +0000
Date: Tue, 15 Dec 2026 09:06:03 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.10 0/1]
 include/linux/kasan.h:476:69: warning: unused parameter 'gfp_mask'
Message-ID: <20261215085844.dxVZ2q8N-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Kefeng,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android13-5.10
head:   cacee6b64f6270c033fb8bae76dea3e27de655f8
commit: f26b7aaceae3d334db6c21f53bea1ac7071e263c [0/1] UPSTREAM: mm: defer kmemleak object creation of module_alloc()
config: i386-randconfig-2005-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215085844.dxVZ2q8N-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215085844.dxVZ2q8N-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215085844.dxVZ2q8N-lkp@intel.com/

All warnings (new ones prefixed by >>):

         |                                                            ^
   include/linux/kasan.h:335:55: warning: unused parameter 's' [-Wunused-parameter]
     335 | static inline bool kasan_slab_free(struct kmem_cache *s, void *object, bool init)
         |                                                       ^
   include/linux/kasan.h:335:64: warning: unused parameter 'object' [-Wunused-parameter]
     335 | static inline bool kasan_slab_free(struct kmem_cache *s, void *object, bool init)
         |                                                                ^
   include/linux/kasan.h:335:77: warning: unused parameter 'init' [-Wunused-parameter]
     335 | static inline bool kasan_slab_free(struct kmem_cache *s, void *object, bool init)
         |                                                                             ^
   include/linux/kasan.h:339:44: warning: unused parameter 'ptr' [-Wunused-parameter]
     339 | static inline void kasan_kfree_large(void *ptr) {}
         |                                            ^
   include/linux/kasan.h:340:50: warning: unused parameter 'ptr' [-Wunused-parameter]
     340 | static inline void kasan_slab_free_mempool(void *ptr) {}
         |                                                  ^
   include/linux/kasan.h:341:57: warning: unused parameter 's' [-Wunused-parameter]
     341 | static inline void *kasan_slab_alloc(struct kmem_cache *s, void *object,
         |                                                         ^
   include/linux/kasan.h:342:14: warning: unused parameter 'flags' [-Wunused-parameter]
     342 |                                    gfp_t flags, bool init)
         |                                          ^
   include/linux/kasan.h:342:26: warning: unused parameter 'init' [-Wunused-parameter]
     342 |                                    gfp_t flags, bool init)
         |                                                      ^
   include/linux/kasan.h:346:54: warning: unused parameter 's' [-Wunused-parameter]
     346 | static inline void *kasan_kmalloc(struct kmem_cache *s, const void *object,
         |                                                      ^
   include/linux/kasan.h:347:12: warning: unused parameter 'size' [-Wunused-parameter]
     347 |                                 size_t size, gfp_t flags)
         |                                        ^
   include/linux/kasan.h:347:24: warning: unused parameter 'flags' [-Wunused-parameter]
     347 |                                 size_t size, gfp_t flags)
         |                                                    ^
   include/linux/kasan.h:351:65: warning: unused parameter 'size' [-Wunused-parameter]
     351 | static inline void *kasan_kmalloc_large(const void *ptr, size_t size, gfp_t flags)
         |                                                                 ^
   include/linux/kasan.h:351:77: warning: unused parameter 'flags' [-Wunused-parameter]
     351 | static inline void *kasan_kmalloc_large(const void *ptr, size_t size, gfp_t flags)
         |                                                                             ^
   include/linux/kasan.h:355:63: warning: unused parameter 'new_size' [-Wunused-parameter]
     355 | static inline void *kasan_krealloc(const void *object, size_t new_size,
         |                                                               ^
   include/linux/kasan.h:356:12: warning: unused parameter 'flags' [-Wunused-parameter]
     356 |                                  gfp_t flags)
         |                                        ^
   include/linux/kasan.h:360:49: warning: unused parameter 'address' [-Wunused-parameter]
     360 | static inline bool kasan_check_byte(const void *address)
         |                                                 ^
   include/linux/kasan.h:370:66: warning: unused parameter 'task' [-Wunused-parameter]
     370 | static inline void kasan_unpoison_task_stack(struct task_struct *task) {}
         |                                                                  ^
   include/linux/kasan.h:382:58: warning: unused parameter 'cache' [-Wunused-parameter]
     382 | static inline void kasan_cache_shrink(struct kmem_cache *cache) {}
         |                                                          ^
   include/linux/kasan.h:383:60: warning: unused parameter 'cache' [-Wunused-parameter]
     383 | static inline void kasan_cache_shutdown(struct kmem_cache *cache) {}
         |                                                            ^
   include/linux/kasan.h:384:49: warning: unused parameter 'ptr' [-Wunused-parameter]
     384 | static inline void kasan_record_aux_stack(void *ptr) {}
         |                                                 ^
   include/linux/kasan.h:385:57: warning: unused parameter 'ptr' [-Wunused-parameter]
     385 | static inline void kasan_record_aux_stack_noalloc(void *ptr) {}
         |                                                         ^
   include/linux/kasan.h:446:56: warning: unused parameter 'start' [-Wunused-parameter]
     446 | static inline int kasan_populate_vmalloc(unsigned long start,
         |                                                        ^
   include/linux/kasan.h:447:20: warning: unused parameter 'size' [-Wunused-parameter]
     447 |                                         unsigned long size)
         |                                                       ^
   include/linux/kasan.h:452:53: warning: unused parameter 'start' [-Wunused-parameter]
     452 | static inline void kasan_poison_vmalloc(const void *start, unsigned long size)
         |                                                     ^
   include/linux/kasan.h:452:74: warning: unused parameter 'size' [-Wunused-parameter]
     452 | static inline void kasan_poison_vmalloc(const void *start, unsigned long size)
         |                                                                          ^
   include/linux/kasan.h:454:55: warning: unused parameter 'start' [-Wunused-parameter]
     454 | static inline void kasan_unpoison_vmalloc(const void *start, unsigned long size)
         |                                                       ^
   include/linux/kasan.h:454:76: warning: unused parameter 'size' [-Wunused-parameter]
     454 | static inline void kasan_unpoison_vmalloc(const void *start, unsigned long size)
         |                                                                            ^
   include/linux/kasan.h:456:56: warning: unused parameter 'start' [-Wunused-parameter]
     456 | static inline void kasan_release_vmalloc(unsigned long start,
         |                                                        ^
   include/linux/kasan.h:457:21: warning: unused parameter 'end' [-Wunused-parameter]
     457 |                                          unsigned long end,
         |                                                        ^
   include/linux/kasan.h:458:21: warning: unused parameter 'free_region_start' [-Wunused-parameter]
     458 |                                          unsigned long free_region_start,
         |                                                        ^
   include/linux/kasan.h:459:21: warning: unused parameter 'free_region_end' [-Wunused-parameter]
     459 |                                          unsigned long free_region_end) {}
         |                                                        ^
   include/linux/kasan.h:476:44: warning: unused parameter 'addr' [-Wunused-parameter]
     476 | static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
         |                                            ^
   include/linux/kasan.h:476:57: warning: unused parameter 'size' [-Wunused-parameter]
     476 | static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
         |                                                         ^
>> include/linux/kasan.h:476:69: warning: unused parameter 'gfp_mask' [-Wunused-parameter]
     476 | static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
         |                                                                     ^
   include/linux/kasan.h:477:62: warning: unused parameter 'vm' [-Wunused-parameter]
     477 | static inline void kasan_free_shadow(const struct vm_struct *vm) {}
         |                                                              ^
   include/linux/kasan.h:484:59: warning: unused parameter 'addr' [-Wunused-parameter]
     484 | static inline void kasan_non_canonical_hook(unsigned long addr) { }
         |                                                           ^
   In file included from drivers/gpu/drm/i915/gt/intel_breadcrumbs.c:29:
   In file included from drivers/gpu/drm/i915/i915_drv.h:38:
   In file included from include/linux/io-mapping.h:10:
   include/linux/slab.h:416:75: warning: unused parameter 'node' [-Wunused-parameter]
     416 | static __always_inline void *__kmalloc_node(size_t size, gfp_t flags, int node)
         |                                                                           ^
   include/linux/slab.h:421:91: warning: unused parameter 'node' [-Wunused-parameter]
     421 | static __always_inline void *kmem_cache_alloc_node(struct kmem_cache *s, gfp_t flags, int node)
         |                                                                                           ^
   include/linux/slab.h:438:14: warning: unused parameter 'node' [-Wunused-parameter]
     438 |                               int node, size_t size)
         |                                   ^
   In file included from drivers/gpu/drm/i915/gt/intel_breadcrumbs.c:29:
   In file included from drivers/gpu/drm/i915/i915_drv.h:38:
   In file included from include/linux/io-mapping.h:13:
   In file included from include/linux/pgtable.h:6:
   In file included from arch/x86/include/asm/pgtable.h:26:
   In file included from arch/x86/include/asm/fpu/xstate.h:5:
   include/linux/uaccess.h:48:51: warning: unused parameter 'oldfs' [-Wunused-parameter]
      48 | static inline void force_uaccess_end(mm_segment_t oldfs)
         |                                                   ^
   In file included from drivers/gpu/drm/i915/gt/intel_breadcrumbs.c:29:
   In file included from drivers/gpu/drm/i915/i915_drv.h:38:
   In file included from include/linux/io-mapping.h:13:
   In file included from include/linux/pgtable.h:6:
   In file included from arch/x86/include/asm/pgtable.h:28:
   include/asm-generic/pgtable_uffd.h:5:46: warning: unused parameter 'pte' [-Wunused-parameter]
       5 | static __always_inline int pte_uffd_wp(pte_t pte)
         |                                              ^
   include/asm-generic/pgtable_uffd.h:10:46: warning: unused parameter 'pmd' [-Wunused-parameter]
      10 | static __always_inline int pmd_uffd_wp(pmd_t pmd)
         |                                              ^
   include/asm-generic/pgtable_uffd.h:40:50: warning: unused parameter 'pte' [-Wunused-parameter]
      40 | static __always_inline int pte_swp_uffd_wp(pte_t pte)
         |                                                  ^
   include/asm-generic/pgtable_uffd.h:55:41: warning: unused parameter 'pmd' [-Wunused-parameter]
      55 | static inline int pmd_swp_uffd_wp(pmd_t pmd)
         |                                         ^
   In file included from drivers/gpu/drm/i915/gt/intel_breadcrumbs.c:29:
   In file included from drivers/gpu/drm/i915/i915_drv.h:38:
   In file included from include/linux/io-mapping.h:13:
   In file included from include/linux/pgtable.h:6:
   arch/x86/include/asm/pgtable.h:244:35: warning: unused parameter 'p4d' [-Wunused-parameter]
     244 | static inline int p4d_large(p4d_t p4d)
         |                                   ^
   arch/x86/include/asm/pgtable.h:733:47: warning: unused parameter 'pgdp' [-Wunused-parameter]
     733 | static inline pgd_t pti_set_user_pgtbl(pgd_t *pgdp, pgd_t pgd)
         |                                               ^
   In file included from drivers/gpu/drm/i915/gt/intel_breadcrumbs.c:29:
   In file included from drivers/gpu/drm/i915/i915_drv.h:38:
   In file included from include/linux/io-mapping.h:13:
   In file included from include/linux/pgtable.h:6:
   In file included from arch/x86/include/asm/pgtable.h:743:
   In file included from arch/x86/include/asm/pgtable_32.h:38:
   arch/x86/include/asm/pgtable-2level.h:25:42: warning: unused parameter 'pudp' [-Wunused-parameter]
      25 | static inline void native_set_pud(pud_t *pudp, pud_t pud)
         |                                          ^
   arch/x86/include/asm/pgtable-2level.h:25:54: warning: unused parameter 'pud' [-Wunused-parameter]
      25 | static inline void native_set_pud(pud_t *pudp, pud_t pud)
         |                                                      ^
   arch/x86/include/asm/pgtable-2level.h:39:44: warning: unused parameter 'pudp' [-Wunused-parameter]
      39 | static inline void native_pud_clear(pud_t *pudp)
         |                                            ^
   arch/x86/include/asm/pgtable-2level.h:43:55: warning: unused parameter 'mm' [-Wunused-parameter]
      43 | static inline void native_pte_clear(struct mm_struct *mm,
         |                                                       ^
   arch/x86/include/asm/pgtable-2level.h:44:23: warning: unused parameter 'addr' [-Wunused-parameter]
      44 |                                     unsigned long addr, pte_t *xp)
         |                                                   ^
   arch/x86/include/asm/pgtable-2level.h:100:37: warning: unused parameter 'val' [-Wunused-parameter]
     100 | static inline u64 protnone_mask(u64 val)
         |                                     ^
   arch/x86/include/asm/pgtable-2level.h:105:43: warning: unused parameter 'oldval' [-Wunused-parameter]
     105 | static inline u64 flip_protnone_guard(u64 oldval, u64 val, u64 mask)
         |                                           ^
   arch/x86/include/asm/pgtable-2level.h:105:64: warning: unused parameter 'mask' [-Wunused-parameter]
     105 | static inline u64 flip_protnone_guard(u64 oldval, u64 val, u64 mask)
         |                                                                ^
   arch/x86/include/asm/pgtable-2level.h:110:43: warning: unused parameter 'val' [-Wunused-parameter]
     110 | static inline bool __pte_needs_invert(u64 val)
         |                                           ^
   In file included from drivers/gpu/drm/i915/gt/intel_breadcrumbs.c:29:
   In file included from drivers/gpu/drm/i915/i915_drv.h:38:
   In file included from include/linux/io-mapping.h:13:
   In file included from include/linux/pgtable.h:6:
   arch/x86/include/asm/pgtable.h:892:35: warning: unused parameter 'pud' [-Wunused-parameter]
     892 | static inline int pud_large(pud_t pud)
         |                                   ^
   arch/x86/include/asm/pgtable.h:1035:49: warning: unused parameter 'mm' [-Wunused-parameter]
    1035 | static inline void set_pte_at(struct mm_struct *mm, unsigned long addr,
         |                                                 ^
   arch/x86/include/asm/pgtable.h:1035:67: warning: unused parameter 'addr' [-Wunused-parameter]
--
         |                                                            ^
   include/linux/kasan.h:335:55: warning: unused parameter 's' [-Wunused-parameter]
     335 | static inline bool kasan_slab_free(struct kmem_cache *s, void *object, bool init)
         |                                                       ^
   include/linux/kasan.h:335:64: warning: unused parameter 'object' [-Wunused-parameter]
     335 | static inline bool kasan_slab_free(struct kmem_cache *s, void *object, bool init)
         |                                                                ^
   include/linux/kasan.h:335:77: warning: unused parameter 'init' [-Wunused-parameter]
     335 | static inline bool kasan_slab_free(struct kmem_cache *s, void *object, bool init)
         |                                                                             ^
   include/linux/kasan.h:339:44: warning: unused parameter 'ptr' [-Wunused-parameter]
     339 | static inline void kasan_kfree_large(void *ptr) {}
         |                                            ^
   include/linux/kasan.h:340:50: warning: unused parameter 'ptr' [-Wunused-parameter]
     340 | static inline void kasan_slab_free_mempool(void *ptr) {}
         |                                                  ^
   include/linux/kasan.h:341:57: warning: unused parameter 's' [-Wunused-parameter]
     341 | static inline void *kasan_slab_alloc(struct kmem_cache *s, void *object,
         |                                                         ^
   include/linux/kasan.h:342:14: warning: unused parameter 'flags' [-Wunused-parameter]
     342 |                                    gfp_t flags, bool init)
         |                                          ^
   include/linux/kasan.h:342:26: warning: unused parameter 'init' [-Wunused-parameter]
     342 |                                    gfp_t flags, bool init)
         |                                                      ^
   include/linux/kasan.h:346:54: warning: unused parameter 's' [-Wunused-parameter]
     346 | static inline void *kasan_kmalloc(struct kmem_cache *s, const void *object,
         |                                                      ^
   include/linux/kasan.h:347:12: warning: unused parameter 'size' [-Wunused-parameter]
     347 |                                 size_t size, gfp_t flags)
         |                                        ^
   include/linux/kasan.h:347:24: warning: unused parameter 'flags' [-Wunused-parameter]
     347 |                                 size_t size, gfp_t flags)
         |                                                    ^
   include/linux/kasan.h:351:65: warning: unused parameter 'size' [-Wunused-parameter]
     351 | static inline void *kasan_kmalloc_large(const void *ptr, size_t size, gfp_t flags)
         |                                                                 ^
   include/linux/kasan.h:351:77: warning: unused parameter 'flags' [-Wunused-parameter]
     351 | static inline void *kasan_kmalloc_large(const void *ptr, size_t size, gfp_t flags)
         |                                                                             ^
   include/linux/kasan.h:355:63: warning: unused parameter 'new_size' [-Wunused-parameter]
     355 | static inline void *kasan_krealloc(const void *object, size_t new_size,
         |                                                               ^
   include/linux/kasan.h:356:12: warning: unused parameter 'flags' [-Wunused-parameter]
     356 |                                  gfp_t flags)
         |                                        ^
   include/linux/kasan.h:360:49: warning: unused parameter 'address' [-Wunused-parameter]
     360 | static inline bool kasan_check_byte(const void *address)
         |                                                 ^
   include/linux/kasan.h:370:66: warning: unused parameter 'task' [-Wunused-parameter]
     370 | static inline void kasan_unpoison_task_stack(struct task_struct *task) {}
         |                                                                  ^
   include/linux/kasan.h:382:58: warning: unused parameter 'cache' [-Wunused-parameter]
     382 | static inline void kasan_cache_shrink(struct kmem_cache *cache) {}
         |                                                          ^
   include/linux/kasan.h:383:60: warning: unused parameter 'cache' [-Wunused-parameter]
     383 | static inline void kasan_cache_shutdown(struct kmem_cache *cache) {}
         |                                                            ^
   include/linux/kasan.h:384:49: warning: unused parameter 'ptr' [-Wunused-parameter]
     384 | static inline void kasan_record_aux_stack(void *ptr) {}
         |                                                 ^
   include/linux/kasan.h:385:57: warning: unused parameter 'ptr' [-Wunused-parameter]
     385 | static inline void kasan_record_aux_stack_noalloc(void *ptr) {}
         |                                                         ^
   include/linux/kasan.h:446:56: warning: unused parameter 'start' [-Wunused-parameter]
     446 | static inline int kasan_populate_vmalloc(unsigned long start,
         |                                                        ^
   include/linux/kasan.h:447:20: warning: unused parameter 'size' [-Wunused-parameter]
     447 |                                         unsigned long size)
         |                                                       ^
   include/linux/kasan.h:452:53: warning: unused parameter 'start' [-Wunused-parameter]
     452 | static inline void kasan_poison_vmalloc(const void *start, unsigned long size)
         |                                                     ^
   include/linux/kasan.h:452:74: warning: unused parameter 'size' [-Wunused-parameter]
     452 | static inline void kasan_poison_vmalloc(const void *start, unsigned long size)
         |                                                                          ^
   include/linux/kasan.h:454:55: warning: unused parameter 'start' [-Wunused-parameter]
     454 | static inline void kasan_unpoison_vmalloc(const void *start, unsigned long size)
         |                                                       ^
   include/linux/kasan.h:454:76: warning: unused parameter 'size' [-Wunused-parameter]
     454 | static inline void kasan_unpoison_vmalloc(const void *start, unsigned long size)
         |                                                                            ^
   include/linux/kasan.h:456:56: warning: unused parameter 'start' [-Wunused-parameter]
     456 | static inline void kasan_release_vmalloc(unsigned long start,
         |                                                        ^
   include/linux/kasan.h:457:21: warning: unused parameter 'end' [-Wunused-parameter]
     457 |                                          unsigned long end,
         |                                                        ^
   include/linux/kasan.h:458:21: warning: unused parameter 'free_region_start' [-Wunused-parameter]
     458 |                                          unsigned long free_region_start,
         |                                                        ^
   include/linux/kasan.h:459:21: warning: unused parameter 'free_region_end' [-Wunused-parameter]
     459 |                                          unsigned long free_region_end) {}
         |                                                        ^
   include/linux/kasan.h:476:44: warning: unused parameter 'addr' [-Wunused-parameter]
     476 | static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
         |                                            ^
   include/linux/kasan.h:476:57: warning: unused parameter 'size' [-Wunused-parameter]
     476 | static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
         |                                                         ^
>> include/linux/kasan.h:476:69: warning: unused parameter 'gfp_mask' [-Wunused-parameter]
     476 | static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
         |                                                                     ^
   include/linux/kasan.h:477:62: warning: unused parameter 'vm' [-Wunused-parameter]
     477 | static inline void kasan_free_shadow(const struct vm_struct *vm) {}
         |                                                              ^
   include/linux/kasan.h:484:59: warning: unused parameter 'addr' [-Wunused-parameter]
     484 | static inline void kasan_non_canonical_hook(unsigned long addr) { }
         |                                                           ^
   In file included from drivers/gpu/drm/i915/display/intel_vga.c:6:
   In file included from include/linux/pci.h:40:
   In file included from include/linux/resource_ext.h:11:
   include/linux/slab.h:416:75: warning: unused parameter 'node' [-Wunused-parameter]
     416 | static __always_inline void *__kmalloc_node(size_t size, gfp_t flags, int node)
         |                                                                           ^
   include/linux/slab.h:421:91: warning: unused parameter 'node' [-Wunused-parameter]
     421 | static __always_inline void *kmem_cache_alloc_node(struct kmem_cache *s, gfp_t flags, int node)
         |                                                                                           ^
   include/linux/slab.h:438:14: warning: unused parameter 'node' [-Wunused-parameter]
     438 |                               int node, size_t size)
         |                                   ^
   In file included from drivers/gpu/drm/i915/display/intel_vga.c:6:
   In file included from include/linux/pci.h:1467:
   In file included from include/linux/dmapool.h:14:
   In file included from include/linux/scatterlist.h:8:
   In file included from include/linux/mm.h:28:
   include/linux/page_ref.h:41:48: warning: unused parameter 'page' [-Wunused-parameter]
      41 | static inline void __page_ref_set(struct page *page, int v)
         |                                                ^
   include/linux/page_ref.h:41:58: warning: unused parameter 'v' [-Wunused-parameter]
      41 | static inline void __page_ref_set(struct page *page, int v)
         |                                                          ^
   include/linux/page_ref.h:44:48: warning: unused parameter 'page' [-Wunused-parameter]
      44 | static inline void __page_ref_mod(struct page *page, int v)
         |                                                ^
   include/linux/page_ref.h:44:58: warning: unused parameter 'v' [-Wunused-parameter]
      44 | static inline void __page_ref_mod(struct page *page, int v)
         |                                                          ^
   include/linux/page_ref.h:47:57: warning: unused parameter 'page' [-Wunused-parameter]
      47 | static inline void __page_ref_mod_and_test(struct page *page, int v, int ret)
         |                                                         ^
   include/linux/page_ref.h:47:67: warning: unused parameter 'v' [-Wunused-parameter]
      47 | static inline void __page_ref_mod_and_test(struct page *page, int v, int ret)
         |                                                                   ^
   include/linux/page_ref.h:47:74: warning: unused parameter 'ret' [-Wunused-parameter]
      47 | static inline void __page_ref_mod_and_test(struct page *page, int v, int ret)
         |                                                                          ^
   include/linux/page_ref.h:50:59: warning: unused parameter 'page' [-Wunused-parameter]
      50 | static inline void __page_ref_mod_and_return(struct page *page, int v, int ret)
         |                                                           ^
   include/linux/page_ref.h:50:69: warning: unused parameter 'v' [-Wunused-parameter]
      50 | static inline void __page_ref_mod_and_return(struct page *page, int v, int ret)
         |                                                                     ^
   include/linux/page_ref.h:50:76: warning: unused parameter 'ret' [-Wunused-parameter]
      50 | static inline void __page_ref_mod_and_return(struct page *page, int v, int ret)
         |                                                                            ^
   include/linux/page_ref.h:53:55: warning: unused parameter 'page' [-Wunused-parameter]
      53 | static inline void __page_ref_mod_unless(struct page *page, int v, int u)
         |                                                       ^
   include/linux/page_ref.h:53:65: warning: unused parameter 'v' [-Wunused-parameter]
      53 | static inline void __page_ref_mod_unless(struct page *page, int v, int u)
         |                                                                 ^
   include/linux/page_ref.h:53:72: warning: unused parameter 'u' [-Wunused-parameter]
      53 | static inline void __page_ref_mod_unless(struct page *page, int v, int u)
         |                                                                        ^
   include/linux/page_ref.h:56:51: warning: unused parameter 'page' [-Wunused-parameter]
      56 | static inline void __page_ref_freeze(struct page *page, int v, int ret)
         |                                                   ^
   include/linux/page_ref.h:56:61: warning: unused parameter 'v' [-Wunused-parameter]
      56 | static inline void __page_ref_freeze(struct page *page, int v, int ret)
         |                                                             ^
   include/linux/page_ref.h:56:68: warning: unused parameter 'ret' [-Wunused-parameter]
      56 | static inline void __page_ref_freeze(struct page *page, int v, int ret)
         |                                                                    ^
   include/linux/page_ref.h:59:53: warning: unused parameter 'page' [-Wunused-parameter]
      59 | static inline void __page_ref_unfreeze(struct page *page, int v)
         |                                                     ^
   include/linux/page_ref.h:59:63: warning: unused parameter 'v' [-Wunused-parameter]
      59 | static inline void __page_ref_unfreeze(struct page *page, int v)
         |                                                               ^
   In file included from drivers/gpu/drm/i915/display/intel_vga.c:6:
   In file included from include/linux/pci.h:1467:
   In file included from include/linux/dmapool.h:14:
   In file included from include/linux/scatterlist.h:8:
   In file included from include/linux/mm.h:29:
   include/linux/memremap.h:146:56: warning: unused parameter 'dev' [-Wunused-parameter]
     146 | static inline void *devm_memremap_pages(struct device *dev,
         |                                                        ^
   include/linux/memremap.h:147:23: warning: unused parameter 'pgmap' [-Wunused-parameter]
     147 |                 struct dev_pagemap *pgmap)
         |                                     ^
   include/linux/memremap.h:158:55: warning: unused parameter 'dev' [-Wunused-parameter]
     158 | static inline void devm_memunmap_pages(struct device *dev,
         |                                                       ^
   include/linux/memremap.h:159:23: warning: unused parameter 'pgmap' [-Wunused-parameter]
     159 |                 struct dev_pagemap *pgmap)
         |                                     ^
   include/linux/memremap.h:163:65: warning: unused parameter 'pfn' [-Wunused-parameter]
     163 | static inline struct dev_pagemap *get_dev_pagemap(unsigned long pfn,
         |                                                                 ^
   include/linux/memremap.h:164:23: warning: unused parameter 'pgmap' [-Wunused-parameter]
..


vim +/gfp_mask +476 include/linux/kasan.h

   451	
   452	static inline void kasan_poison_vmalloc(const void *start, unsigned long size)
   453	{ }
   454	static inline void kasan_unpoison_vmalloc(const void *start, unsigned long size)
   455	{ }
   456	static inline void kasan_release_vmalloc(unsigned long start,
   457						 unsigned long end,
   458						 unsigned long free_region_start,
 > 459						 unsigned long free_region_end) {}
   460	
   461	#endif /* CONFIG_KASAN_VMALLOC */
   462	
   463	#if (defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)) && \
   464			!defined(CONFIG_KASAN_VMALLOC)
   465	
   466	/*
   467	 * These functions provide a special case to support backing module
   468	 * allocations with real shadow memory. With KASAN vmalloc, the special
   469	 * case is unnecessary, as the work is handled in the generic case.
   470	 */
   471	int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask);
   472	void kasan_free_shadow(const struct vm_struct *vm);
   473	
   474	#else /* (CONFIG_KASAN_GENERIC || CONFIG_KASAN_SW_TAGS) && !CONFIG_KASAN_VMALLOC */
   475	
 > 476	static inline int kasan_module_alloc(void *addr, size_t size, gfp_t gfp_mask) { return 0; }
   477	static inline void kasan_free_shadow(const struct vm_struct *vm) {}
   478	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922178;
	b=lUSuRnWnxRzlw1iHmv12ne1rViVZW1gj74Zi58rDHXIEX1Z2EgDTcwYVTRdtP/PqbK+A
	 iZnOfprOGPffwMUtPjuStVxdEm9ptSyNxll8PvoY6Wei8iijT1jYknWi9afpGbe+e933g
	 4etanDuf1EuqptkhiwSxy8qFRXepqBjFSiS86NE4/Pdv+oyzeJDJx0BKjWQYRnOUosqiT
	 PH00WQkdURi/Fs2uReemKPfNB9sT+ZGSt4eeKkH3TGWZ0fZoG9n5lipAyhaO/Ee9fk10v
	 tq+X93gK5RJgtsdQ1ZTiJBo3KsB/ux8KWJtj34fsLSxDcAMlliUXFQNQ5o5Wg6W4wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922178;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lCSMF/2X1A79Mprt1rgb9TVJhB+UtxMpaw91pCVe0sw=;
	b=sZBNnr+muTDsru7McfXOklcq0XxhLbOJJrDc8XGUyEUwytVxXReolhPGuoap2HVZiwJU
	 1XofnWmm/OT42BXCkWDKfqR6qBgVZv87kOawou1gHj8Otmh82HtpxgE2DUXxDYpQlmK7Z
	 W07E15Hsyg7Sal7xHvMfQ9QFT28CLnOFUCxrdnecc4EvsH90xm+v0ufTcvstKJ6uvsP2G
	 3OUu29kkXUCdPpS8KyvifvJMUbsblT+Ee9Q/CL9cgK4Twn8N4s3+kvP0spQBvw5WLj8mf
	 B0Flba31/VLoreqqPgQb7Q+kcvfOOlHiGfDMnxK3kBXcSk/y8Rbo4kiYXI/ElyESADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=blMbx65P;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B82606A333
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 06:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=blMbx65P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797922178; x=1829458178;
  h=date:from:to:cc:subject:message-id;
  bh=lCSMF/2X1A79Mprt1rgb9TVJhB+UtxMpaw91pCVe0sw=;
  b=blMbx65PINdregrHLzh8rK5veaeF7qn8+nw0G1+QtEQKjlztAKz3SkaG
   DcXFx4k+Lg8VrDJxda/PJNkGVK0QdCZS2MUFPm2pJU2AUcQPUQBJfA/e4
   QEoYeRUR8TJ9sHYSGvCgAxDNZ7/PH9Pk2j5S+5x42ZTuTPRwYaHonZqXP
   4dTMilyC0G5NIR4Z4V+nn+uoeWMvvh0uqE0lq9bu5ZTXGaL6vsY4+Hb3k
   ijIc2yjSyLvt+96TV1Mix8VEpoXyODzm8kF3eZ3zdiljz5WkcxDK/QQZv
   RgzdNSgIL6wr8obQ4Qmvwxd9QMZeKmlEg6+L7uez9iDVFK/lf+2FWtoTB
   w==;
X-CSE-ConnectionGUID: K6aS1r4tSQWtbZB4QuI5ww==
X-CSE-MsgGUID: OVQjYNFBTiKB+hTO4bw5Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6908821"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6908821"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:49:38 -0800
X-CSE-ConnectionGUID: EN3UAYz0Q1mpnLInamVOHA==
X-CSE-MsgGUID: X21ccnIOQUGwvJKdTW8+5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18683047"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 21 Dec 2026 22:49:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xftgk-000000000h9-1EA1;
	Tue, 22 Dec 2026 06:49:34 +0000
Date: Tue, 22 Dec 2026 07:49:27 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.15 9/9]
 include/linux/userfaultfd_k.h:82:1: warning: control reaches end of non-void
 function
Message-ID: <20261222074027.tftoFYj9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Lokesh,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   a46dd4fc014978d9b0555bef8f82137db21bf1e0
commit: 9b613572d6246da9b616f34e4a0e0b5ac74b2dd0 [9/9] ANDROID: userfaultfd: allow SPF for UFFD_FEATURE_SIGBUS on private+anon
config: arm-randconfig-r2105-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222074027.tftoFYj9-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222074027.tftoFYj9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222074027.tftoFYj9-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/rculist.h:11:0,
                    from include/linux/pid.h:5,
                    from include/linux/sched.h:14,
                    from include/linux/mm_types.h:6,
                    from include/linux/mmzone.h:21,
                    from include/linux/gfp.h:6,
                    from include/linux/slab.h:15,
                    from mm/mmap.c:13:
   include/linux/userfaultfd_k.h: In function 'is_mergeable_vm_userfaultfd_ctx':
   include/linux/rcupdate.h:391:9: error: dereferencing pointer to incomplete type 'struct userfaultfd_ctx'
     typeof(*p) *_________p1 = (typeof(*p) *__force)READ_ONCE(p); \
            ^
   include/linux/rcupdate.h:501:31: note: in expansion of macro '__rcu_access_pointer'
    #define rcu_access_pointer(p) __rcu_access_pointer((p), __rcu)
                                  ^~~~~~~~~~~~~~~~~~~~
   include/linux/userfaultfd_k.h:81:9: note: in expansion of macro 'rcu_access_pointer'
     return rcu_access_pointer(vma->vm_userfaultfd_ctx.ctx) == vm_ctx.ctx;
            ^~~~~~~~~~~~~~~~~~
   In file included from include/linux/hugetlb.h:15:0,
                    from mm/mmap.c:29:
>> include/linux/userfaultfd_k.h:82:1: warning: control reaches end of non-void function [-Wreturn-type]
    }
    ^


vim +82 include/linux/userfaultfd_k.h

f619147104c8ea Axel Rasmussen   2021-05-04  58  
7d64ae3ab648a9 Axel Rasmussen   2021-06-30  59  extern int mfill_atomic_install_pte(struct mm_struct *dst_mm, pmd_t *dst_pmd,
7d64ae3ab648a9 Axel Rasmussen   2021-06-30  60  				    struct vm_area_struct *dst_vma,
7d64ae3ab648a9 Axel Rasmussen   2021-06-30  61  				    unsigned long dst_addr, struct page *page,
7d64ae3ab648a9 Axel Rasmussen   2021-06-30  62  				    bool newly_allocated, bool wp_copy);
7d64ae3ab648a9 Axel Rasmussen   2021-06-30  63  
c1a4de99fada21 Andrea Arcangeli 2015-09-04  64  extern ssize_t mcopy_atomic(struct mm_struct *dst_mm, unsigned long dst_start,
df2cc96e77011c Mike Rapoport    2018-06-07  65  			    unsigned long src_start, unsigned long len,
a759a909d42d72 Nadav Amit       2021-09-02  66  			    atomic_t *mmap_changing, __u64 mode);
c1a4de99fada21 Andrea Arcangeli 2015-09-04  67  extern ssize_t mfill_zeropage(struct mm_struct *dst_mm,
c1a4de99fada21 Andrea Arcangeli 2015-09-04  68  			      unsigned long dst_start,
df2cc96e77011c Mike Rapoport    2018-06-07  69  			      unsigned long len,
a759a909d42d72 Nadav Amit       2021-09-02  70  			      atomic_t *mmap_changing);
f619147104c8ea Axel Rasmussen   2021-05-04  71  extern ssize_t mcopy_continue(struct mm_struct *dst_mm, unsigned long dst_start,
a759a909d42d72 Nadav Amit       2021-09-02  72  			      unsigned long len, atomic_t *mmap_changing);
ffd05793963a44 Shaohua Li       2020-04-06  73  extern int mwriteprotect_range(struct mm_struct *dst_mm,
ffd05793963a44 Shaohua Li       2020-04-06  74  			       unsigned long start, unsigned long len,
a759a909d42d72 Nadav Amit       2021-09-02  75  			       bool enable_wp, atomic_t *mmap_changing);
c1a4de99fada21 Andrea Arcangeli 2015-09-04  76  
932b18e0aec65a Andrea Arcangeli 2015-09-04  77  /* mm helpers */
932b18e0aec65a Andrea Arcangeli 2015-09-04  78  static inline bool is_mergeable_vm_userfaultfd_ctx(struct vm_area_struct *vma,
932b18e0aec65a Andrea Arcangeli 2015-09-04  79  					struct vm_userfaultfd_ctx vm_ctx)
932b18e0aec65a Andrea Arcangeli 2015-09-04  80  {
9b613572d6246d Lokesh Gidra     2024-01-16  81  	return rcu_access_pointer(vma->vm_userfaultfd_ctx.ctx) == vm_ctx.ctx;
932b18e0aec65a Andrea Arcangeli 2015-09-04 @82  }
932b18e0aec65a Andrea Arcangeli 2015-09-04  83  

:::::: The code at line 82 was first introduced by commit
:::::: 932b18e0aec65acb089f4bd8761ee85e70f8eb6a userfaultfd: linux/userfaultfd_k.h

:::::: TO: Andrea Arcangeli <aarcange@redhat.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

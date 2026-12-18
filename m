Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591960;
	b=YNyVggtiOcc2uQHyOPkAHE3QmFsOKSE6vkuy5K0QxnXwJwIOAUtxM/1n54IvoQMALnwH
	 +uP4Aq2tVP1DaIcFH+m+LiuM+451n8na/U7AnAFET6izJS67evMFQrdPO/XQ7J/TwN3wl
	 5gJ/GesDhLj6yZqAP4BRUz0mJq/EWAbAsL55Uqdd1qVRfsxu/8u+/U7QolvpaWq4+qTTW
	 z/DKIFIy8pr9PlltLSjDE496OYQXyGO0PqGU9E6Zsc5i016+atKHD+j39DrHXqvRL65ji
	 +bU++5Lxi1X6AzvetReG77I36xImU1pw7qMCEA//ASE2nVz1De5wR+0vDFSv8OgEdnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+qOuJB1TBXFGy9K9iBHuLGDatgKzbyq2yxK9S6b7Mic=;
	b=Pz/+eOAp9qay7epO42mNx+euKxYmdqiqdJRXDdWhZSZJTp59Gj+8I+hg02HM4blyYIek
	 gpGz3xeT5KjDZh+0I76wkPwoTMt12b5bSkN5MLIyJlaDNriMlluDNLjB5LLlVhPyC2Il2
	 zSVsYHL6CETW+7S1VaaaYiouP5a97Q4KOuWYJdGxNDjvCeuvThD7gN8wWtYMdOeSuK1cJ
	 ugQ8Lw5QQQc9CgeCz+A+NceQZz4z4PRNsSG3Q1sPE1U7FfLFlKekiTztIgvke+iJKI5B/
	 kXTJr7SO1dIkYfp4640ASUcJqWzxrdvFCICwdTpOiakhwVXnSb1/t3dVri507KowmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JFUUdL92;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB553606A32E
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB553606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JFUUdL92
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797591960; x=1829127960;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=+qOuJB1TBXFGy9K9iBHuLGDatgKzbyq2yxK9S6b7Mic=;
  b=JFUUdL922rIb+7bRNA2KHUzHXkRCh/kuhOff2mYDeF0vtGsjRcjCnb9C
   Janz14x7BbXKDtEAyZyaFNR7JZfqASUKoGaviNU62X7X61d9LCNGm9DfR
   6walJV2JK9Yj/7r8Be3OXGQD2lJP9zbp55YviSH7yRqMwEsd2luVuNbKz
   re8t7Yix58ZErscCOrtWI4ZexBMvpO8M8NZI8Lh5uVJeHMbXHxaeqei04
   WD3Clojz8A+jwWxMExM0QLbds4aF23Isa38W/N4pI/+vpdlj1p7Hqh+zY
   OetSDhSiwVn7R0Lm6UxZbG9/A6Ab979oLWZdr2THVEHIf1kHpQctsMJP0
   w==;
X-CSE-ConnectionGUID: HK7oA3aCRH2RWA6cyMmC/w==
X-CSE-MsgGUID: QMLNc4vBTmGQrsGjXLMuVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6816498"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6816498"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:06:00 -0800
X-CSE-ConnectionGUID: ip6BNw8ERQaz0XEuzvhwZw==
X-CSE-MsgGUID: 7Jhc4KRpQSaX4gjqJugDDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17876551"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 03:05:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeVmd-000000004Zp-3bEM;
	Fri, 18 Dec 2026 11:05:55 +0000
Date: Fri, 18 Dec 2026 12:05:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 2/2]
 include/linux/mmu_notifier.h:662:39: error: implicit declaration of function
 'ptep_clear_flush_young'; did you mean 'ptep_clear_flush_young_notify'?
Message-ID: <20261218120421.ccL4oUdY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   3dd93d5f1d922d5aa97103f2322c46b724c62e17
commit: de6870004b25744f2fa005206d5622b204a92e34 [2/2] ANDROID: PTSHARE: Fl=
ush client TLBs via rmap on reclaim and aging
config: arm-randconfig-2001-20261218 (https://download.01.org/0day-ci/archi=
ve/20261218/20261218120421.ccL4oUdY-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261218/20261218120421.ccL4oUdY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218120421.ccL4oUdY-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/fork.c:43:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush_young_not=
ify':
>> include/linux/mmu_notifier.h:662:39: error: implicit declaration of func=
tion 'ptep_clear_flush_young'; did you mean 'ptep_clear_flush_young_notify'=
? [-Werror=3Dimplicit-function-declaration]
    #define ptep_clear_flush_young_notify ptep_clear_flush_young
                                          ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/ptshare.h:802:9: note: in expansion of macro 'ptep_clear_f=
lush_young_notify'
     return ptep_clear_flush_young_notify(vma, address, ptep);
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from kernel/fork.c:67:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush':
>> include/linux/ptshare.h:808:9: error: implicit declaration of function '=
ptep_clear_flush'; did you mean 'huge_ptep_clear_flush'? [-Werror=3Dimplici=
t-function-declaration]
     return ptep_clear_flush(vma, address, ptep);
            ^~~~~~~~~~~~~~~~
            huge_ptep_clear_flush
   cc1: some warnings being treated as errors
--
   In file included from include/asm-generic/tlb.h:14,
                    from arch/arm/include/asm/tlb.h:25,
                    from fs/coredump.c:58:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush_young_not=
ify':
>> include/linux/mmu_notifier.h:662:39: error: implicit declaration of func=
tion 'ptep_clear_flush_young'; did you mean 'ptep_clear_flush_young_notify'=
? [-Werror=3Dimplicit-function-declaration]
    #define ptep_clear_flush_young_notify ptep_clear_flush_young
                                          ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/ptshare.h:802:9: note: in expansion of macro 'ptep_clear_f=
lush_young_notify'
     return ptep_clear_flush_young_notify(vma, address, ptep);
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/asm-generic/tlb.h:15,
                    from arch/arm/include/asm/tlb.h:25,
                    from fs/coredump.c:58:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush':
   include/linux/ptshare.h:808:9: error: implicit declaration of function '=
ptep_clear_flush'; did you mean 'skb_clear_hash'? [-Werror=3Dimplicit-funct=
ion-declaration]
     return ptep_clear_flush(vma, address, ptep);
            ^~~~~~~~~~~~~~~~
            skb_clear_hash
   cc1: some warnings being treated as errors
--
   In file included from include/asm-generic/tlb.h:14,
                    from arch/arm/include/asm/tlb.h:25,
                    from fs/exec.c:77:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush_young_not=
ify':
>> include/linux/mmu_notifier.h:662:39: error: implicit declaration of func=
tion 'ptep_clear_flush_young'; did you mean 'ptep_clear_flush_young_notify'=
? [-Werror=3Dimplicit-function-declaration]
    #define ptep_clear_flush_young_notify ptep_clear_flush_young
                                          ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/ptshare.h:802:9: note: in expansion of macro 'ptep_clear_f=
lush_young_notify'
     return ptep_clear_flush_young_notify(vma, address, ptep);
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/asm-generic/tlb.h:15,
                    from arch/arm/include/asm/tlb.h:25,
                    from fs/exec.c:77:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush':
   include/linux/ptshare.h:808:9: error: implicit declaration of function '=
ptep_clear_flush'; did you mean 'pmd_clear_huge'? [-Werror=3Dimplicit-funct=
ion-declaration]
     return ptep_clear_flush(vma, address, ptep);
            ^~~~~~~~~~~~~~~~
            pmd_clear_huge
   cc1: some warnings being treated as errors
--
   In file included from include/asm-generic/tlb.h:14,
                    from arch/arm/include/asm/tlb.h:25,
                    from kernel/sched/core.c:83:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush_young_not=
ify':
>> include/linux/mmu_notifier.h:662:39: error: implicit declaration of func=
tion 'ptep_clear_flush_young'; did you mean 'ptep_clear_flush_young_notify'=
? [-Werror=3Dimplicit-function-declaration]
    #define ptep_clear_flush_young_notify ptep_clear_flush_young
                                          ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/ptshare.h:802:9: note: in expansion of macro 'ptep_clear_f=
lush_young_notify'
     return ptep_clear_flush_young_notify(vma, address, ptep);
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/asm-generic/tlb.h:15,
                    from arch/arm/include/asm/tlb.h:25,
                    from kernel/sched/core.c:83:
   include/linux/ptshare.h: In function 'ptshare_ptep_clear_flush':
   include/linux/ptshare.h:808:9: error: implicit declaration of function '=
ptep_clear_flush'; did you mean 'bdev_clear_flag'? [-Werror=3Dimplicit-func=
tion-declaration]
     return ptep_clear_flush(vma, address, ptep);
            ^~~~~~~~~~~~~~~~
            bdev_clear_flag
   cc1: some warnings being treated as errors


vim +662 include/linux/mmu_notifier.h

c6d23413f81bd69 J=C3=A9r=C3=B4me Glisse    2019-05-13  661 =20
cddb8a5c14aa898 Andrea Arcangeli 2008-07-28 @662  #define ptep_clear_flush_=
young_notify ptep_clear_flush_young
91a4ee2670e0ee2 Andrea Arcangeli 2011-01-13  663  #define pmdp_clear_flush_=
young_notify pmdp_clear_flush_young
33c3fc71c8cfa3c Vladimir Davydov 2015-09-09  664  #define ptep_clear_young_=
notify ptep_test_and_clear_young
33c3fc71c8cfa3c Vladimir Davydov 2015-09-09  665  #define pmdp_clear_young_=
notify pmdp_test_and_clear_young
cddb8a5c14aa898 Andrea Arcangeli 2008-07-28  666 =20

:::::: The code at line 662 was first introduced by commit
:::::: cddb8a5c14aa89810b40495d94d3d2a0faee6619 mmu-notifiers: core

:::::: TO: Andrea Arcangeli <andrea@qumranet.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

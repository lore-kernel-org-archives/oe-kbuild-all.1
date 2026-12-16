Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398375;
	b=bp7UPY2bm8b6YER4tl41MFaCMbVoqh96LBLypboTe9pTYYUzCt+cbmsJpzjQq5gH3yrG
	 CprcU4vJ7QvC+trR4arGqc7RambwZlxnrjpUyI9ocKcZjYu02U/bE25RgPnH8FmVAl8b1
	 vuUEpWZGrtq+L8y6yDyDQnIBntdfpKhZDztKlouUt6ByMi0y8wJykHkF+9SJFVNUy1Z+9
	 DOKlElXNbaPcxG1L9bg2mNCGtAODNFjtV45u46f7OWQe943jEmQrjrzDh/FR2OI9nOxhy
	 4hJ8+XA9Mh1/XUroPGp2f+qZpGe7uGMoq5c4xip1IP4/tRmeYNOGE0CufAqb4NB62Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398375;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=G8jleHlKn80uf37Cqkl6qAOM1iC5JU8CNrkyiy1dim8=;
	b=qXr0Bd2IGWIMQF7LMdy+zR/VBjNJEOqVgITDmPBBTCSFDY7SxLnT3Jmnj9GKqKwSLxUp
	 SUOTaxxjBvEKRm/zrwyw2J72/4gjjyHKlWUFXsrFjyoc8sPSOeIpefxMuclXHEE9TVh1G
	 mD1ajLx16RWNcCErDFrr23cNzNJv3Yajy9w+zveNiQeGNndj3F7QKGfkjM2f/Bq2jW3Y1
	 bmwZh0nY10cVyAr+QJcVqPS40nBzuzJKZoDAzVL+wloajUeJv7jr1FhkiB73R/W5FPdGy
	 JH2uVOZeP19AH7+tpOd+JZmOrZyOPjYYIcmZPm8+3TZ+XjiYlJz9+hjfSxRTdrUbYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dao+hpwV;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47B0606A324
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 05:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47B0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dao+hpwV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797398374; x=1828934374;
  h=date:from:to:cc:subject:message-id;
  bh=G8jleHlKn80uf37Cqkl6qAOM1iC5JU8CNrkyiy1dim8=;
  b=dao+hpwVMC6N15vPpuA6fMxCapsTgfPoXvETqLEW8ZsX5uE9JIsaLqU1
   Ip/v9aMeyAyCSADuUt5bWNG3x0PQi+neILPg0t62te54tVZ2JeIG3sSbB
   mOE3NpI3tHQDVE2etNnee5eTmzTJnPXcbPw9TEUHogByeucU40qCuQXKT
   Th0Z+yV0S73wkbMTD7e0kGVNPLJyEaaC7hQfYMBErnM43P4N5ETgbN+Ou
   QUaSjKGeQzPBtVvLG6MS9ZaQ+QVsCiHdkjEwCXX8JxUT09HVSo61q9aMd
   8CvcWI9ahwcdWDp9L3CM1pqVg0+/Bm+gKY315U9ZdEYM3nRnP71rEaaIC
   A==;
X-CSE-ConnectionGUID: wqHSy5LjSmmfSQKl43hzrA==
X-CSE-MsgGUID: a9QH9KNfRkqLtc/XZEe7Mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6368176"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6368176"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:19:33 -0800
X-CSE-ConnectionGUID: d28zir1XRyWiATrdqKYq6A==
X-CSE-MsgGUID: 9Wi6T59rTxOPqIqk3HASTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17907228"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 21:19:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdhQG-000000003X3-2hDd;
	Wed, 16 Dec 2026 05:19:28 +0000
Date: Wed, 16 Dec 2026 06:18:42 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: oe-kbuild-all@lists.linux.dev, Vinod Koul <vkoul@kernel.org>
Subject: [vkoul-dmaengine:next 15/57]
 drivers/dma/ppc4xx/adma.h:147:33: error: field 'async_tx' has incomplete type
Message-ID: <20261216060804.13VrDEkO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
head:   aa87fca19b232da913ceff669c8d1a41a2ec7ea7
commit: e41543a4c5c7f3bd7877c46890f3677a3ae6ded8 [15/57] dmaengine: ppc4xx: adma: remove unused async_tx.h include
config: powerpc-randconfig-r2101-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216060804.13VrDEkO-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216060804.13VrDEkO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216060804.13VrDEkO-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from drivers/dma/ppc4xx/adma.c:33:
>> drivers/dma/ppc4xx/adma.h:70:20: error: field 'common' has incomplete type
     struct dma_device common;
                       ^~~~~~
   drivers/dma/ppc4xx/adma.h:94:18: error: field 'common' has incomplete type
     struct dma_chan common;
                     ^~~~~~
>> drivers/dma/ppc4xx/adma.h:147:33: error: field 'async_tx' has incomplete type
     struct dma_async_tx_descriptor async_tx;
                                    ^~~~~~~~
   In file included from include/linux/init.h:5,
                    from drivers/dma/ppc4xx/adma.c:18:
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_estimate':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:1355:30: note: in expansion of macro 'to_ppc440spe_adma_chan'
         !ppc440spe_chan_is_busy(to_ppc440spe_adma_chan(chan)))
                                 ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: At top level:
>> drivers/dma/ppc4xx/adma.c:1362:1: warning: no previous prototype for 'ppc440spe_async_tx_find_best_channel' [-Wmissing-prototypes]
    ppc440spe_async_tx_find_best_channel(enum dma_transaction_type cap,
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/linux/init.h:5,
                    from drivers/dma/ppc4xx/adma.c:18:
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_alloc_chan_resources':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:1766:19: note: in expansion of macro 'to_ppc440spe_adma_chan'
     ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_tx_submit':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:1891:37: note: in expansion of macro 'to_ppc440spe_adma_chan'
     struct ppc440spe_adma_chan *chan = to_ppc440spe_adma_chan(tx->chan);
                                        ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:20:3: note: in expansion of macro 'container_of'
      container_of(tx, struct ppc440spe_adma_desc_slot, async_tx)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:1897:12: note: in expansion of macro 'tx_to_ppc440spe_adma_slot'
     sw_desc = tx_to_ppc440spe_adma_slot(tx);
               ^~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_prep_dma_interrupt':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:1944:19: note: in expansion of macro 'to_ppc440spe_adma_chan'
     ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_prep_dma_memcpy':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:1976:19: note: in expansion of macro 'to_ppc440spe_adma_chan'
     ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_prep_dma_xor':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
--
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:3525:19: note: in expansion of macro 'to_ppc440spe_adma_chan'
     ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_tx_status':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:3566:19: note: in expansion of macro 'to_ppc440spe_adma_chan'
     ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_issue_pending':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:3624:19: note: in expansion of macro 'to_ppc440spe_adma_chan'
     ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_probe':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:4181:15: note: in expansion of macro 'to_ppc440spe_adma_chan'
      if (chan == to_ppc440spe_adma_chan(ref->chan)) {
                  ^~~~~~~~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c: In function 'ppc440spe_adma_remove':
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   include/linux/list.h:648:2: note: in expansion of macro 'container_of'
     container_of(ptr, type, member)
     ^~~~~~~~~~~~
   include/linux/list.h:659:2: note: in expansion of macro 'list_entry'
     list_entry((ptr)->next, type, member)
     ^~~~~~~~~~
   include/linux/list.h:922:13: note: in expansion of macro 'list_first_entry'
     for (pos = list_first_entry(head, typeof(*pos), member), \
                ^~~~~~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:4234:2: note: in expansion of macro 'list_for_each_entry_safe'
     list_for_each_entry_safe(chan, _chan, &adev->common.channels,
     ^~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/linux/module.h:12,
                    from drivers/dma/ppc4xx/adma.c:19:
>> include/linux/list.h:922:57: warning: left-hand operand of comma expression has no effect [-Wunused-value]
     for (pos = list_first_entry(head, typeof(*pos), member), \
                                                            ^
   drivers/dma/ppc4xx/adma.c:4234:2: note: in expansion of macro 'list_for_each_entry_safe'
     list_for_each_entry_safe(chan, _chan, &adev->common.channels,
     ^~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/linux/init.h:5,
                    from drivers/dma/ppc4xx/adma.c:18:
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:4236:20: note: in expansion of macro 'to_ppc440spe_adma_chan'
      ppc440spe_chan = to_ppc440spe_adma_chan(chan);
                       ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
    #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
    #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
                                                           ^~~~
   include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
     ^~~~~~~~~~~~~
   include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
     static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
                   ^~~~~~~~~~~
   drivers/dma/ppc4xx/adma.h:16:3: note: in expansion of macro 'container_of'
      container_of(chan, struct ppc440spe_adma_chan, common)
      ^~~~~~~~~~~~
   drivers/dma/ppc4xx/adma.c:4250:8: note: in expansion of macro 'to_ppc440spe_adma_chan'
           to_ppc440spe_adma_chan(ref->chan)) {
           ^~~~~~~~~~~~~~~~~~~~~~


vim +/async_tx +147 drivers/dma/ppc4xx/adma.h

12458ea06efd7b4 Anatolij Gustschin 2009-12-11   44  
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   45  /**
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   46   * struct ppc440spe_adma_device - internal representation of an ADMA device
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   47   * @dev: device
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   48   * @dma_reg: base for DMAx register access
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   49   * @xor_reg: base for XOR register access
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   50   * @i2o_reg: base for I2O register access
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   51   * @id: HW ADMA Device selector
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   52   * @dma_desc_pool_virt: base of DMA descriptor region (CPU address)
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   53   * @dma_desc_pool: base of DMA descriptor region (DMA address)
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   54   * @pool_size: size of the pool
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   55   * @irq: DMAx or XOR irq number
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   56   * @err_irq: DMAx error irq number
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   57   * @common: embedded struct dma_device
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   58   */
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   59  struct ppc440spe_adma_device {
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   60  	struct device *dev;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   61  	struct dma_regs __iomem *dma_reg;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   62  	struct xor_regs __iomem *xor_reg;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   63  	struct i2o_regs __iomem *i2o_reg;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   64  	int id;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   65  	void *dma_desc_pool_virt;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   66  	dma_addr_t dma_desc_pool;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   67  	size_t pool_size;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   68  	int irq;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   69  	int err_irq;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  @70  	struct dma_device common;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   71  };
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   72  
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   73  /**
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   74   * struct ppc440spe_adma_chan - internal representation of an ADMA channel
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   75   * @lock: serializes enqueue/dequeue operations to the slot pool
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   76   * @device: parent device
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   77   * @chain: device chain view of the descriptors
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   78   * @common: common dmaengine channel object members
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   79   * @all_slots: complete domain of slots usable by the channel
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   80   * @pending: allows batching of hardware operations
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   81   * @slots_allocated: records the actual size of the descriptor slot pool
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   82   * @hw_chain_inited: h/w descriptor chain initialization flag
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   83   * @irq_tasklet: bottom half where ppc440spe_adma_slot_cleanup runs
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   84   * @needs_unmap: if buffers should not be unmapped upon final processing
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   85   * @pdest_page: P destination page for async validate operation
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   86   * @qdest_page: Q destination page for async validate operation
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   87   * @pdest: P dma addr for async validate operation
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   88   * @qdest: Q dma addr for async validate operation
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   89   */
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   90  struct ppc440spe_adma_chan {
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   91  	spinlock_t lock;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   92  	struct ppc440spe_adma_device *device;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   93  	struct list_head chain;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   94  	struct dma_chan common;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   95  	struct list_head all_slots;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   96  	struct ppc440spe_adma_desc_slot *last_used;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   97  	int pending;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   98  	int slots_allocated;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11   99  	int hw_chain_inited;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  100  	struct tasklet_struct irq_tasklet;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  101  	u8 needs_unmap;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  102  	struct page *pdest_page;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  103  	struct page *qdest_page;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  104  	dma_addr_t pdest;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  105  	dma_addr_t qdest;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  106  };
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  107  
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  108  struct ppc440spe_rxor {
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  109  	u32 addrl;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  110  	u32 addrh;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  111  	int len;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  112  	int xor_count;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  113  	int addr_count;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  114  	int desc_count;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  115  	int state;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  116  };
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  117  
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  118  /**
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  119   * struct ppc440spe_adma_desc_slot - PPC440SPE-ADMA software descriptor
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  120   * @phys: hardware address of the hardware descriptor chain
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  121   * @group_head: first operation in a transaction
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  122   * @hw_next: pointer to the next descriptor in chain
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  123   * @async_tx: support for the async_tx api
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  124   * @slot_node: node on the iop_adma_chan.all_slots list
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  125   * @chain_node: node on the op_adma_chan.chain list
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  126   * @group_list: list of slots that make up a multi-descriptor transaction
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  127   *              for example transfer lengths larger than the supported hw max
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  128   * @unmap_len: transaction bytecount
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  129   * @hw_desc: virtual address of the hardware descriptor chain
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  130   * @stride: currently chained or not
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  131   * @idx: pool index
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  132   * @slot_cnt: total slots used in an transaction (group of operations)
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  133   * @src_cnt: number of sources set in this descriptor
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  134   * @dst_cnt: number of destinations set in the descriptor
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  135   * @slots_per_op: number of slots per operation
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  136   * @descs_per_op: number of slot per P/Q operation see comment
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  137   *                for ppc440spe_prep_dma_pqxor function
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  138   * @flags: desc state/type
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  139   * @reverse_flags: 1 if a corresponding rxor address uses reversed address order
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  140   * @xor_check_result: result of zero sum
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  141   * @crc32_result: result crc calculation
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  142   */
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  143  struct ppc440spe_adma_desc_slot {
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  144  	dma_addr_t phys;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  145  	struct ppc440spe_adma_desc_slot *group_head;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  146  	struct ppc440spe_adma_desc_slot *hw_next;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11 @147  	struct dma_async_tx_descriptor async_tx;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  148  	struct list_head slot_node;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  149  	struct list_head chain_node; /* node in channel ops list */
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  150  	struct list_head group_list; /* list */
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  151  	unsigned int unmap_len;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  152  	void *hw_desc;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  153  	u16 stride;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  154  	u16 idx;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  155  	u16 slot_cnt;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  156  	u8 src_cnt;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  157  	u8 dst_cnt;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  158  	u8 slots_per_op;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  159  	u8 descs_per_op;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  160  	unsigned long flags;
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  161  	unsigned long reverse_flags[8];
12458ea06efd7b4 Anatolij Gustschin 2009-12-11  162  

:::::: The code at line 147 was first introduced by commit
:::::: 12458ea06efd7b44281e68fe59c950ec7d59c649 ppc440spe-adma: adds updated ppc440spe adma driver

:::::: TO: Anatolij Gustschin <agust@denx.de>
:::::: CC: Dan Williams <dan.j.williams@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362195;
	b=j738bkhR7L+bD83Ke1c10gSm/Qa1i3eYA0nzS4G/Yrv5bZp0pT8S9hq6hRZiOLUbvCgg
	 OIxm5pVkpCpWuAnOhtLE+uDkVDBAi3VurFPQf+xgewHvGOeUNrxiOUb1U2DV7BvFtbVZg
	 VfO4u3d7Lo5lMy9iB82SC5CfiI8Y3tXRUnos37d+pAgK7P1pKpFw7FeUUO0hO6nv+gY0Z
	 shG/xhuoECbzBvKpEOYjF4LeTyrwup2l3P8hJ/jbjEt6MFp+CbsTzk/pEQ9OJWsvPuef7
	 266Ql1nQcLJLh9XOF7ybIPBBuP0ABnHry4yWlR6DmAdhyM19LzeGVdro6PrRPno7b4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z+UCgN0RF0+gDV6x0EJ97GpFSFpn6TMNsLO4GilFymQ=;
	b=1lY6IaVyP8BNMG002LvmuaebDTVRdvtyKZt+DFTkPopzwpqDT6pBSL/Ewn7ruI8VmUuE
	 xpPrZANjz7ug/QjRf/X9RsjmJwV8ESLDM4IDVdTKJixjtdz0AnqMuV2AHUJ6sE1pFnxY2
	 DQ6hcvHkHgJugKR+G64G+S73rSOkXmc28SVhljdVuM8JpIdzZItb1LP1sj3zhQk5xMLzN
	 jERK0i64qo6Oq72opO9Qa2GMO4fzDbMVRYQOu7gyeHC8y9FQtxzTbi4FCCvN+xleykaI0
	 vzQVUk14SR0Q+fArhtT/0XXL+RDcQAPmbUAAt4UtAfn5GOvAhoEpC3J4z0+tMWOCnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F6Cw4rEK;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497C8606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 05:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F6Cw4rEK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362194; x=1827898194;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z+UCgN0RF0+gDV6x0EJ97GpFSFpn6TMNsLO4GilFymQ=;
  b=F6Cw4rEKKklycisGqdbpMv9PJs52uI6s2KzM+AM+byUC27B1e8Ju+fkv
   6rybZHQDf+W9FgJYr7wxAS5EM9RTWT8cAx3w+0wUu4J9uKiGJiMVblMYy
   cF1Z+Bsf8tgiFsZFET1/7dEGXhdUxWC9AHqix5EKapML0fqwa3nK7Rc/b
   IXrC2wzGmtia4OEyX9wdJewL9kOU/qlwi+8gk1e5SsNRUunAjejiWJP9n
   ODd3DlBUaruBI1LmDlvmd9Krz6CBzebFRFY4BDBRZenSGYiI+rNeRS31h
   CoulD4skdYoxkEXBtIUY7h5M7vqonhuex1ucTVSODXG1EeSOfyfd08MIW
   Q==;
X-CSE-ConnectionGUID: lzJJbVacR2qq0E608cxcyg==
X-CSE-MsgGUID: PzYtivn7QD6D1WZHYSHcFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5251828"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5251828"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:29:54 -0800
X-CSE-ConnectionGUID: 3ynCCABRS7O+APZ/bUp3dg==
X-CSE-MsgGUID: 8NaV/UrrQOG6d8P7JqvTWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14491697"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 21:29:50 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLrd-00000001jGi-2xaD;
	Fri, 04 Dec 2026 05:29:45 +0000
Date: Fri, 4 Dec 2026 13:29:35 +0800
From: kernel test robot <lkp@intel.com>
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Harrison Crosse <harrison@crosse.dev>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
Message-ID: <20261204131830.EGGhjNXO-lkp@intel.com>
References: <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>

Hi Yeoreum,

kernel test robot noticed the following build warnings:

[auto build test WARNING on c03465593e556e594b4efb1f6cb26565f11dc8b8]

url:    https://github.com/intel-lab-lkp/linux/commits/Yeoreum-Yun/mm-gup-handle-fault-retries-in-__mm_populate/20261203-151717
base:   c03465593e556e594b4efb1f6cb26565f11dc8b8
patch link:    https://lore.kernel.org/r/20261203-infinite_mm_populate-v1-1-da5f1bccb3a2%40arm.com
patch subject: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261204/20261204131830.EGGhjNXO-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204131830.EGGhjNXO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204131830.EGGhjNXO-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: mm/gup.c:1909 function parameter 'retry' not described in '__populate_vma_page_range'
>> Warning: mm/gup.c:1909 function parameter 'retry' not described in '__populate_vma_page_range'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

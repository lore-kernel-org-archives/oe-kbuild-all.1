Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464567;
	b=ZPtB0fzO3pitvynDwKd1FqU92xHbh7Ycpq6/X5VoZ/QzL22O66tgzIPaL6XW9GiiX28e
	 Wz4Dvopman9QOfrKJeIpe2zwe9Vc9MC1AwO3l4XfgXZZEY41UPsTaBv3Lb3ovxoQbyoJD
	 Iawrm7gKITgYSxxb8tYgGdFgztl8OvpsrrXqW5waHHl96byTiZfComdjn4CnbIWewi16T
	 C9oMZNsjgA93/asHSnqIR+8sarxhgHIKReiTpF67nTfg8XhkqvBtbYwmmsY/exPLZnOv+
	 FcMdxVdtKjQvvErG429MhDHi+heD34U9+qkF7NvqAL1dZpqV23rdOi+AhOPY7tc5jlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464567;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PH8bpDggyEknBgGRz2adLj5LoCj1i+ouQ24yPIzA5QQ=;
	b=0S7cwCpljpAO/8FQBGAvBFp/yRO2hMmUkIVjh4GMpV/icwBl67eqKTJDDQFRTJgJr/bS
	 zU7x1V1X+s7KWDt+YEE8oGIw/LhN/Tves6GuVxcrQUf59tklMUNH0S77CVHINhrU9NoGa
	 1ZwLBbaUkL06fWDbpakpKtZk8DGK9N3D4TTNXOt2WtY4KXE3a0vkDzzkkDiB7gm7rd56i
	 7tI3DWdID0tgRtahMImj8KwOnp21tUCT/9BHjXJON309xLRkxst2z4umZCp1rz0f5lxug
	 u1iboU9Hfv+LPaV8h5Q/yJ5MLOKLwatdRB9yj2Hz8QdJxv4+xQZrRh0Tr3+AbG4Fv1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXHLHCaP;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60D660A3812
	for <oe-kbuild-all@lists.linux.dev>; Sat,  5 Dec 2026 09:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60D660A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXHLHCaP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464567; x=1828000567;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PH8bpDggyEknBgGRz2adLj5LoCj1i+ouQ24yPIzA5QQ=;
  b=VXHLHCaPhlcyA+dgBvo8VE8vqBFXObuEXQ32AGQY/OLxyz1p7jRnIwRz
   gqiqztx9RdShiSt9eFJ//VuWMnExHoN9L/EVLJO5nmY8kNOXjZkNa5jY/
   SAKEKNH4IX2EfiSuegwluAlzjh5rWMJQ3gxMVu4nE2I/AZgCmqnfBn8sY
   +i6Km4Cm+htP9U3igM6uJZ2h41JKjDA90KVvHug+rbFdwI4iiedujxhJP
   +64SxBwq89ka3CBa8timPzlGQbudNzX6kfJ9FPhRwFaLIcb5nl/L3mPml
   JEf/XuPBI9NIaPm8zHDsQ0vmZAPcFiseuhrRu0s/kqsOitESm28I54bZ2
   A==;
X-CSE-ConnectionGUID: 2U5tAQVqQiioFMECUmNNVQ==
X-CSE-MsgGUID: vHCthahjSyany8+Atqin8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442098"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442098"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:03 -0800
X-CSE-ConnectionGUID: wYLqiLofQaeqK4Q7GaGQtA==
X-CSE-MsgGUID: Rc1QwysWQ6SmTNs86+u1hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292169"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1d-3dlp;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:05 +0800
From: kernel test robot <lkp@intel.com>
To: Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm/vmemmap-optimization: track optimization state in
 shared vmemmap pages
Message-ID: <20261204225656.P5q9BSDl-lkp@intel.com>
References: <20261204065009.1392156-2-songmuchun@bytedance.com>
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
In-Reply-To: <20261204065009.1392156-2-songmuchun@bytedance.com>

Hi Muchun,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1a7610248a3802e38124ce66b07eef12277be9a0]

url:    https://github.com/intel-lab-lkp/linux/commits/Muchun-Song/mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages/20261204-145008
base:   1a7610248a3802e38124ce66b07eef12277be9a0
patch link:    https://lore.kernel.org/r/20261204065009.1392156-2-songmuchun%40bytedance.com
patch subject: [PATCH 1/2] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
config: loongarch-randconfig-1001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204225656.P5q9BSDl-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204225656.P5q9BSDl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204225656.P5q9BSDl-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/loongarch/include/asm/pgtable.h:75,
                    from include/linux/pgtable.h:6,
                    from include/linux/mm.h:31,
                    from arch/loongarch/kernel/asm-offsets.c:11:
   include/linux/vmemmap-optimization.h: In function 'folio_vmemmap_optimized':
>> include/linux/vmemmap-optimization.h:123:40: error: implicit declaration of function 'folio_order'; did you mean 'folio_try_get'? [-Werror=implicit-function-declaration]
     123 |         if (!vmemmap_optimizable_order(folio_order(folio)))
         |                                        ^~~~~~~~~~~
         |                                        folio_try_get
   include/linux/mm.h: At top level:
>> include/linux/mm.h:1950:28: error: conflicting types for 'folio_order'; have 'unsigned int(const struct folio *)'
    1950 | static inline unsigned int folio_order(const struct folio *folio)
         |                            ^~~~~~~~~~~
   include/linux/vmemmap-optimization.h:123:40: note: previous implicit declaration of 'folio_order' with type 'int()'
     123 |         if (!vmemmap_optimizable_order(folio_order(folio)))
         |                                        ^~~~~~~~~~~
   cc1: some warnings being treated as errors
   make[3]: *** [scripts/Makefile.build:185: arch/loongarch/kernel/asm-offsets.s] Error 1 shuffle=15396140
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2 shuffle=15396140
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=15396140
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=15396140
   make: Target 'prepare' not remade because of errors.


vim +123 include/linux/vmemmap-optimization.h

   118	
   119	static inline bool folio_vmemmap_optimized(const struct folio *folio)
   120	{
   121		const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
   122	
 > 123		if (!vmemmap_optimizable_order(folio_order(folio)))

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

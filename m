Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218812;
	b=j+34GiiTRulK7XVonC5mvCJ6GXcvQB9J+OmW6nczoAaS7R9kkAxJYJgh5ef3H9fdwySI
	 uH/DSVXS5rFMsQi+yhRk/XTA6oej/JMZ2kyTXfxsu58kPlTqlbg1XKhg3NW4dsl9DkGW/
	 Gq4YRvEyxPOjpSrBjvk9KYOTTMVg+nTwOSulKbPzbKXmcdZ95U4rdUQzMFiL4z4qmRmiW
	 kel3FiRxBftG+kbLLLhhheKBHbbWerNyFxdF6C3zlVNgUQGTFFZSpC+vNgb7bLKcXZ/DH
	 lSUFN+oY1wSzz2X6lW4AGtu+pPTW0FFB8UlvRaL9ub2JMvCo89VghIqD4zB/vIX8paw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cxJpce60PjdhDWgRgXNVg0sXSbcghS/Uw5zsfob+wuE=;
	b=ux1aRxxlP+qjkIFYaZQucep8K4V9AjtmMdjVmJAH+94bcIdqzePe6wh8V92M+BBPaE/u
	 pxidV73hfDG4V2W2lqbMHUq0qa8oDPxRVywkvIO4NDnRUwQpREdEJVsr05BLSQVq/UtEe
	 kO354EhYhZ7l+b2t/KBKLmk2iZT+krAQf3ivzOsmD1lgl6fN7RIkPN2QL+bpvmHnj6rKV
	 KlzIEyklWujUbbBHsnuA3ilb+6uQn4dtmdg/Oaf20wjjX/3PpWD9r2pDGw4bptwe+Y97q
	 bU2iDtwm8XLshmPEGkQOLOI7+Xrz2IT/rukb6JGKAmXLlLJr20kanbwtgpL2CEb5C9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nc4AGryx;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAC1606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 13:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nc4AGryx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796218812; x=1827754812;
  h=date:from:to:cc:subject:message-id;
  bh=cxJpce60PjdhDWgRgXNVg0sXSbcghS/Uw5zsfob+wuE=;
  b=Nc4AGryxUngcwPqwGaInAFxCSy+lbd9ELkuvCLsSadZ9ncp6M3rV9pP3
   vZcIuNoGh3M5bfjGj3i00h2Jqocu+vjH9ithEVwifonm+m/l34kGMHjFo
   17/l1nCbpebEIBsh/l8I2hD3qVv2g00NT0cRqWiRuQc4oirWUhW0nC5SA
   TKa7Z890cWtZoGynuoLT5+ueDH7r9b8uAB9kiDQA8jM3bue0WYP1cYKni
   u4Wu/bzcXoJa9ir3LdqY/pWJEiHsX49CTA0Cji2IVGT8IfKLgWuHKqggi
   A46ff8JwaxP482NJbBpUvtieRcWPJC5tUXTvq/7HzjGHYaNMkehgexPo6
   A==;
X-CSE-ConnectionGUID: KrfhQLsuSKqEE8mhO5PtEw==
X-CSE-MsgGUID: fG3XIaWGS3yI1/Af50CkpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5025188"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5025188"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:40:11 -0800
X-CSE-ConnectionGUID: yytO0CpWRaGsbuV5LYruZg==
X-CSE-MsgGUID: UKuL9nFfSjG97EbFQCh2Pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13543153"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 02 Dec 2026 05:40:10 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYkZ5-0000000030g-17Db;
	Wed, 02 Dec 2026 13:40:07 +0000
Date: Wed, 02 Dec 2026 14:39:46 +0100
From: kernel test robot <lkp@intel.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-s390@vger.kernel.org,
 Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [s390:features 4/4] arch/s390/mm/pageattr.c:83
 is_identity_range() warn: always true condition '(addr >= 0) => (0-u64max >=
 0)'
Message-ID: <20261202143822.9sF0Cc69-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git features
head:   df9683a9667bfe3baed50f146baa3ba06feecba0
commit: df9683a9667bfe3baed50f146baa3ba06feecba0 [4/4] s390/mm: Skip holes in identity mapping in set_memory()
config: s390-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202143822.9sF0Cc69-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202143822.9sF0Cc69-lkp@intel.com/

smatch warnings:
arch/s390/mm/pageattr.c:83 is_identity_range() warn: always true condition '(addr >= 0) => (0-u64max >= 0)'

vim +83 arch/s390/mm/pageattr.c

    78	
    79	static bool is_identity_range(unsigned long addr, unsigned long end)
    80	{
    81		unsigned long identity_end = __identity_base + ident_map_size;
    82	
  > 83		return addr >= __identity_base && end <= identity_end;
    84	}
    85	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

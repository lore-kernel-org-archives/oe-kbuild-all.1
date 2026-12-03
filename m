Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289537;
	b=VOdYMWkKIz+5/eGzXuFGTWs9Ka9eoFfq3CxLUDn1bKntEehgPg69h2Sm9vvQKqxzKHn6
	 B9agkQVCpwCXQPW4h+Im68CPaXIdupKelke1u8FiJp3HWNN26jbVr2CogH6akD2ukt+t5
	 VhfQHas5zEG+7yGIYlJuPnVBv44LFhy+sUy5rJGwo6Tc4TnuiwGT0QcYSNh7d1ZKITDof
	 h3aMjzbfZFVO52X6a/OInaKLUOqsoHKIhgUD0uvPHXkQVJFwzqo0a1NxZZJPhDPkTGGza
	 Bb5Q9WCwodRwGdqBh7WBW/S+rDOtJ90hy9F3jgmGdeAyd/cOeiF0C+BqD/Eseu4pBRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6eHHFKuK56QwjjwcEkJWFKLsjhSJeDhUtc8NN80/yls=;
	b=BHMYb5Odu7qyp5Yjvh24G+3G5qGZ5Jf3K7yvIyBXnna8i+gQdDO1DZwGNMzZTFbUNpol
	 b+gA8R7Q9JvmaDy0Vhx/WDNRZJo3qWw6xqjLztYDXgPDib05UBHt9jY0bYpm2fIli9YnT
	 uT1sLLbAz/2sSfuG4SUFI8ht8pdE/Yu4qKXXb6lHtq9yrzjSjCgFC5eb0Z8x57TbeicDX
	 YwEO7eYGHsyY9tQLCzSLvKHhDYimZqrFUbn7qSLBbEGsO8zhkK5XdPgAFxuwGEZerRDgg
	 Ntv85fjJY79Xm0GwNzonBQ0l+cjcUa0fV2y5BiWGFh6Wd6FkfVV32g3sTm0+MhML55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EblRlHB4;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BAE606A691
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 09:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BAE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EblRlHB4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796289537; x=1827825537;
  h=date:from:to:cc:subject:message-id;
  bh=6eHHFKuK56QwjjwcEkJWFKLsjhSJeDhUtc8NN80/yls=;
  b=EblRlHB4RWnMZpW0Ld467Xj8symGQcn1rcMVXc91XRwHjWquTW9O6Xsc
   KBgKxCEPmv6sNmKWRLsmxsnBaacgrnTrCi3FO4JevOJ+fZpvjpv1QNpFz
   vXcufF6waUsWpSNPpJSdlCWJpfZk9ik8nzm38xoRg0dRrEIiCxWQq5Lo7
   3XKsTmP6bAXFoMZ0Vul4GP/01GDbteEPdz/dQt61G18MCVK9um2q0gKzs
   ADiqQ89u4FRITID/OY8FkwTU8F2atzX4Cp/Dfwgcljzo/1di5OK96j4tQ
   qiTpc5J3/oQXdMgzmd7gdea7YM6EIYZQXKvbub3QoeBeMcSQWDlV2qUYz
   g==;
X-CSE-ConnectionGUID: 6Mc+5ummR6yJr7ZPgpyJvw==
X-CSE-MsgGUID: aewLTq1zSqe3+n4sOvezuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5257528"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5257528"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:18:55 -0800
X-CSE-ConnectionGUID: 9oBf2xuaT8qB9ylQ3Gfd+w==
X-CSE-MsgGUID: hwIDSFyrQ9uHOogRjDoVvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14006899"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 01:18:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2xn-000000003eK-0Lv2;
	Thu, 03 Dec 2026 09:18:51 +0000
Date: Thu, 03 Dec 2026 10:18:04 +0100
From: kernel test robot <lkp@intel.com>
To: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Riana Tauro <riana.tauro@intel.com>
Subject: [drm-misc:for-linux-next 2/2]
 drivers/gpu/drm/drm_ras.c:868:25: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203101329.rV8xRWbh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git for-linux-next
head:   5d497f28288c605eeb35424b1b21095a8da9d29e
commit: e359433ebb682d4ae6b5def9ca9871a7cd7d9bb6 [2/2] drm/ras: Add retired-pages node type
config: i386-randconfig-2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203101329.rV8xRWbh-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203101329.rV8xRWbh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203101329.rV8xRWbh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/drm_ras.c:868:25: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/drm_ras.c:868:25: sparse:   also defined here

vim +868 drivers/gpu/drm/drm_ras.c

   852	
   853	/**
   854	 * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
   855	 * @list: Snapshot passed to the query_retired_pages() callback
   856	 * @page: Retired page to add
   857	 *
   858	 * Return: 0 on success, or -ENOMEM if @list cannot grow.
   859	 */
   860	int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
   861				      const struct drm_ras_retired_page *page)
   862	{
   863		struct drm_ras_retired_page *pages;
   864		u32 capacity;
   865	
   866		if (list->count == list->capacity) {
   867			capacity = max(16U, 2 * list->capacity);
 > 868			pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
   869			if (!pages)
   870				return -ENOMEM;
   871	
   872			list->pages = pages;
   873			list->capacity = capacity;
   874		}
   875	
   876		list->pages[list->count++] = *page;
   877	
   878		return 0;
   879	}
   880	EXPORT_SYMBOL(drm_ras_retired_pages_add);
   881	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

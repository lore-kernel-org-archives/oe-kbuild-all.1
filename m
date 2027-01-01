Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793561;
	b=w+60UfLrBEcBFwOAeE78nNiNzf6h1SwqmQu5uunZp+HW9W6LJSFgwXWf00RbqMopbrlK
	 2Lgbw4HCBzCOVOu77J7qSzXe8oj7yE30zMvNhviTAIRbOSteSBH08MllWP60pysS5Annz
	 +tawViQuUD14uL39UHpTLZiAzmnJfuyo7zxoAurw3CDkuO+H92ODkACknd+TOgWHrHGu5
	 oZTmQd1UKgRm8FyOjChoBKniamNQgw8OullyWy1HVf67NzIlucolVarvPWsLgsqmGKH61
	 O/sBWjNZ/5UowsU0yCC/jfBQrtu4hTn4nMLc9sHsjyeIKkCXDgb/I0cT6sDjIQhiRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pXGfSM7tWsMAOiuGswb22u/s1WMlUMVBSNzKJIOt7Og=;
	b=Tx3YjgW8hIJN0YWAmH6daTfYh+5ZP+T3liGA+LE1qNsJh96Thrm2O+cccqiFSCAQSsi1
	 exfOYe+iopbzRuHlPFu4TN8tUoIfZB9p5JZz8tXDENKA+vI74IxUE/Sz6CvMHbVUdu9GR
	 ZELgNGftCHsBYYBNiZk76hf0hOeuDtrXZYhQqhdx5vnNq1tawnceIx7UzWVR9GqCwf1To
	 +DytwNhOuAo4If/kPsvYlezbm2QpdwlZi5cFUTQmh3+c3I/nhNNs8pQVHsjinIJr1sUsp
	 ycDBRxa9HSijmfK2PdyVtaGZvzax4H6dS2VF42bHynK48rPolp9/v7/lx7wx1mjdhhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HU+sng63;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09211606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 08:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09211606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HU+sng63
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798793562; x=1830329562;
  h=date:from:to:cc:subject:message-id;
  bh=pXGfSM7tWsMAOiuGswb22u/s1WMlUMVBSNzKJIOt7Og=;
  b=HU+sng63ju8+9i6ceBJtqa0tjgJI432qq3CJZYZmhWUeHZYppcpjxDZ8
   mD3vq0HcazXWVgi2mQMSliQQwYEo4FFngqUssYApYAX3lCJ889JlJcWAs
   dvgVz+sF1AEy5Z5lUZGKumx0fhojntZz6R8zx2S0HS1naicko6igYpmfN
   kSzC/QFT1bcby8vLQJxIMMF9X60bLqTJu+3Yi8X2Pj3sBhK2G3oaKrrD5
   wMZZ0JhhfMLnX/GzqrM+3OdopcRx728zYo7CyPr75Pdc4eX8yRVeneNGE
   D1v4MCL3Pq8AkKE424PcuVMyZvYTu+4FvnoRV8LuFhItgZxpoqG2uoQlj
   A==;
X-CSE-ConnectionGUID: 9vS2EPWqSd6ll+IWS//WPQ==
X-CSE-MsgGUID: GXlia8TXTmGx3gMY1K+6JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7604084"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7604084"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:52:41 -0800
X-CSE-ConnectionGUID: bAnhvtCLTwGhJ5tyTWb6Aw==
X-CSE-MsgGUID: ZQQ9fQkrSG229/tRpV578A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21369891"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 01 Jan 2027 00:52:39 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjYNI-000000000sR-0PW8;
	Fri, 01 Jan 2027 08:52:36 +0000
Date: Fri, 01 Jan 2027 09:51:45 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.3-main 25/199]
 drivers/net/phy/phylink.c:1940:1-20: phylink_add_pcs() asserts
 &pl->state_mutex is held but lacks __must_hold(&pl->state_mutex) or
 __must_hold_shared(&pl->state_mutex)
Message-ID: <20270101094130.TMOe6Nw5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.3-main
head:   8470fb3ad9058601a0a26a3948eae8e3cfc6f158
commit: 8d97c388826983b2ed3b16c11767b7ef7af1bf99 [25/199] net: phylink: support late PCS provider attach
config: i386-randconfig-r2106-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101094130.TMOe6Nw5-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101094130.TMOe6Nw5-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/phy/phylink.c:1940:1-20: phylink_add_pcs() asserts &pl->state_mutex is held but lacks __must_hold(&pl->state_mutex) or __must_hold_shared(&pl->state_mutex)
   drivers/net/phy/phylink.c:2000:1-20: phylink_del_pcs() asserts &pl->state_mutex is held but lacks __must_hold(&pl->state_mutex) or __must_hold_shared(&pl->state_mutex)

vim +1940 drivers/net/phy/phylink.c

  1930	
  1931	static bool phylink_add_pcs(struct phylink *pl, struct phylink_pcs *pcs)
  1932	{
  1933		struct phylink_pcs *tmp;
  1934	
  1935		/*
  1936		 * Make sure state mutex is locked to protect concurrent
  1937		 * access to phylink instance PCS list from
  1938		 * initial fill_available_pcs and late PCS attach
  1939		 */
> 1940		lockdep_assert_held(&pl->state_mutex);
  1941	
  1942		/* Make sure PCS is not already in the list */
  1943		list_for_each_entry(tmp, &pl->pcs_list, list)
  1944			if (tmp == pcs)
  1945				return false;
  1946	
  1947		list_add_tail(&pcs->list, &pl->pcs_list);
  1948	
  1949		/* Link PCS to phylink */
  1950		pcs->phylink = pl;
  1951	
  1952		return true;
  1953	}
  1954	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

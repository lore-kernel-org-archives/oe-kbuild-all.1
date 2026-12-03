Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309050;
	b=peqCojY9ZcP5VNW7jn/1CkYDAswBvWOB+kyegW446+wIX/2tCUqzeYlWmgSGcCHd+zdS
	 e5pShZQyM1ISww/oeUCjBqdHj0+stgbu/6X35zB/yD64+gydQgO5W7mrPVXelATMQzKck
	 E7GaaZyPUZxfstP0PkWUo3NxMcJNEq16Zd9zr+RyAkgipd3bGFIwqfmxM7Onk8ljwXt0f
	 +8NYMOY5vw1hXVtxXZYqGY8o8GCUHR7qChz2jNQrmEBA0P9aa+NXoDfeDLyVN0vie0cTb
	 7SwtEsy5ulrtbM0JXBkiMRQSfq4bgsjpUv08HNqZUaiAWTKLzm3UFV2OWWFpKCpj1Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309050;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=f22p5JBSpQWt/9WmTceJ68FrXswgJsmxzLF0CjrD038=;
	b=iiG9GTMX9u7bbckm/UnZBWiLeO/7RX5QmBrLHEUWJXjFqeV7Ga8ScaBX7MvVPDQx/JUu
	 umG4DG40XAciAvuPHzQ6DHAeNPeYa3M7t3aDqmJd6lHYznP0IZVcAaRrD1KGO4+SUdUnJ
	 rWjGYMdfPxcDfj8f1vnq4sWbsxLUudtyV3+kDSga5Hwda++xaQcjRmC0PxXGYI3Rp+38k
	 nh6EdNWrAlg2bj5dSfFxPJrOgl+QEA7xj1v584T05UNhtbmwdo0eSFHW5bpnxbpq097bg
	 9ZYWFd/PuEt0w+8pUvnnOoUO1IFmIB9YIOv5PZCBwd9Dmh4+YCSurhuhXwIkxYQDUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VstPaS7m;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A240E606A32D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 14:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A240E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VstPaS7m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309050; x=1827845050;
  h=date:from:to:cc:subject:message-id;
  bh=f22p5JBSpQWt/9WmTceJ68FrXswgJsmxzLF0CjrD038=;
  b=VstPaS7mpJYMvmsUaQYLEQUfgUro+/FX/bEBmdqAlQQypk+jf4ZMx9BC
   xCGMcIzED17pgOFJkZ7cNtN+lMZHXWqi2SFXzDzfBAo6OwVwEqGIqeV/p
   p6Jeetp9bwE4ziPCSIOnt4ai+4x4rnHXEdwqdWWZsEXAwQWhJUbuVzqSj
   ZomKS2xwiJ3Dnuqxu2T/tPHPNmb8w7PkCb0UoTD0Pu6QVfm/qnWOdQ4h/
   YhmWlOlUzD4nafZSnsUuMGNJacxlmHvDQNEBzNYW/A01A2NNQxkP+sKNB
   CiBF8Zco6jROykUesv2xHtpn71aguspWJktaDQLNFPn6UxZJQl9qsRt4R
   w==;
X-CSE-ConnectionGUID: pFuCE6vBRFqPBmzk1zkYOQ==
X-CSE-MsgGUID: HKqvjMmHTEeAZTCd2xlN9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5266896"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5266896"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:44:09 -0800
X-CSE-ConnectionGUID: UqAo0gRFTCGObX2oh3r34w==
X-CSE-MsgGUID: IJ3uJmIxQwSDJN6cXk2shw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14140706"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 06:44:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ82X-000000003ma-1V5M;
	Thu, 03 Dec 2026 14:44:05 +0000
Date: Thu, 03 Dec 2026 15:43:49 +0100
From: kernel test robot <lkp@intel.com>
To: Johannes Berg <johannes.berg@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>
Subject: [iwlwifi-next:next 3/15]
 drivers/net/wireless/intel/iwlwifi/mld/sta.c:906:24: warning: unused variable
 'vif'
Message-ID: <20261203153952.RbjOOrrj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/iwlwifi-next.git next
head:   0cc6bdc71e9d855b90a002280939dfc264a65543
commit: ebcebe390b9c7360bfba1380fcb55e51ad0c5b71 [3/15] wifi: iwlwifi: mld: request per-STA GTKs for the AP
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261203/20261203153952.RbjOOrrj-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203153952.RbjOOrrj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203153952.RbjOOrrj-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/wireless/intel/iwlwifi/mld/sta.c:906:24: warning: unused variable 'vif' [-Wunused-variable]
     906 |         struct ieee80211_vif *vif = mld_sta->vif;
         |                               ^~~
   1 warning generated.


vim +/vif +906 drivers/net/wireless/intel/iwlwifi/mld/sta.c

d1e879ec600f9b3 Miri Korenblit 2025-02-16  902  
d1e879ec600f9b3 Miri Korenblit 2025-02-16  903  void iwl_mld_remove_sta(struct iwl_mld *mld, struct ieee80211_sta *sta)
d1e879ec600f9b3 Miri Korenblit 2025-02-16  904  {
d1e879ec600f9b3 Miri Korenblit 2025-02-16  905  	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(sta);
d1e879ec600f9b3 Miri Korenblit 2025-02-16 @906  	struct ieee80211_vif *vif = mld_sta->vif;
d1e879ec600f9b3 Miri Korenblit 2025-02-16  907  	struct ieee80211_link_sta *link_sta;
d1e879ec600f9b3 Miri Korenblit 2025-02-16  908  	u8 link_id;
d1e879ec600f9b3 Miri Korenblit 2025-02-16  909  
d1e879ec600f9b3 Miri Korenblit 2025-02-16  910  	lockdep_assert_wiphy(mld->wiphy);
d1e879ec600f9b3 Miri Korenblit 2025-02-16  911  
d1e879ec600f9b3 Miri Korenblit 2025-02-16  912  	/* Tell the HW to flush the queues */
d1e879ec600f9b3 Miri Korenblit 2025-02-16  913  	iwl_mld_flush_sta_txqs(mld, sta);
d1e879ec600f9b3 Miri Korenblit 2025-02-16  914  
d1e879ec600f9b3 Miri Korenblit 2025-02-16  915  	/* Wait for trans to empty its queues */
d1e879ec600f9b3 Miri Korenblit 2025-02-16  916  	iwl_mld_wait_sta_txqs_empty(mld, sta);
d1e879ec600f9b3 Miri Korenblit 2025-02-16  917  
d1e879ec600f9b3 Miri Korenblit 2025-02-16  918  	/* Now we can remove the queues */
d1e879ec600f9b3 Miri Korenblit 2025-02-16  919  	for (int i = 0; i < ARRAY_SIZE(sta->txq); i++)
d1e879ec600f9b3 Miri Korenblit 2025-02-16  920  		iwl_mld_remove_txq(mld, sta->txq[i]);
d1e879ec600f9b3 Miri Korenblit 2025-02-16  921  
6ed3bee0066bbd0 Johannes Berg  2026-11-02  922  	for_each_sta_active_link(sta, link_sta, link_id) {
d1e879ec600f9b3 Miri Korenblit 2025-02-16  923  		/* Remove the link_sta */
d1e879ec600f9b3 Miri Korenblit 2025-02-16  924  		iwl_mld_remove_link_sta(mld, link_sta);
d1e879ec600f9b3 Miri Korenblit 2025-02-16  925  	}
d1e879ec600f9b3 Miri Korenblit 2025-02-16  926  
d1e879ec600f9b3 Miri Korenblit 2025-02-16  927  	iwl_mld_destroy_sta(sta);
d1e879ec600f9b3 Miri Korenblit 2025-02-16  928  }
d1e879ec600f9b3 Miri Korenblit 2025-02-16  929  

:::::: The code at line 906 was first introduced by commit
:::::: d1e879ec600f9b3bdd253167533959facfefb17b wifi: iwlwifi: add iwlmld sub-driver

:::::: TO: Miri Korenblit <miriam.rachel.korenblit@intel.com>
:::::: CC: Johannes Berg <johannes.berg@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

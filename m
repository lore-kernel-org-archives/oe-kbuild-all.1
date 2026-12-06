Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=Fc0HMdasCahHID83nc9xEealuOaUOcRbmY1ahySXLmnkTxqp7/1dY8MP7rYHd24DaZiB
	 ttH2p3QZfv7ggP5U8lugzlVXMdCI1dz2YdUfK+hOXNLnlHLmAPTGXSkt8cXWrcgDPKRvD
	 MMUS5G1AZQz6gjrj4qX2S2C8pFRIFnOzAKIKBz1OepcK/tQtaNhUsSArnGU8MMqrbuZ0q
	 7IT6asqqKmkML3rg57lX52zHLX6IGy70VExzmtbpwdxzsmahjUnxZJGG3A7gLknl8xd14
	 3YLckApOrr7DF9W1utdBjLE+KhnmRfoEtdixAxdQurENS7of7HeR5H31iHUS/IDV9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vLet5xgEx2oXX+j32Uq7PbKkCh3HkDKT5bQ5ZvGRowE=;
	b=Tlk4zIRMvhdX/IWLzREKK084fi4wfztXbJe7PTKfFZW4vstWahG0SBp1sMzMCH2Gys6+
	 NE48TeR6noyA7NLtx7vLDoMuiEkS/wvWpsR2smIAD4DNWGcJBfWBk3L8akd42hCgOK5ZZ
	 9or3zxkqOV0UVAqaSRlcQO87oy+ljczgIBL+QynEiEskuizGPy0JrMgmxMjvxQ5X7LHrx
	 nTnFEjKH0V4DGFnMuOkHKrRz7wiXCwpzZpJZ0s+wF4dAp06tt3xrj9AhScUrImvS6f69g
	 BrybPzGVMUx0gtozBcPr0dPLZmNnAFxlRUUGOu33pFIUJfO+JV5RlFdcoKhuxQvIFhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeP5JAMD;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E1B606A337
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E1B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeP5JAMD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=vLet5xgEx2oXX+j32Uq7PbKkCh3HkDKT5bQ5ZvGRowE=;
  b=MeP5JAMDbb4eR1/Tp9gO8/vDd2xiF9lUoyzo6LW0da72PX5w+ckSSIVe
   oMhY2KsB6Ht5UJmLjJlrDa31Cf6L2uhX1NdDv1HOOm5YcXJRvEhQnczx9
   d/vLk8aY95Tt5iHXVd0civISjsxXLMsytqjWEO+NIZE4Q5sQH/DU8a1qj
   dhy6Vq4lnjw3CyBDs10QAlv16iOHPpPsrByo+tL0sQKFnzqG6dWn7q0Xk
   yFrbYExo95WLgHdeo9qXmkJnrMsrFKB71gbDrsWeYzA9nHn0gxU3nyoWo
   kzEOKYjBV650u96Yl5QHQ8TKBtKrveAFpBOev+YHfhXDm/xqPT+lM65i5
   A==;
X-CSE-ConnectionGUID: mzUZjWTgTi+u6LrOlFVb4g==
X-CSE-MsgGUID: eeROhJfTTyqBjlMVf1idMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498757"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498757"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: wdrcrFrjSpCU3JMYyy349g==
X-CSE-MsgGUID: R4z6Qh3STH+29jYjCK6FsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968467"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yc-0xyV;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:32 +0100
From: kernel test robot <lkp@intel.com>
To: Johannes Berg <johannes.berg@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>
Subject: [iwlwifi-next:next 19/30]
 drivers/net/wireless/intel/iwlwifi/mld/rx.c:2368:9: warning: calling function
 'ieee80211_find_sta_by_ifaddr' requires holding __ctx_lock_RCU 'RCU'
Message-ID: <20261206004254.7NpcIF6K-lkp@intel.com>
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
head:   2e38426836d729a3999223fe4c9a9fb0d2f6153b
commit: 96aa5f62691fa3746fb80581f3d2baee93dabd1a [19/30] wifi: iwlwifi: mld: enable context analysis
config: riscv-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261206/20261206004254.7NpcIF6K-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206004254.7NpcIF6K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206004254.7NpcIF6K-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/wireless/intel/iwlwifi/mld/rx.c:2368:9: warning: calling function 'ieee80211_find_sta_by_ifaddr' requires holding __ctx_lock_RCU 'RCU' [-Wthread-safety-analysis]
    2368 |                 sta = ieee80211_find_sta_by_ifaddr(mld->hw, hdr->addr2, NULL);
         |                       ^
   1 warning generated.


vim +2368 drivers/net/wireless/intel/iwlwifi/mld/rx.c

d1e879ec600f9b Miri Korenblit 2025-02-16  2336  
d1e879ec600f9b Miri Korenblit 2025-02-16  2337  /* Processes received packets for a station.
d1e879ec600f9b Miri Korenblit 2025-02-16  2338   * Sets *drop to true if the packet should be dropped.
d1e879ec600f9b Miri Korenblit 2025-02-16  2339   * Returns the station if found, or NULL otherwise.
d1e879ec600f9b Miri Korenblit 2025-02-16  2340   */
4e1b57b6895945 Benjamin Berg  2026-09-15  2341  static struct ieee80211_link_sta *
d1e879ec600f9b Miri Korenblit 2025-02-16  2342  iwl_mld_rx_with_sta(struct iwl_mld *mld, struct ieee80211_hdr *hdr,
d1e879ec600f9b Miri Korenblit 2025-02-16  2343  		    struct sk_buff *skb,
d1e879ec600f9b Miri Korenblit 2025-02-16  2344  		    const struct iwl_rx_mpdu_desc *mpdu_desc,
d1e879ec600f9b Miri Korenblit 2025-02-16  2345  		    const struct iwl_rx_packet *pkt, int queue, bool *drop)
d1e879ec600f9b Miri Korenblit 2025-02-16  2346  {
d1e879ec600f9b Miri Korenblit 2025-02-16  2347  	struct ieee80211_sta *sta = NULL;
d1e879ec600f9b Miri Korenblit 2025-02-16  2348  	struct ieee80211_link_sta *link_sta = NULL;
d1e879ec600f9b Miri Korenblit 2025-02-16  2349  	struct ieee80211_rx_status *rx_status;
d1e879ec600f9b Miri Korenblit 2025-02-16  2350  	u8 baid;
d1e879ec600f9b Miri Korenblit 2025-02-16  2351  
d1e879ec600f9b Miri Korenblit 2025-02-16  2352  	if (mpdu_desc->status & cpu_to_le32(IWL_RX_MPDU_STATUS_SRC_STA_FOUND)) {
d1e879ec600f9b Miri Korenblit 2025-02-16  2353  		u8 sta_id = le32_get_bits(mpdu_desc->status,
d1e879ec600f9b Miri Korenblit 2025-02-16  2354  					  IWL_RX_MPDU_STATUS_STA_ID);
d1e879ec600f9b Miri Korenblit 2025-02-16  2355  
d1e879ec600f9b Miri Korenblit 2025-02-16  2356  		if (IWL_FW_CHECK(mld,
d1e879ec600f9b Miri Korenblit 2025-02-16  2357  				 sta_id >= mld->fw->ucode_capa.num_stations,
d1e879ec600f9b Miri Korenblit 2025-02-16  2358  				 "rx_mpdu: invalid sta_id %d\n", sta_id))
d1e879ec600f9b Miri Korenblit 2025-02-16  2359  			return NULL;
d1e879ec600f9b Miri Korenblit 2025-02-16  2360  
d1e879ec600f9b Miri Korenblit 2025-02-16  2361  		link_sta = rcu_dereference(mld->fw_id_to_link_sta[sta_id]);
d1e879ec600f9b Miri Korenblit 2025-02-16  2362  		if (!IS_ERR_OR_NULL(link_sta))
d1e879ec600f9b Miri Korenblit 2025-02-16  2363  			sta = link_sta->sta;
d1e879ec600f9b Miri Korenblit 2025-02-16  2364  	} else if (!is_multicast_ether_addr(hdr->addr2)) {
d1e879ec600f9b Miri Korenblit 2025-02-16  2365  		/* Passing NULL is fine since we prevent two stations with the
d1e879ec600f9b Miri Korenblit 2025-02-16  2366  		 * same address from being added.
d1e879ec600f9b Miri Korenblit 2025-02-16  2367  		 */
d1e879ec600f9b Miri Korenblit 2025-02-16 @2368  		sta = ieee80211_find_sta_by_ifaddr(mld->hw, hdr->addr2, NULL);
d1e879ec600f9b Miri Korenblit 2025-02-16  2369  	}
d1e879ec600f9b Miri Korenblit 2025-02-16  2370  
d1e879ec600f9b Miri Korenblit 2025-02-16  2371  	/* we may not have any station yet */
d1e879ec600f9b Miri Korenblit 2025-02-16  2372  	if (!sta)
d1e879ec600f9b Miri Korenblit 2025-02-16  2373  		return NULL;
d1e879ec600f9b Miri Korenblit 2025-02-16  2374  
d1e879ec600f9b Miri Korenblit 2025-02-16  2375  	rx_status = IEEE80211_SKB_RXCB(skb);
d1e879ec600f9b Miri Korenblit 2025-02-16  2376  
d1e879ec600f9b Miri Korenblit 2025-02-16  2377  	/* fill checksum */
d1e879ec600f9b Miri Korenblit 2025-02-16  2378  	if (ieee80211_is_data(hdr->frame_control) &&
d1e879ec600f9b Miri Korenblit 2025-02-16  2379  	    pkt->len_n_flags & cpu_to_le32(FH_RSCSR_RPA_EN)) {
d1e879ec600f9b Miri Korenblit 2025-02-16  2380  		u16 hwsum = be16_to_cpu(mpdu_desc->v3.raw_xsum);
d1e879ec600f9b Miri Korenblit 2025-02-16  2381  
d1e879ec600f9b Miri Korenblit 2025-02-16  2382  		skb->ip_summed = CHECKSUM_COMPLETE;
d1e879ec600f9b Miri Korenblit 2025-02-16  2383  		skb->csum = csum_unfold(~(__force __sum16)hwsum);
d1e879ec600f9b Miri Korenblit 2025-02-16  2384  	}
d1e879ec600f9b Miri Korenblit 2025-02-16  2385  
d1e879ec600f9b Miri Korenblit 2025-02-16  2386  	if (iwl_mld_is_dup(mld, sta, hdr, mpdu_desc, rx_status, queue)) {
d1e879ec600f9b Miri Korenblit 2025-02-16  2387  		IWL_DEBUG_DROP(mld, "Dropping duplicate packet 0x%x\n",
d1e879ec600f9b Miri Korenblit 2025-02-16  2388  			       le16_to_cpu(hdr->seq_ctrl));
d1e879ec600f9b Miri Korenblit 2025-02-16  2389  		*drop = true;
d1e879ec600f9b Miri Korenblit 2025-02-16  2390  		return NULL;
d1e879ec600f9b Miri Korenblit 2025-02-16  2391  	}
d1e879ec600f9b Miri Korenblit 2025-02-16  2392  
d1e879ec600f9b Miri Korenblit 2025-02-16  2393  	baid = le32_get_bits(mpdu_desc->reorder_data,
d1e879ec600f9b Miri Korenblit 2025-02-16  2394  			     IWL_RX_MPDU_REORDER_BAID_MASK);
d1e879ec600f9b Miri Korenblit 2025-02-16  2395  	if (baid != IWL_RX_REORDER_DATA_INVALID_BAID)
d1e879ec600f9b Miri Korenblit 2025-02-16  2396  		iwl_mld_update_last_rx_timestamp(mld, baid);
d1e879ec600f9b Miri Korenblit 2025-02-16  2397  
d1e879ec600f9b Miri Korenblit 2025-02-16  2398  	if (link_sta && ieee80211_is_data(hdr->frame_control)) {
d1e879ec600f9b Miri Korenblit 2025-02-16  2399  		u8 sub_frame_idx = mpdu_desc->amsdu_info &
d1e879ec600f9b Miri Korenblit 2025-02-16  2400  			IWL_RX_MPDU_AMSDU_SUBFRAME_IDX_MASK;
d1e879ec600f9b Miri Korenblit 2025-02-16  2401  
d1e879ec600f9b Miri Korenblit 2025-02-16  2402  		/* 0 means not an A-MSDU, and 1 means a new A-MSDU */
d1e879ec600f9b Miri Korenblit 2025-02-16  2403  		if (!sub_frame_idx || sub_frame_idx == 1)
d1e879ec600f9b Miri Korenblit 2025-02-16  2404  			iwl_mld_count_mpdu_rx(link_sta, queue, 1);
d1e879ec600f9b Miri Korenblit 2025-02-16  2405  
d1e879ec600f9b Miri Korenblit 2025-02-16  2406  		if (!is_multicast_ether_addr(hdr->addr1))
d1e879ec600f9b Miri Korenblit 2025-02-16  2407  			iwl_mld_low_latency_update_counters(mld, hdr, sta,
d1e879ec600f9b Miri Korenblit 2025-02-16  2408  							    queue);
d1e879ec600f9b Miri Korenblit 2025-02-16  2409  	}
d1e879ec600f9b Miri Korenblit 2025-02-16  2410  
4e1b57b6895945 Benjamin Berg  2026-09-15  2411  	return link_sta;
d1e879ec600f9b Miri Korenblit 2025-02-16  2412  }
d1e879ec600f9b Miri Korenblit 2025-02-16  2413  

:::::: The code at line 2368 was first introduced by commit
:::::: d1e879ec600f9b3bdd253167533959facfefb17b wifi: iwlwifi: add iwlmld sub-driver

:::::: TO: Miri Korenblit <miriam.rachel.korenblit@intel.com>
:::::: CC: Johannes Berg <johannes.berg@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

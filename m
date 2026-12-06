Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=cKKB8/JgO1VGq1kGtEb+m5VHnSZDD+cYRUx7p4LjbCFo0/LfII5jkxCcPEblRfUsdLES
	 wQMRXLmeEsdutxBaRVEAm7dBpfFDz/g0Aq1tyBAzbV2dNoQR09UQ27nDH/4UbFHdnPr/3
	 l8iVY40rYl/s6jdF8JFoBEoYI7kpslfe0S9YwQTJXd8Te7GPEWdqCuqmdWmIkashKIGUO
	 pYm06WPp+WGqC2ZDr3eDmIK04lMUVYlx6jCrgsF+BxkWpbsaRP34bCx98ONSZAnjpL0hc
	 Slq1lKD+9POeFizIfbwAuF+4OXZ3Hfpb2Y96Ft+6h9hXUa2S5d9Pfc0MgFYlv+KetMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AieggwbB4L+TJ5YqhWKW7MQRmKHK4ukQYFyqT5aZEKI=;
	b=3Dr22bFddh/+a2ajvfgkATRVQNYnXAOlsT5gcTFJYk/XOBoaFZlxzFy6/MzUNmVBTbhz
	 qTjintkIygqbxOrNCEydj7XWq3+HzOL5z7OU7j0/jwnZtGgBaiqJVpKqzCGOcuGKNNrLL
	 ZaRiORSWGtGheV5ln+XD57plMwvncYNqodNvxvQhPme4vhbrfeniq+WD08Hpxddg5OSfb
	 UAXWVLfu1McfVNH2Lt0ZW4xZghrTcjrfgrJaVi9MZJEcLmrMfl9l+ZZP8poBgQmJWAEgx
	 YUbr3oEgY+cIO7tfS+rqzIUwG6nI4JWBS+ySebfPku0X1SP3MD+EpZDrF+FJQxP6XzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="CQsK/1fM";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A42606A68A
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A42606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CQsK/1fM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id;
  bh=AieggwbB4L+TJ5YqhWKW7MQRmKHK4ukQYFyqT5aZEKI=;
  b=CQsK/1fMcbT22jYFMGi9eGB4UZeNtXpJHgnyVjNhXl2xyCcSZkH+u+ii
   9ZBoGFReK1tjZC/o1OjMufN+IZ98JXoD66gqHTt5m3FyHP7vBqcI4W//T
   x/8FjRshFTSfrvfNzAGB3AlrEt9IOGqU9LHvcJUFsEOxah0I5I4XDQ+0x
   0wl0d1hbmqT+dSl5ko5Wc2wKagK8HoskW7T9zOvi3aexS/oF1OAwNtQxI
   fBvnh5qnNP6pWRV8hadoxS9epaTDuHJYzqi7Ar0WcjVlcZWHKnkcBnzHh
   0bZlfLZhi9sHb7oXS8ZB557UkUBq48bWQfcfnnqS2IEVv55BprFjf+3sj
   g==;
X-CSE-ConnectionGUID: KbcgEExURMu5/bcCpro6zQ==
X-CSE-MsgGUID: w3Fji5/uRISVdZaO5USHTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384259"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384259"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:55 -0800
X-CSE-ConnectionGUID: VHNnyCmlS/S7hJ1usTjamA==
X-CSE-MsgGUID: Jl/fGfzZRpKxbt/r2hQ5oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498766"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004u1-1ByB;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:36 +0100
From: kernel test robot <lkp@intel.com>
To: Sean Wang <sean.wang@mediatek.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Felix Fietkau <nbd@nbd.name>
Subject: drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25:
 sparse: sparse: incorrect type in initializer (different base types)
Message-ID: <20261204130749.JOu7teWf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 6ace866cf6d2c5db3bcc8a0d55dcb2d705f2e7f8 wifi: mt76: mt7925: switch link STA allocation to RCU lifetime
date:   9 months ago
config: i386-randconfig-2302-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204130749.JOu7teWf-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204130749.JOu7teWf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6ace866cf6d2 ("wifi: mt76: mt7925: switch link STA allocation to RCU lifetime")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204130749.JOu7teWf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct mt792x_link_sta * @@
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25: sparse:     expected void *__tmp
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25: sparse:     got struct mt792x_link_sta *
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1008:33: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1008:33: sparse:   also defined here

vim +1239 drivers/net/wireless/mediatek/mt76/mt7925/main.c

  1194	
  1195	static int
  1196	mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
  1197				    struct ieee80211_sta *sta, unsigned long old_links)
  1198	{
  1199		struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
  1200		struct mt76_dev *mdev = &dev->mt76;
  1201		unsigned int link_id;
  1202	
  1203		/* clean up bss before starec */
  1204		for_each_set_bit(link_id, &old_links, IEEE80211_MLD_MAX_NUM_LINKS) {
  1205			struct ieee80211_link_sta *link_sta;
  1206			struct ieee80211_bss_conf *link_conf;
  1207			struct mt792x_bss_conf *mconf;
  1208			struct mt792x_link_sta *mlink;
  1209	
  1210			if (vif->type == NL80211_IFTYPE_AP)
  1211				break;
  1212	
  1213			link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
  1214			if (!link_sta)
  1215				continue;
  1216	
  1217			mlink = mt792x_sta_to_link(msta, link_id);
  1218			if (!mlink)
  1219				continue;
  1220	
  1221			link_conf = mt792x_vif_to_bss_conf(vif, link_id);
  1222			if (!link_conf)
  1223				continue;
  1224	
  1225			mconf = mt792x_link_conf_to_mconf(link_conf);
  1226	
  1227			mt7925_mcu_add_bss_info(&dev->phy, mconf->mt76.ctx, link_conf,
  1228						link_sta, false);
  1229		}
  1230	
  1231		for_each_set_bit(link_id, &old_links, IEEE80211_MLD_MAX_NUM_LINKS) {
  1232			struct ieee80211_link_sta *link_sta;
  1233			struct mt792x_link_sta *mlink;
  1234	
  1235			link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
  1236			if (!link_sta)
  1237				continue;
  1238	
> 1239			mlink = rcu_replace_pointer(msta->link[link_id], NULL,
  1240						    lockdep_is_held(&mdev->mutex));
  1241			if (!mlink)
  1242				continue;
  1243	
  1244			msta->valid_links &= ~BIT(link_id);
  1245			mlink->sta = NULL;
  1246			mlink->pri_link = NULL;
  1247	
  1248			mt7925_mac_link_sta_remove(&dev->mt76, vif, link_sta, mlink);
  1249	
  1250			if (mlink != &msta->deflink)
  1251				kfree_rcu(mlink, rcu_head);
  1252	
  1253			if (msta->deflink_id == link_id)
  1254				msta->deflink_id = IEEE80211_LINK_UNSPECIFIED;
  1255		}
  1256	
  1257		return 0;
  1258	}
  1259	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541032;
	b=NSmVfGm1n67BJOUESoCDuWmJHOuNnVtgO0fpumi+QwScSPiFqARsbpMYU6KarbsPVupY
	 jN2Xo/hgZCRT62CuwMa0cKP7z5faWVJQruXR+Cz3seMzNSHdXHe3xM/QjZV3UR70+fHYP
	 rSowyNqduo/oYUb/Gu+n/Y+B/lHNPDzi3MNEVMqLBYSzjHun0ZT3JGXyGkOckWReuo+hH
	 Tymqt++wZlrIf5aSy6YYckdWlXxqDyogdNr9X3yX481Wp4XDmZKd2UHc2lqLyPyz9nhXv
	 lh787uFv0ZYSF3pdg6MLHDdJkR5FdXCk7+jw0qZ1kxS6YzkJJhMHnELorNxGo9XdfQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=2ENNWHhiQ1MRViEe9qVfx+5TPd8OaHAxGpxOHVWqjLI=;
	b=PuJxChYeHCmcM+wKZ0XIHhlDidGvVu8habO8pAjPPP2pl3HZahWHfvOi6SowTNgcjyP+
	 Kjws+Hn2xQbmKwuN62ps5GVChgBGafHEhgKzqDfoFBItRutpsrgwYAiv1AU3jicIz3v4Z
	 nCJNqFfeIIvuzxnVWA/jzBEFPMxb9GSxxqVEK3ziEvEJUsN0o76VqnsY8nt9kCP/zy55A
	 7UnbOt8RIKeiXqhVFrX5o+lJyAdtXBhMBoGsH7U1pFEwiCVLbsoI/GM9I5KTv4VV76U6h
	 jeV4oXM6HBvD1kYc0rH0w4UsDPrFaMBxQr5mZwNkRLKO9lov/rYRuLwlOiKW3dijZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vlU2ZEPI;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7680F606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 10:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7680F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vlU2ZEPI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2ENNWHhiQ1MRViEe9qVfx+5TPd8OaHAxGpxOHVWqjLI=;
  b=vlU2ZEPIRPDqZfgSmYwpjhJ5zIlMZigEiwCSFjcgMS0vqS819vwTR6aS
   sqNoQ/a6KKPgoekZMqrzqs5e3nuJXi8OEUa3SIHe5SMm8n0GOgD1Cv0w7
   SR1icupxW17whwmp2HMIZDOB55x1jhZcwaWOpbozeUai/IdmBxi+f7Z1m
   Y=;
X-CSE-ConnectionGUID: HqzzYoKOTCWJQczDUlPpHQ==
X-CSE-MsgGUID: avN2IRQsQomR768BQvUdWA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166670157"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:43:50 +0100
Date: Tue, 29 Dec 2026 11:43:49 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Sasha Levin <sashal@kernel.org>
cc: Johannes Berg <johannes.berg@intel.com>, oe-kbuild-all@lists.linux.dev
Subject: [pkshih-rtw:rtw 7/24] drivers/net/wireless/st/cw1200/sta.c:1385:1-20:
 __cw1200_do_unjoin() asserts &priv->conf_mutex is held but lacks
 __must_hold(&priv->conf_mutex) or __must_hold_shared(&priv->conf_mutex)
 (fwd)
Message-ID: <1493ec62-1b77-f989-eacf-33a59c1ee6d@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold lets clang check callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 10:26:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [pkshih-rtw:rtw 7/24] drivers/net/wireless/st/cw1200/sta.c:1385:1-20:
    __cw1200_do_unjoin() asserts &priv->conf_mutex is held but lacks
    __must_hold(&priv->conf_mutex) or __must_hold_shared(&priv->conf_mutex)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sasha Levin <sashal@kernel.org>
CC: Johannes Berg <johannes.berg@intel.com>

tree:   https://github.com/pkshih/rtw rtw
head:   8a4df7805a923c5064cfbd342a3a37816f262368
commit: acd6b8195992a106df4ba5cddbac8a0c6edb6031 [7/24] wifi: cw1200: fix conf_mutex self-deadlock on a failed join
:::::: branch date: 13 hours ago
:::::: commit date: 21 hours ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229101755.k17cXcIB-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229101755.k17cXcIB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/wireless/st/cw1200/sta.c:1385:1-20: __cw1200_do_unjoin() asserts &priv->conf_mutex is held but lacks __must_hold(&priv->conf_mutex) or __must_hold_shared(&priv->conf_mutex)

vim +1385 drivers/net/wireless/st/cw1200/sta.c

a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1378
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1379  static void __cw1200_do_unjoin(struct cw1200_common *priv)
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1380  {
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1381  	struct wsm_reset reset = {
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1382  		.reset_statistics = true,
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1383  	};
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1384
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18 @1385  	lockdep_assert_held(&priv->conf_mutex);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1386
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1387  	priv->join_pending = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1388
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1389  	if (atomic_read(&priv->scan.in_progress)) {
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1390  		if (priv->delayed_unjoin)
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1391  			wiphy_dbg(priv->hw->wiphy, "Delayed unjoin is already scheduled.\n");
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1392  		else
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1393  			priv->delayed_unjoin = true;
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1394  		return;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1395  	}
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1396
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1397  	priv->delayed_link_loss = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1398
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1399  	if (!priv->join_status)
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1400  		return;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1401
5a6e0cf70743f3 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-08-02  1402  	if (priv->join_status == CW1200_JOIN_STATUS_AP)
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1403  		return;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1404
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1405  	cancel_work_sync(&priv->update_filtering_work);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1406  	cancel_work_sync(&priv->set_beacon_wakeup_period_work);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1407  	priv->join_status = CW1200_JOIN_STATUS_PASSIVE;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1408
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1409  	/* Unjoin is a reset. */
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1410  	wsm_flush_tx(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1411  	wsm_keep_alive_period(priv, 0);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1412  	wsm_reset(priv, &reset);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1413  	wsm_set_output_power(priv, priv->output_power * 10);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1414  	priv->join_dtim_period = 0;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1415  	cw1200_setup_mac(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1416  	cw1200_free_event_queue(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1417  	cancel_work_sync(&priv->event_handler);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1418  	cw1200_update_listening(priv, priv->listening);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1419  	cw1200_cqm_bssloss_sm(priv, 0, 0, 0);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1420
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1421  	/* Disable Block ACKs */
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1422  	wsm_set_block_ack_policy(priv, 0, 0);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1423
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1424  	priv->disable_beacon_filter = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1425  	cw1200_update_filtering(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1426  	memset(&priv->association_mode, 0,
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1427  	       sizeof(priv->association_mode));
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1428  	memset(&priv->bss_params, 0, sizeof(priv->bss_params));
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1429  	priv->setbssparams_done = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1430  	memset(&priv->firmware_ps_mode, 0,
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1431  	       sizeof(priv->firmware_ps_mode));
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1432
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1433  	pr_debug("[STA] Unjoin completed.\n");
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1434  }
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1435

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

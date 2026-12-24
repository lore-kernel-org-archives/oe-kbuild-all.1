Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142531;
	b=kSojwMCBskDU5byQzFFW2TiSyKVP24db4dsNAz0MIroEzNWScertWR5R3a1/clZKJLbu
	 xpx7A0M2xEyr25MQdcXvWuRgW/3VxwqIrDoIn0PCwPFoLDZO9gA4B235x8KbPHhSU0z9Q
	 9Gez8sVHLp2ogwI78avgIMiz6vGnXDYUfH5ROy7xVtkvr4itElYwFSMWzNRvauZ/RsVEG
	 MfpJbkaXWiKSloIEZ+Skk1o9aMREfFrPrEXv4pXqfUC4JBoEtRTbRtgzrDBX795A6gUOT
	 pJPS6Nii7MogGIVOrM26/xGG54BwFGTtRfJlbF/NkkDE3Qj5IOGclyb7MdcyynCeHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0qtlhJwBMbdEcs+KlsOlOOP50rc+tMWnavJqiLHgqv8=;
	b=mAD21Ey3TweOX854aMqs7ngkYxa4OUIW+r78bmBCMeHzoX7KnHDJ7Ak+MTGc+cG6jcSk
	 XbuLDB/waBhY+Gv/disnbA7bVLOEfxv9NVY12Exsa7GL5dIAjkiHuCp+ZY/w9f+3D8er9
	 qgjxWP7U+Flq3o1/BkcOBXF2pNCWkmmXUbWKqeSqxtjTsHWWpieOjpjJV7FZ1ITPbs+LJ
	 RwQKSs2g56qp0+beujQllL5D374vs6YftDRKf6ZD4uKB+G9kStuIPEzVGYdcdP8cxIfiX
	 IJJIPkV7neuI+cJPqk4esPh6JEGBlunkhwz3l3or38IprCwqFt6ZoAqxcgk8D3eS/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VfbF3oRY;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F4B606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 20:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VfbF3oRY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798142531; x=1829678531;
  h=date:from:to:cc:subject:message-id;
  bh=0qtlhJwBMbdEcs+KlsOlOOP50rc+tMWnavJqiLHgqv8=;
  b=VfbF3oRYmsUkCNmxy/Hz0Xbs9hEYqExH1bKoXPDQucaDPtCSQT/bujoz
   jZilFla7N0W/aqfhlQQmZmBI93YgGc1EOsCqT6ZESPd1vG4OrZDCIfYef
   JrTR4ReiT5jRgtlHFRiO+3T7T4FkDZ1gmG45e3bh2v015HAE3oSG5fxQp
   qoS0PEzXO1BKQe/Gt97mYc8sE9cj4GmQikQJpKwgSPH5w3lqXuFRbNkcO
   Ww1QwwA94qbWXdE0mzvJMEyjvzeOCjLRSC6IHThmJ0gH4W8t+5pAtQtkq
   XNYuL7qOuEp4bD/Td1ylZQuv0UR2y7R6eB237DT3SJDIa9TOPlKkFht7R
   w==;
X-CSE-ConnectionGUID: zQyiRSJyTNmY33KVK6RcKw==
X-CSE-MsgGUID: KIxdCS5JQEqoMaVBs2o7FA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7245265"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7245265"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:02:10 -0800
X-CSE-ConnectionGUID: XhNQtkgrSYC38ZHDSvRWvA==
X-CSE-MsgGUID: OVpdgmcnROOz6E5nBXHwSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21251734"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 12:02:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgp0o-000000001xT-2UXU;
	Thu, 24 Dec 2026 20:02:06 +0000
Date: Thu, 24 Dec 2026 21:02:00 +0100
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [paulmckrcu:dev 65/68] WARNING: modpost: vmlinux: section
 mismatch in reference: rcu_read_unlock+0x54 (section: .text.unlikely) ->
 initcall_level_names (section: .init.data)
Message-ID: <20261224205137.QfPfJxH9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/paulmckrcu/linux dev
head:   bde38f05dfb2e944767d02a3e1d3cf9a916cf4d1
commit: ad81acdb5bebc60e8a620812aeaefe96f312c183 [65/68] squash! rcu: Inline PREEMPT_RCU __rcu_read_lock() and __rcu_read_unlock()
config: xtensa-randconfig-2000-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224205137.QfPfJxH9-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224205137.QfPfJxH9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224205137.QfPfJxH9-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: rcu_read_unlock+0x54 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

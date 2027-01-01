Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834316;
	b=OPjiETmiAnJKpYLWRFLhJiZKGpja6s3fiT0dwY8D0Id9XbUkwG4VNKSKeMKF8y5boV6/
	 nX0UyVLHYM7E+eSiwi1HLwCw2X7UmwDr1A0pvmnaji0pgM1+uYdn0IS54dUkDbcx6zjIB
	 GgCrcExEl9RLZ0EW8kn6tN7iE1gsjc52QZnALljNXPEN+LAMwuQXPDQvZqs8U3Cvhbk8K
	 0rhvXLt67FIDr/yP8q3h1p2TOUVN4RcesSVeWja3pSCNYGpuFxQQi0GG0HPpR+2byibWh
	 64d7I261O+/fBhwJ8isy+dY2AlLl6nbQN8o97vXIkghoKuWCCYMgJhuZ988/66gh6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834316;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=m9glMujR4h0nn3iH+2u9MpMn9G1+B0VjgR7w9UzUSiI=;
	b=1PrNEbswv4v2tfxiEgwY2hZQiWIjjknjq26Pm3vg8Z2DLD0ZHpS6ABIQybh47HUwYYiJ
	 +VenNeSNClA87sP+9jxIPzz8gYsH+oDe/P/cjQfcf4ubLOo8aTcihBYu1y6wnaEck3FW+
	 kj8MYuJFAWC03Ji4CRL1Wk8xc3B0RKL7RNwo7xpH8xTEv8wj9Z347S0zFHJEtQCYtYHk5
	 m95FfT5/WxEM0oJ6ohLfLnw6r3aEr1e9PNn9fL/Kw6wrJs6+i4L2QmFAqW549N2Plx+N4
	 iO/viuWlxL/N2MPliMZZykIc/YU0G8BxdEIUY+j/D93IoPtgwwU5amICNQHKnjXtcuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OxSS/iI7";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CD6606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 20:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OxSS/iI7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798834316; x=1830370316;
  h=date:from:to:cc:subject:message-id;
  bh=Rjc0pXcAdJkSOH4bq7Z4Gq/iqh6Rv21KNiQTgKKOXms=;
  b=OxSS/iI7MBXML/ZZ2zgmORDpFd+LCRZ13oeDelI74QizRCLgWxkeAmtt
   FzAvEAJOOYem5nZFxcEIAnhrQmSx/2QTQjMep9xgyji5DPO6djGhFmnpu
   1rAFrp8MJbvJxVg3yN0iARTCajv1rg0eyAZXt6JoCq0ANnDJ6tew4vUIa
   jMb8yhZ27Q4Qg8XF7h9zzAQrFE8uSlR5OUwCWiaSDQl7+Skoa1WwsS3co
   kAf9yNucZGNpxTMSrIm93G2ZZGjU07N+CaUf9ctV+yUy9H1MQzX3AEVsB
   u//zmqvGhX3OnNrnjT5FkvVQJFrEi9EGD0YuJFPoRQSim9+nQ20h0rc9f
   g==;
X-CSE-ConnectionGUID: 1twzYiXcT1qAU9HL/gLLIA==
X-CSE-MsgGUID: R37rUVNfSCK+jGCzyINhfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="424992"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="424992"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 12:11:55 -0800
X-CSE-ConnectionGUID: Q6dWOP75SZeAgoMauskvmg==
X-CSE-MsgGUID: Y9N6FPoXRH6A6+hFickd3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21164407"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Jan 2027 12:11:52 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjiyc-0000000011V-3pf7;
	Fri, 01 Jan 2027 20:11:50 +0000
Date: Fri, 01 Jan 2027 21:11:31 +0100
From: kernel test robot <lkp@intel.com>
To: Enzo Matsumiya <ematsumiya@suse.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Paulo Alcantara <pc@manguebit.org>, David Howells <dhowells@redhat.com>
Subject: fs/smb/client/transport.c:672:1-20: cond_sock_shutdown()
 asserts &server->_srv_mutex is held but lacks
 __must_hold(&server->_srv_mutex) or __must_hold_shared(&server->_srv_mutex)
Message-ID: <20270101210702.tKZNbPby-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 80f49404968d680f07f33f57ed9a9a1ddd2f2418 smb: client: fast fail sends if need to reconnect
date:   3 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101210702.tKZNbPby-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 80f49404968d ("smb: client: fast fail sends if need to reconnect")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101210702.tKZNbPby-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/smb/client/transport.c:672:1-20: cond_sock_shutdown() asserts &server->_srv_mutex is held but lacks __must_hold(&server->_srv_mutex) or __must_hold_shared(&server->_srv_mutex)

vim +672 fs/smb/client/transport.c

   667	
   668	static void cond_sock_shutdown(struct TCP_Server_Info *server)
   669	{
   670		bool shutdown;
   671	
 > 672		lockdep_assert_held(&server->_srv_mutex);
   673	
   674		spin_lock(&server->srv_lock);
   675		/*
   676		 * No need to check status, ->need_sock_shutdown is only set when it's
   677		 * CifsNeedReconnect.
   678		 */
   679		shutdown = server->need_sock_shutdown && server->ssocket;
   680		server->need_sock_shutdown = false;
   681		spin_unlock(&server->srv_lock);
   682	
   683		if (shutdown)
   684			/* Don't release it here/yet! */
   685			kernel_sock_shutdown(server->ssocket, SHUT_RDWR);
   686	}
   687	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

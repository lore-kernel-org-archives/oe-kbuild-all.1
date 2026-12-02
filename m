Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190470;
	b=SEFnPIUnNbyoW73gl80+7ikxsTaLP44TyzYxxqS5qYgr2eRD+1tsfwV6SlFQ+ptKbDyA
	 9lo7/MRoPoUiNpILE9/69XJFfTn/y2WzcfOj7Sa3znICCitF7kgmGPR8soMGTHdWQRHy7
	 U9RpmOibe4wtTnhPfOo2rD5PJ5hMOdb3kU6NNE46kwBpsmxUQPKlMshYFlichHtYPHT5w
	 8LLnwwrwLZSDNO6n4C2DX6Y2eoC7LCqdOFzFgh6VjL0Nf7O5ObHG5DbFAcd03cealjeH5
	 96RDnc7WTthHmjpXnmriTBG1pGcyiKoc1DEx9lseGHrGvISe8A2JMYPETx78aZ5+lVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190470;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nK+7rAzWy1YnrkCbdfiMxyJn8iwsNpAlyo18+jSWJLk=;
	b=JJezQPMyf33oZeK9HtL9sBagZdjN18SYVYieCvRsmarpHzjHv/L5pwC/zobRr+NrIMMm
	 FtkoyhuOmkhyYTKt+dl+/CNinjJOzdHEcJSIwuW4dGKFroON/xqtqe13S+iEvjm3cQFlf
	 p43X7I7bpJdroA70vTjG7nRn2IJsXdza0qpkOEGhXNFQcn7w+/WqnR7Ac3LaaL9uK4reX
	 bgdg744vrcx2reH7j+RoWTaGR3r6Ci0kVg2mnk7cxiXVHOWGXdMgFiKyqydoSSXiERWSs
	 U87CLZqytM5M4h16sm82I1qmEFt3Ve32Augk2aNJx2U94TSjfrG7/l+qtXiTVTpFuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DM7u4skl;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22542606A6A0
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 05:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22542606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DM7u4skl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796190468; x=1827726468;
  h=date:from:to:cc:subject:message-id;
  bh=nK+7rAzWy1YnrkCbdfiMxyJn8iwsNpAlyo18+jSWJLk=;
  b=DM7u4sklUGCK2aEhg9+dO8bEWY4XAMFDnRaDrzs2X85d8cRKooibgTjR
   WTYtDeUarXUP9thgwZr7RI2bOYLArz9HPs2lfFM9ez3Jq3gmngSWTRtFK
   WF69Zceap1kSUEnR18JRYDV64D5va0JpsOiQLbl5bzWL/+22oQqhlj3/l
   UHzj1HNvul+tPLIlHbc92GP4OASm+3COg+jeU0bD/o+aPyIGUf4+5Pcf5
   pNDIBxdu435NikiAUgcrTNJR8NYcLo+b9N6puJT9bpi78+8gPue322Ozd
   ctdzkDlXsKsSMDwZ6Eon+o4Zk0EPyfSxk1DQEqEAgG2rA39LcHiolXviT
   A==;
X-CSE-ConnectionGUID: e8jWB9A7TGucwB3boP0NVg==
X-CSE-MsgGUID: bMDa8dUtTI2V4c82HlmUDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5110450"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5110450"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:47:48 -0800
X-CSE-ConnectionGUID: dQ7NKpZvShCyzOijoY82yA==
X-CSE-MsgGUID: FeQ1tqC7SciY9cgfZMht5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13222006"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 01 Dec 2026 21:47:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYdBw-000000002no-2M2t;
	Wed, 02 Dec 2026 05:47:44 +0000
Date: Wed, 02 Dec 2026 06:47:17 +0100
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [paulmckrcu:dev 23/23] kernel/rcu/tree.c:2188:32: warning:
 variable 'dummy' set but not used
Message-ID: <20261202064444.zp7qKDod-lkp@intel.com>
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
head:   0a3255f7d3b85740b4db8284f8166ebaad51ab4f
commit: 0a3255f7d3b85740b4db8284f8166ebaad51ab4f [23/23] rcu: Provide tracing hook for periodic maximum GP duration sampling
config: hexagon-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202064444.zp7qKDod-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202064444.zp7qKDod-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202064444.zp7qKDod-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/rcu/tree.c:2188:32: warning: variable 'dummy' set but not used [-Wunused-but-set-variable]
    2188 |         static volatile unsigned long dummy;
         |                                       ^
   1 warning generated.


vim +/dummy +2188 kernel/rcu/tree.c

  2180	
  2181	// Tracepoint for per-interval RCU grace-period maxima.  The units
  2182	// of gp_max are in jiffies, and its value gives the duration of
  2183	// the longest grace period to complete during the just-ended time
  2184	// interval.  The duration of the sampling periods is controlled by the
  2185	// rcutree.rcu_normal_max_gp_interval kernel boot parameter.
  2186	void rcu_normal_max_gp_interval_tp(unsigned long gp_max)
  2187	{
> 2188		static volatile unsigned long dummy;
  2189	
  2190		dummy = gp_max;
  2191	}
  2192	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

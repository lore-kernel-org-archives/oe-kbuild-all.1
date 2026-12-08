Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749353;
	b=RvGex+rJmn/B6JeJCrt7fRJMoN9ZWAwpUctlQMt/MOx+SThYYP4x6/WCzQDIr9e2hQwY
	 kUV9nadV0A4giEtZJSgupyr3/6BHLqHNBLZJnHpDGINxJrE59yh7+dPS4l8zmpOikk5YR
	 ZlsHiwsunKjPZUcUEX1KLecoi2e8Gwys+CfxcVF/xCdt3qSeUMwHqa2KDI4CsKIC4Rzmi
	 P6MWprzvpuTQmdQRfcig4CoUSlmpCjuBMxp2plGgGy0AnjTY9/JPFoen1ADjYoMyncepC
	 j6Kj7P5Fj1goRKgiOJwruZ5toeh2VhNO+vGCZ0ZAfcceBqDWNppgQFT3k0llR85kaiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749353;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GhRnMksmrdh+25gJLT2HtFFd68RuVtmytaTEysmjaOI=;
	b=TPFJpH8z5GVJxu8aqz1UhRYsIvXwmMrWUJxbAWs2bAk0aAV+rm0vjuG8EMdFD15M5Lfn
	 yt0i2ExTLAJekZkIlXAW6hCHWZsRb6QR2nfo23nf1bgBOecci7kpTqMeEU92eSJ3rYAts
	 e9Itm/klkH6NeMAP1VlWBv4jqEqo8zVX2XWKWbckmgv0wauCacldWFOi4syq7sxTIE4LL
	 +i0l9qHq1vYlT0yPv6cpmFfLMj3qwJ9jwmFwNW9qx1VN0GVWkpjpUl8Y373I36PTAExtT
	 EVAhD1oeB6JFPHAUUYi+KAFvvdsKUSyqdXUMHLY9PAvMh5HJ2eAsy1sjQqr7NpfD3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WPzJph3B;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FDC606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 17:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WPzJph3B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796749354; x=1828285354;
  h=date:from:to:cc:subject:message-id;
  bh=GhRnMksmrdh+25gJLT2HtFFd68RuVtmytaTEysmjaOI=;
  b=WPzJph3BV+RXACdvLqjT0KdcEXiT3/uBqGqUc2HIwg/vFMPxbGhRdvB9
   ZCqAXHzz7BItnh05xUBe/dlGoo5QKp1kwLA6zAa1xWzLW7rP/GqH+RZnM
   XQo7zy/rEMXnAnqAM93s3UKTuZZEmLgxkmury26aY8B37hQD49ffVpOGG
   8zHFWV9nQm1SKZP9lUEQ2A0Kss81/V82hg3rlXAB9YZFKuGIThH15ZILn
   l43un2DTHudLSryTmY/T8SF4FwvXP4f0Ojabp6vC/OTTec8o0VGctDYCk
   V36+XRd0XxPlYz3kJhY/Um8cyMh6y8Zkp2srfapK3G54M70Bb6DJbxYjZ
   A==;
X-CSE-ConnectionGUID: +JvIvHIaS36BX4ofVFHkHw==
X-CSE-MsgGUID: V8Y+/IttTZWXkSIjxSB4oA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5604024"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5604024"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:02:33 -0800
X-CSE-ConnectionGUID: qmMJHqs5S8mUWcTPa7zIzw==
X-CSE-MsgGUID: NLO+AywkSvSF/pkA237TJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14822231"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 08 Dec 2026 09:02:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xayaD-000000000Fv-0lnE;
	Tue, 08 Dec 2026 17:02:29 +0000
Date: Tue, 08 Dec 2026 18:01:59 +0100
From: kernel test robot <lkp@intel.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Daniel Borkmann <daniel@iogearbox.net>
Subject: [cilium:pr/multi-user-xdp-v2 9/15]
 include/linux/rcupdate.h:511:9: error: dereferencing pointer to incomplete
 type 'struct xdp_mprog'
Message-ID: <20261208175419.SH7gj19H-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/cilium/linux.git pr/multi-user-xdp-v2
head:   c6f354067f46f10bd63021450c3ddbea267fbaed
commit: 9aba0b48384b121085dd7e8568b7c677d09c2280 [9/15] net: support XDP multi links
config: arc-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208175419.SH7gj19H-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208175419.SH7gj19H-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208175419.SH7gj19H-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from include/linux/radix-tree.h:18,
                    from include/linux/idr.h:15,
                    from include/linux/kernfs.h:12,
                    from include/linux/sysfs.h:16,
                    from include/linux/kobject.h:20,
                    from include/linux/energy_model.h:7,
                    from include/linux/device.h:16,
                    from include/linux/node.h:18,
                    from include/linux/cpu.h:17,
                    from net/core/dev.c:74:
   net/core/xdp_mprog.h: In function 'dev_xdp_mprog':
>> include/linux/rcupdate.h:511:9: error: dereferencing pointer to incomplete type 'struct xdp_mprog'
     511 |  typeof(*p) *local = (typeof(*p) *__force)READ_ONCE(p); \
         |         ^
   include/linux/rcupdate.h:661:2: note: in expansion of macro '__rcu_dereference_check'
     661 |  __rcu_dereference_check((p), __UNIQUE_ID(rcu), \
         |  ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/rtnetlink.h:76:2: note: in expansion of macro 'rcu_dereference_check'
      76 |  rcu_dereference_check(p, lockdep_rtnl_is_held())
         |  ^~~~~~~~~~~~~~~~~~~~~
   net/core/xdp_mprog.h:33:9: note: in expansion of macro 'rcu_dereference_rtnl'
      33 |  return rcu_dereference_rtnl(dev->xdp_state[mode].mprog);
         |         ^~~~~~~~~~~~~~~~~~~~
   net/core/dev.c: In function 'dev_xdp_is_active':
>> net/core/dev.c:10539:1: warning: control reaches end of non-void function [-Wreturn-type]
   10539 | }
         | ^
   In file included from net/core/dev.c:170:
   net/core/xdp_mprog.h: In function 'dev_xdp_mprog':
>> net/core/xdp_mprog.h:34:1: warning: control reaches end of non-void function [-Wreturn-type]
      34 | }
         | ^
--
   In file included from include/linux/workqueue.h:17,
                    from include/linux/bpf.h:12,
                    from net/core/xdp_mprog.c:3:
   net/core/xdp_mprog.h: In function 'dev_xdp_mprog':
>> include/linux/rcupdate.h:511:9: error: dereferencing pointer to incomplete type 'struct xdp_mprog'
     511 |  typeof(*p) *local = (typeof(*p) *__force)READ_ONCE(p); \
         |         ^
   include/linux/rcupdate.h:661:2: note: in expansion of macro '__rcu_dereference_check'
     661 |  __rcu_dereference_check((p), __UNIQUE_ID(rcu), \
         |  ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/rtnetlink.h:76:2: note: in expansion of macro 'rcu_dereference_check'
      76 |  rcu_dereference_check(p, lockdep_rtnl_is_held())
         |  ^~~~~~~~~~~~~~~~~~~~~
   net/core/xdp_mprog.h:33:9: note: in expansion of macro 'rcu_dereference_rtnl'
      33 |  return rcu_dereference_rtnl(dev->xdp_state[mode].mprog);
         |         ^~~~~~~~~~~~~~~~~~~~
   In file included from net/core/xdp_mprog.c:10:
>> net/core/xdp_mprog.h:34:1: warning: control reaches end of non-void function [-Wreturn-type]
      34 | }
         | ^


vim +511 include/linux/rcupdate.h

76c8eaafe4f061 Paul E. McKenney        2021-04-21  501  
573d76f7db5ba0 Paul E. McKenney        2026-06-28  502  #define __rcu_access_pointer(p, local, space) context_unsafe( \
ca5ecddfa8fcbd Paul E. McKenney        2010-04-28  503  ({ \
24ba53017e188e Chun-Hung Tseng         2021-09-15  504  	typeof(*p) *local = (typeof(*p) *__force)READ_ONCE(p); \
423a86a610cad1 Joel Fernandes (Google  2018-12-12  505) 	rcu_check_sparse(p, space); \
0381ade2ea82b4 Ricardo Ribalda         2026-09-14  506  	((TYPEOF_NO_ADDRESS_SPACE(*p) __force __kernel *)(local)); \
573d76f7db5ba0 Paul E. McKenney        2026-06-28  507  }) )
24ba53017e188e Chun-Hung Tseng         2021-09-15  508  #define __rcu_dereference_check(p, local, c, space) \
ca5ecddfa8fcbd Paul E. McKenney        2010-04-28  509  ({ \
ac59853c06993a Pranith Kumar           2014-11-13  510  	/* Dependency order vs. p above. */ \
24ba53017e188e Chun-Hung Tseng         2021-09-15 @511  	typeof(*p) *local = (typeof(*p) *__force)READ_ONCE(p); \
f78f5b90c4ffa5 Paul E. McKenney        2015-06-18  512  	RCU_LOCKDEP_WARN(!(c), "suspicious rcu_dereference_check() usage"); \
423a86a610cad1 Joel Fernandes (Google  2018-12-12  513) 	rcu_check_sparse(p, space); \
0381ade2ea82b4 Ricardo Ribalda         2026-09-14  514  	((TYPEOF_NO_ADDRESS_SPACE(*p) __force __kernel *)(local)); \
ca5ecddfa8fcbd Paul E. McKenney        2010-04-28  515  })
24ba53017e188e Chun-Hung Tseng         2021-09-15  516  #define __rcu_dereference_protected(p, local, c, space) \
ca5ecddfa8fcbd Paul E. McKenney        2010-04-28  517  ({ \
f78f5b90c4ffa5 Paul E. McKenney        2015-06-18  518  	RCU_LOCKDEP_WARN(!(c), "suspicious rcu_dereference_protected() usage"); \
423a86a610cad1 Joel Fernandes (Google  2018-12-12  519) 	rcu_check_sparse(p, space); \
0381ade2ea82b4 Ricardo Ribalda         2026-09-14  520  	((TYPEOF_NO_ADDRESS_SPACE(*p) __force __kernel *)(p)); \
ca5ecddfa8fcbd Paul E. McKenney        2010-04-28  521  })
24ba53017e188e Chun-Hung Tseng         2021-09-15  522  #define __rcu_dereference_raw(p, local) \
995f1405610bd8 Paul E. McKenney        2016-07-01  523  ({ \
995f1405610bd8 Paul E. McKenney        2016-07-01  524  	/* Dependency order vs. p above. */ \
24ba53017e188e Chun-Hung Tseng         2021-09-15  525  	typeof(p) local = READ_ONCE(p); \
0381ade2ea82b4 Ricardo Ribalda         2026-09-14  526  	((TYPEOF_NO_ADDRESS_SPACE(*p) __force __kernel *)(local)); \
995f1405610bd8 Paul E. McKenney        2016-07-01  527  })
24ba53017e188e Chun-Hung Tseng         2021-09-15  528  #define rcu_dereference_raw(p) __rcu_dereference_raw(p, __UNIQUE_ID(rcu))
ca5ecddfa8fcbd Paul E. McKenney        2010-04-28  529  

:::::: The code at line 511 was first introduced by commit
:::::: 24ba53017e188e031f9cb8b290286fad52d2af00 rcu: Replace ________p1 and _________p1 with __UNIQUE_ID(rcu)

:::::: TO: Chun-Hung Tseng <henrybear327@gmail.com>
:::::: CC: Paul E. McKenney <paulmck@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

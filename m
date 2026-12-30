Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628234;
	b=qcuUVbLFr8CZH3ELESuBTxsG+icppTDZJcQ+hntH9t01T6J52rxsk03j/kgIDRjSdV8T
	 JY9KQ1hahSw/Q5Xe6IZQU5ouxZlkmfShda9D2m4mxnwkEx9SXjx5L4yrin73E6gGnudrt
	 oW4/a6dQzQYvZlknhHzah+vcPC6DsJJiwUcjhEzO3GU+ZgEYxreKLL3bcjM5G6gdrbIUs
	 WqGGH818kBKSXPWqw3rSU9DZHwRHGkNcjqRIQ6SIgTUuYNlIHpX+V7cRF09SsIlBXBQi8
	 shThC1kTNYY97jpcrllVlNZP229A+HhK4+Vy0zhg/DHc7sJYzJdraTmjR9QQznsvZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=g5JUolQeszjyuUzvd88Y82DfigmnKwTd4GvZDScZNM0=;
	b=1CJOu8ZlUJ5Ny7E9cNBHuTqSrhAxSHCEgHrYi0ap9zE5TAUa4Xqfddy31WNT2igWp6Ra
	 MYeUko8NXaGVa61nbQsgAwIsBoMGohOcOD+uo42JQcr4gv6OaT6OkBMRJLVBT+xIionhD
	 dY5YSJPT6BC2tnlzXKkG9EmX0tzpBkDVjAgJzW29csaIAUDd67L9185up4ofjlJqGVQNd
	 xXpK+qW8v6TppZRpZQ0zLWg2UVk2Un+WjhNdVAVo+Di8GsCSfFcxmdmuih53JMP60tbHI
	 jlQhDykcyibg4tHdP9YNQq6y6SNONuLNO0YEuAhfkU9xQyoHSgNMPu3q8jrcKH8Tp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nHwVInmU;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCF2606A682
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 10:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCF2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nHwVInmU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798628234; x=1830164234;
  h=date:from:to:cc:subject:message-id;
  bh=g5JUolQeszjyuUzvd88Y82DfigmnKwTd4GvZDScZNM0=;
  b=nHwVInmU+5I/V2jvnA2uWu0ojOnyUPhRpyvlNDeU1ZKI6Ho4fJk1pWqX
   MdOudoeoctU1VklRsqdHmp0BE2qoM0BMGX/0bGCl3NzkAb5PVKRIBuhB7
   +KRZ5JWPiECxZS8hLP3QJrtARAvtB1pQfUiP2l5Gf8aDpbe9pA6+/JppU
   +rpsljd3K4MWMnE2fJM/4fNyi9Aw6qDp3POzwDptFvJcEk58OJGWhMd+X
   zai48LCGwWGb4PJAe0vKcmk2rPP7HRPQaI0OvVJEsEHIRF5HX9zKumQoQ
   aZR8zbw4DTte9WhVwZAkGtx7TtkCtmUsrbVnV/APg7astT3kGmHOMazgP
   A==;
X-CSE-ConnectionGUID: /aTKIKFqTJuoxv/LXR2Xag==
X-CSE-MsgGUID: gN3sUNJ7RQaZKirXDc3kVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7152293"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7152293"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 02:57:14 -0800
X-CSE-ConnectionGUID: kiECcORlTuC8EUjdB+i/SQ==
X-CSE-MsgGUID: JMPnuWLBQ8KCO6r4zS6TUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21185353"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 30 Dec 2026 02:57:12 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xirMj-00000000JnA-3qaB;
	Wed, 30 Dec 2026 10:57:09 +0000
Date: Wed, 30 Dec 2026 18:56:50 +0800
From: kernel test robot <lkp@intel.com>
To: Chao Yu <chao@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [chao:bugfix/misc 2/6] include/trace/events/f2fs.h:2738:35:
 error: implicit declaration of function 'get_pages'; did you mean 'get_page'?
Message-ID: <20261230184549.jhmD2QTr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git bugfix/misc
head:   c997a968bbbae7a736cefb029fadbb4292895578
commit: 6f981eb5e8d2005c3e6a17161f9eefb034414bb4 [2/6] f2fs: introduce trace_f2fs_enable_checkpoint()
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261230/20261230184549.jhmD2QTr-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230184549.jhmD2QTr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230184549.jhmD2QTr-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/trace/define_trace.h:132,
                    from include/trace/events/f2fs.h:2761,
                    from fs/f2fs/super.c:42:
   include/trace/events/f2fs.h: In function 'do_trace_event_raw_event_f2fs_enable_checkpoint':
>> include/trace/events/f2fs.h:2738:35: error: implicit declaration of function 'get_pages'; did you mean 'get_page'? [-Wimplicit-function-declaration]
    2738 |                 __entry->meta   = get_pages(sbi, F2FS_DIRTY_META);
         |                                   ^~~~~~~~~
   include/trace/trace_events.h:448:11: note: in definition of macro '__DECLARE_EVENT_CLASS'
     448 |         { assign; }                                                     \
         |           ^~~~~~
   include/trace/trace_events.h:456:23: note: in expansion of macro 'PARAMS'
     456 |                       PARAMS(assign), PARAMS(print))                    \
         |                       ^~~~~~
   include/trace/trace_events.h:41:9: note: in expansion of macro 'DECLARE_EVENT_CLASS'
      41 |         DECLARE_EVENT_CLASS(name,                              \
         |         ^~~~~~~~~~~~~~~~~~~
   include/trace/trace_events.h:45:30: note: in expansion of macro 'PARAMS'
      45 |                              PARAMS(assign),                   \
         |                              ^~~~~~
   include/trace/events/f2fs.h:2718:1: note: in expansion of macro 'TRACE_EVENT'
    2718 | TRACE_EVENT(f2fs_enable_checkpoint,
         | ^~~~~~~~~~~
   include/trace/events/f2fs.h:2735:9: note: in expansion of macro 'TP_fast_assign'
    2735 |         TP_fast_assign(
         |         ^~~~~~~~~~~~~~


vim +2738 include/trace/events/f2fs.h

  2719	
  2720		TP_PROTO(struct f2fs_sb_info *sbi, u16 phase),
  2721	
  2722		TP_ARGS(sbi, phase),
  2723	
  2724		TP_STRUCT__entry(
  2725			__field(dev_t, dev)
  2726			__field(u16, phase)
  2727			__field(long long, meta)
  2728			__field(long long, imeta)
  2729			__field(long long, nodes)
  2730			__field(long long, data)
  2731			__field(long long, dents)
  2732			__field(long long, qdata)
  2733		),
  2734	
  2735		TP_fast_assign(
  2736			__entry->dev	= sbi->sb->s_dev;
  2737			__entry->phase	= phase;
> 2738			__entry->meta	= get_pages(sbi, F2FS_DIRTY_META);
  2739			__entry->imeta	= get_pages(sbi, F2FS_DIRTY_IMETA);
  2740			__entry->nodes	= get_pages(sbi, F2FS_DIRTY_NODES);
  2741			__entry->data	= get_pages(sbi, F2FS_DIRTY_DATA);
  2742			__entry->dents	= get_pages(sbi, F2FS_DIRTY_DENTS);
  2743			__entry->qdata	= get_pages(sbi, F2FS_DIRTY_QDATA);
  2744		),
  2745	
  2746		TP_printk("dev = (%d,%d), phase: %s, meta: %lld, imeta: %lld, "
  2747			"nodes: %lld, data: %lld, dents: %lld, qdata: %lld",
  2748			show_dev(__entry->dev),
  2749			show_enable_cp_phase(__entry->phase),
  2750			__entry->meta,
  2751			__entry->imeta,
  2752			__entry->nodes,
  2753			__entry->data,
  2754			__entry->dents,
  2755			__entry->qdata)
  2756	);
  2757	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

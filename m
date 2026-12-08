Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767148;
	b=zsPQg9QygLJUk/iGzNAnucEKOURZVquhyrON6QV/hjpevs5On2n/CSwDs1wBLrdIubZR
	 jyNl0/g7NIlDg2RGLcCQQn0tmdETTtQZhFGYUeIDG7QQ+inDphNuqg/hixxapybavxd5D
	 llrgCvBWFIvDv9cwXNFq3xPib8DW5lz4nbfuJIJvn5IYOhDn/0BjEkuZruLZxkRYfLE3a
	 e3Gs//UhsqKmtXfup5zo8jG0MMobD53rU7Xi/tezgjh70UHDgWooUtBdKY3GiuSLYitZQ
	 RZEcTw88u4tmsek7u5fLKs+8NfFIH1vVBkLw3QF4dvpWGqv6xEjuwKzatGoBTvl63pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=1CNyyE0gHUlBU0RgEQv6yWxee2D1wua09WzVi5CPcNg=;
	b=nxEDte1I96CFOcLDk2KuMNr2nXsimKfGyNLAA0xvhjmvILFBxoqWSPfnVgkTUjigPxcd
	 TwakCpuIKuNF+etsxMh2H+CzlOr86baydZ10SWuqjadcgmzRBJ/jVYXyRXoAkh1Rfz6HF
	 lhDXbxUtajNVXzXSL9YQl4MIOoeI6XBncbuGWmC/+Lgm2POnh/sSaapdZ4bPqkIQFWqQ9
	 uGTn//iIYGjWDQKx7VF8XD4lJLRtypTe8tbcRXY7bfo8so1X7BQ+aPzCWFQHkTDMLerpS
	 GMqiE/NlOl4jrVqUa0Di0emF0nJmFE/B78hgtmkQB4dPDPMybtnXbOmmbhDNJc15/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIEhyAZD;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A61606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 21:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIEhyAZD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796767148; x=1828303148;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=1CNyyE0gHUlBU0RgEQv6yWxee2D1wua09WzVi5CPcNg=;
  b=gIEhyAZDyXVdhI6oX6+XlVdb3E9TC1ONrCj3xVECeXx13z6fq3Hdupmo
   5mzggcnc464rZPT92WqEW5PDHI4ztWVUzjVpPBbNp6HBESf2x6nt+3jrt
   sqOYsAEXswmjWzpAQ5uwEAyHTfeIPiWQaviOS8nlrlEbaY2+ybkHp2qr4
   Mzj8Kw9p/MSkCygVxYix8H15JWu3uQ/ASN6ixXl1faU/r1VnTr4PRGacL
   dkmUxOyvLYqdZTezBjs1HeDOeW4qyV844mMlMFohLp712EnUu2MtrTHI3
   gRd3ye62Uvfqrp2bASXzhre6P/BXIuK8GKqbACJ7voe22M/EYr3VqZhlb
   w==;
X-CSE-ConnectionGUID: hH3+vM+ITqStyZs32s8rIw==
X-CSE-MsgGUID: 89ErTQO2Q1OKwXKycmrRpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5744939"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5744939"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:59:07 -0800
X-CSE-ConnectionGUID: gxGXixZwQwCRkOaphEJR5w==
X-CSE-MsgGUID: GKptqWPLTJOCvUY+jzPkRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14901603"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 08 Dec 2026 13:59:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb3DD-000000000mX-32C4;
	Tue, 08 Dec 2026 21:59:03 +0000
Date: Tue, 08 Dec 2026 22:58:26 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 21/39]
 ./include/trace/stages/init.h:2:23: warning:
 'str__timekeeping__trace_system_name' defined but not used
Message-ID: <20261208225127.YXdv8yry-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   589895d109b49cfdbab51f7b43557859bb5ba0d0
commit: 0f0efafafb98f8bf23385d6bb500d030c3f294a7 [21/39] tracing/timekeeping: Add tracepoint scaffolding
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261208/20261208225127.YXdv8yry-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208225127.YXdv8yry-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208225127.YXdv8yry-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from ./include/trace/trace_events.h:28,
                    from ./include/trace/define_trace.h:132,
                    from ./include/trace/events/timekeeping.h:13,
                    from kernel/time/timekeeping.c:33:
>> ./include/trace/stages/init.h:2:23: warning: 'str__timekeeping__trace_system_name' defined but not used [-Wunused-const-variable=]
       2 | #define __app__(x, y) str__##x##y
         |                       ^~~~~
   ./include/trace/stages/init.h:3:21: note: in expansion of macro '__app__'
       3 | #define __app(x, y) __app__(x, y)
         |                     ^~~~~~~
   ./include/trace/stages/init.h:5:29: note: in expansion of macro '__app'
       5 | #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
         |                             ^~~~~
   ./include/trace/stages/init.h:8:27: note: in expansion of macro 'TRACE_SYSTEM_STRING'
       8 |         static const char TRACE_SYSTEM_STRING[] =       \
         |                           ^~~~~~~~~~~~~~~~~~~
   ./include/trace/stages/init.h:11:1: note: in expansion of macro 'TRACE_MAKE_SYSTEM_STR'
      11 | TRACE_MAKE_SYSTEM_STR();
         | ^~~~~~~~~~~~~~~~~~~~~


vim +/str__timekeeping__trace_system_name +2 ./include/trace/stages/init.h

af6b9668e85ffd1 Steven Rostedt (Google  2022-03-03 @2) #define __app__(x, y) str__##x##y
af6b9668e85ffd1 Steven Rostedt (Google  2022-03-03  3) #define __app(x, y) __app__(x, y)
af6b9668e85ffd1 Steven Rostedt (Google  2022-03-03  4) 

:::::: The code at line 2 was first introduced by commit
:::::: af6b9668e85ffd1502aada8036ccbf4dbd481708 tracing: Move the defines to create TRACE_EVENTS into their own files

:::::: TO: Steven Rostedt (Google) <rostedt@goodmis.org>
:::::: CC: Steven Rostedt (Google) <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

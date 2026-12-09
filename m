Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796676;
	b=UtSNwwkZyp72ROSMEZKsadRUjIfRn9kRyXOH/t7e/wRZGzU2iY4kb6X6OgFD24kFSM34
	 COo7YrxDJwV0JHUGbOksb6rKES4HyN3X1H559pM1B2nR/swgRjemHJYy/Ow7smd+dk9TA
	 zgjvvT2GLBxL25r/Gi8SUIXG7rW9UM48GPwqOlla2Wx0XEp3eQAvlCCJFEDwbZpsC+pe7
	 4VvTbXVfw6fuR6yjAHVqabrnFlUGt1fTgTXXH10QBdp9YjNbaybzy6/zW32kkq+TPOdWC
	 65al7zI/WUdLnaW97TVUme92rfeOmgNQBIpGDaYQ97cja7vuqy4A4LS3CaeSeTjl5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=h7Z78kPoO9bGE5Vy+ZItCxjqKkF0cIzWdRIGMmMeyjk=;
	b=W2WZtp7xn42TgJZ2QJ1W5+IMborJgGUdm9T19LOaKS/kNskVUoIR7cLZ1QVU8dCGOhYk
	 UgxFGNy7m5kwlO3/7zomOmh5TgYbSgMGwsVuvsDhfuRWYumFXr8JaXieO/q7dDCou/MOT
	 mH5PUAVEdI1WGKCBBNhc5XFjS1RHQzvc4arrgVkRevkIUCXtWVWhGs1pFeqRAmipR+Jpd
	 jQ2cJinx9q9896mROdowtDdCOp8s/KHJyZ01I5IcuFdHbFR9yY40SrNwLZOAhbsF8I/EK
	 NwVI+Vp9chZbpPIEuoXrxPM/ox23uqsrIpFCZ6ns3ICjkO5wf72bja9Phu3XUowj6/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IIy+7+IL;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C805606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 06:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C805606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IIy+7+IL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796676; x=1828332676;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=h7Z78kPoO9bGE5Vy+ZItCxjqKkF0cIzWdRIGMmMeyjk=;
  b=IIy+7+ILpuEMUK1JEZswA2kqYW8DG/JKuBnMl/B5OrS79xG9Nu7wKx5a
   NNiE3ZVlCk+fYcGGJgMSEKGQ/Rl3q400JGbfSzS0emR47g/TirND0mb8C
   SNEYdSG/LVBhg/iwwj+jDjLFByV8OuaaJWKov5Sx6TG8cNUlbJCrDAcJN
   hw+I6wXs6LMFnSxgrC34tnAhDt4+CLEvuFlUkdudoIhBx33JeC1/SpZB7
   yGuOm3t7IVmOTaI2o1rgbo3Wj6RAHOiXpeC5ctR3a5O25rbyEFYpOl9DI
   3VXgqeR6aISV/EnC2pBHakwn4T2LK277QEHhe6UZMxXBGqtTlO+nh+uAh
   g==;
X-CSE-ConnectionGUID: EFgwIz1xRjS+Zcj3JZYKHg==
X-CSE-MsgGUID: PCi6OLRVSnWn01i9YL0frA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5610290"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5610290"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:11:05 -0800
X-CSE-ConnectionGUID: urG7HlHTT+q7PLtCWOf7AQ==
X-CSE-MsgGUID: PoCuL6CMT2ib7cPQO5UZxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14959900"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 08 Dec 2026 22:11:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbAtI-0000000025L-2YJN;
	Wed, 09 Dec 2026 06:11:00 +0000
Date: Wed, 9 Dec 2026 14:10:28 +0800
From: kernel test robot <lkp@intel.com>
To: Vincent Donnefort <vdonnefort@google.com>, rostedt@goodmis.org,
	mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, mathieu.desnoyers@efficios.com,
	kernel-team@android.com, linux-kernel@vger.kernel.org,
	leitao@debian.org, Vincent Donnefort <vdonnefort@google.com>
Subject: Re: [PATCH v2 2/2] rv: Add rb_head tracing monitor
Message-ID: <20261209140231.8CZpEHiw-lkp@intel.com>
References: <20261208154602.828769-3-vdonnefort@google.com>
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
Content-Disposition: inline
In-Reply-To: <20261208154602.828769-3-vdonnefort@google.com>

Hi Vincent,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Vincent-Donnefort/ring-buffer-Let-the-reader-spin-on-head-page-update/20261208-154601
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261208154602.828769-3-vdonnefort%40google.com
patch subject: [PATCH v2 2/2] rv: Add rb_head tracing monitor
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261209/20261209140231.8CZpEHiw-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209140231.8CZpEHiw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209140231.8CZpEHiw-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/trace/trace_events.h:28,
                    from include/trace/define_trace.h:132,
                    from include/trace/events/ring_buffer.h:21,
                    from kernel/trace/ring_buffer.c:43:
>> include/trace/stages/init.h:2:23: warning: 'str__ring_buffer__trace_system_name' defined but not used [-Wunused-const-variable=]
       2 | #define __app__(x, y) str__##x##y
         |                       ^~~~~
   include/trace/stages/init.h:3:21: note: in expansion of macro '__app__'
       3 | #define __app(x, y) __app__(x, y)
         |                     ^~~~~~~
   include/trace/stages/init.h:5:29: note: in expansion of macro '__app'
       5 | #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
         |                             ^~~~~
   include/trace/stages/init.h:8:27: note: in expansion of macro 'TRACE_SYSTEM_STRING'
       8 |         static const char TRACE_SYSTEM_STRING[] =       \
         |                           ^~~~~~~~~~~~~~~~~~~
   include/trace/stages/init.h:11:1: note: in expansion of macro 'TRACE_MAKE_SYSTEM_STR'
      11 | TRACE_MAKE_SYSTEM_STR();
         | ^~~~~~~~~~~~~~~~~~~~~


vim +/str__ring_buffer__trace_system_name +2 include/trace/stages/init.h

af6b9668e85ffd1 Steven Rostedt (Google  2022-03-03 @2) #define __app__(x, y) str__##x##y
af6b9668e85ffd1 Steven Rostedt (Google  2022-03-03  3) #define __app(x, y) __app__(x, y)
af6b9668e85ffd1 Steven Rostedt (Google  2022-03-03  4) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

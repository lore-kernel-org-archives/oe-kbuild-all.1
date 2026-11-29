Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954901;
	b=RgxcDRgMwIIxg8F2VS3dXSTYQV5a4z2F5uLr7sBWvJHJbuwJDNHe7Bbd9+RITXT8Vrxk
	 VFKCO10sbgmC1+dXvRyULGAqiAFgUiPyi/P9BwdwI747CbUk0u0EDa2Mh5JtZpsEjYTT6
	 rj3FP1J4TLaPR4oAOCb2/RjJ26AsIrYVv04dd/4SREtxetmA2VMaCIM34O41uhkXsNuJi
	 bl3NfsmibdS5G+sOALym8fD9xF1DWjCwkvqoIYCn411+KFFNuawCPKpp2gA571Z6jKujV
	 zbIHw+6OH+Y46T5kUHA8omUd3DsGsSXMTzqkG4Z68gTIi/6rzZ2ArQKxixF+APGDXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954901;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aFRPh9RLhC1ZHXFIIqJ+gDain7shCnSMagwVE8LlEog=;
	b=p8dtB+6QRPjSjynzGF1MIshX0BD4659Pa76J08ZMaVEyFcPEm6cqYVqMHQ21jmiOAzLQ
	 5VUJbiW/ENAWr3yiDBJ+HRPq/blVI6SZ/sVt9AjDYhcsb9MJ1QYQFllqOxUQMERYFlCJ5
	 JoJPOBLugXbs3j7YnYW93SqRWU2JM6G9Xf3itiwpOUO7g0ex01zjpx4OZP4Av05TWT2Ud
	 yYcWlBXQKjVovQnCm0SRJiBAD/aLLaN0L5zbFW3YyhnUfh7iyABARNqcwpzij5LVgtsHL
	 mSn8Jl0hf/qjgfhLeJ//J39QAQqE0XBPO6zfwssXaB5wBgluyF2Hnz89jXx9a9Re+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVfE2muF;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1AE606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 12:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1AE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVfE2muF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795954900; x=1827490900;
  h=date:from:to:cc:subject:message-id;
  bh=eNeWoYonrqNnKc46vcjST0v/phU1DU5BmjvGH5idR6o=;
  b=LVfE2muFaHMdbBXdvE+7+gBLjbKuiwO3Xu8ypM9FS+tMhDnnDWdfNbS0
   pCg+Pz9sBDgxEqfa1ZnD9rF8bZpSul2HhzR4/NcK17SSdvHYpHzZoE3h5
   f2qjNnO8+cwOWa/VKWCdKMCQtMLvuAnQvbyn7yJKxxhHgyOzWUAQtmPMe
   rTm2E96ZwHvcmrY5flzaJQKKRF6U+soy3/2Q+UC4XAPAy0StzhXnSJLec
   H+0eV5ydvjyeCUertEUpVIglXL9J2ZWzzzQWZffAoW1THz30XWztsJLyk
   5fQWEEkM7bbz7swTRQfELgH0PAvROeFQ1ZSKpdSHp2w0xjuXv1bfJq1if
   Q==;
X-CSE-ConnectionGUID: b359CJ+hTv2pbbyR/O0c+Q==
X-CSE-MsgGUID: pRI17bL7R9un0ihKgupAmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4791358"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4791358"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 04:21:39 -0800
X-CSE-ConnectionGUID: T/TacH/LT2Ol8Aj7Jkh3ag==
X-CSE-MsgGUID: LEp2QiZATpe1vogYI4Vhtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12851076"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 29 Nov 2026 04:21:38 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXduR-00000001YuF-2mg4;
	Sun, 29 Nov 2026 12:21:35 +0000
Date: Sun, 29 Nov 2026 20:20:40 +0800
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android12-5.10 1/1]
 include/trace/trace_events.h:27:23: warning: 'str__fpsimd__trace_system_name'
 defined but not used
Message-ID: <20261129201240.gJ6fW2Aa-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Wooyeon,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android12-5.10
head:   4c7c54d5282535632ad82a459d9a58e130a0452c
commit: 74555f39924dc4c173b4bec9bd015acfeb895e68 [1/1] ANDROID: vendor_hooks: FPSIMD save/restore by using vendor_hooks
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261129/20261129201240.gJ6fW2Aa-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129201240.gJ6fW2Aa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129201240.gJ6fW2Aa-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/trace/define_trace.h:102,
                    from include/trace/hooks/fpsimd.h:26,
                    from drivers/android/vendor_hooks.c:12:
>> include/trace/trace_events.h:27:23: warning: 'str__fpsimd__trace_system_name' defined but not used [-Wunused-const-variable=]
      27 | #define __app__(x, y) str__##x##y
         |                       ^~~~~
   include/trace/trace_events.h:28:21: note: in expansion of macro '__app__'
      28 | #define __app(x, y) __app__(x, y)
         |                     ^~~~~~~
   include/trace/trace_events.h:30:29: note: in expansion of macro '__app'
      30 | #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
         |                             ^~~~~
   include/trace/trace_events.h:33:27: note: in expansion of macro 'TRACE_SYSTEM_STRING'
      33 |         static const char TRACE_SYSTEM_STRING[] =       \
         |                           ^~~~~~~~~~~~~~~~~~~
   include/trace/trace_events.h:36:1: note: in expansion of macro 'TRACE_MAKE_SYSTEM_STR'
      36 | TRACE_MAKE_SYSTEM_STR();
         | ^~~~~~~~~~~~~~~~~~~~~
   In file included from include/trace/define_trace.h:102,
                    from include/trace/hooks/sched.h:23,
                    from drivers/android/vendor_hooks.c:11:
   include/trace/trace_events.h:27:23: warning: 'str__sched__trace_system_name' defined but not used [-Wunused-const-variable=]
      27 | #define __app__(x, y) str__##x##y
         |                       ^~~~~
   include/trace/trace_events.h:28:21: note: in expansion of macro '__app__'
      28 | #define __app(x, y) __app__(x, y)
         |                     ^~~~~~~
   include/trace/trace_events.h:30:29: note: in expansion of macro '__app'
      30 | #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
         |                             ^~~~~
   include/trace/trace_events.h:33:27: note: in expansion of macro 'TRACE_SYSTEM_STRING'
      33 |         static const char TRACE_SYSTEM_STRING[] =       \
         |                           ^~~~~~~~~~~~~~~~~~~
   include/trace/trace_events.h:36:1: note: in expansion of macro 'TRACE_MAKE_SYSTEM_STR'
      36 | TRACE_MAKE_SYSTEM_STR();
         | ^~~~~~~~~~~~~~~~~~~~~


vim +/str__fpsimd__trace_system_name +27 include/trace/trace_events.h

acd388fd3af350a include/trace/ftrace.h Steven Rostedt (Red Hat  2015-03-31  26) 
acd388fd3af350a include/trace/ftrace.h Steven Rostedt (Red Hat  2015-03-31 @27) #define __app__(x, y) str__##x##y
acd388fd3af350a include/trace/ftrace.h Steven Rostedt (Red Hat  2015-03-31  28) #define __app(x, y) __app__(x, y)
acd388fd3af350a include/trace/ftrace.h Steven Rostedt (Red Hat  2015-03-31  29) 

:::::: The code at line 27 was first introduced by commit
:::::: acd388fd3af350ab24c6ab6f19b83fc4a4f3aa60 tracing: Give system name a pointer

:::::: TO: Steven Rostedt (Red Hat) <rostedt@goodmis.org>
:::::: CC: Steven Rostedt <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

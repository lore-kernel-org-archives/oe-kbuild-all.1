Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254947;
	b=qYANUW3ASIVC2urjHNVlihiG/yNmP62pv2JWEvLRXmFeqFDqrhYvUsYnsbY4KVNJfHmo
	 GzqIwHTeZW6ElDu5s+qVeu7QVUjQIGr7m6Sm7udVJJYLDyzhHTJhIlVgdWm3zO3PoW+fV
	 Nr/TlmXbVDvKtf3unoQJ9OYp3GHaoR5NUpeQbU0jTykZCnBmzw+rM2KN4hG0yiZVqE8AX
	 T9mFfzmqsRQsK+B8xCHp/x6fdqi5G148LN13+gaOVB0vE03avommClwNcGHZGaNfU3ND0
	 U3P4xt35bAQcOtVAesx/jNTXk4OAN/f5C7yDWStcz+cF/hy2JMQh9DgYNtoibKS+YLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oje3SiY+asZ6LVyF9HXKko8xJuH/HBURnWoLZxBv3mU=;
	b=4uEMX7ihfudCA9Jg9JJAU0bAGV13pLGKSQLnp2GM1TG+VHzBc0GkLjSm0WJg6gZrMY2s
	 fp1JRCw+Oq0kHAnH8UJSamYBkDSYRQDzLAj8S1rOfr8Ygr3bOxiQ0YnFtCPhzoAZm7XBn
	 khfcn+usXbUnyCpPDRQIy1I9pXZfHnVIEh9JfIciUYTtiwWvQxpFnA7+OYuqs13SW2rb6
	 /iOGyGJAljfRX6T4DS6FjFJcQF+4pQPJ/rRReY3Knh3A8MkCCPnEuq+qQ1nS3Lfzw+lNp
	 Yg9TVzhyyJvAszfaJPCVSBX4C1klItFF2j7GDAM/QDXTrAESKp5pji1fQ3vTVT70IMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Gic/Q/U3";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B96606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 13:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gic/Q/U3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797254947; x=1828790947;
  h=date:from:to:cc:subject:message-id;
  bh=oje3SiY+asZ6LVyF9HXKko8xJuH/HBURnWoLZxBv3mU=;
  b=Gic/Q/U3wa/Zvx9cVusYiJDDMuSQvY7+dSrTKndHgvbNS1YwG+jcboHY
   k75oqW0tsHwxF4KxZnzjuuN5mcK3b9z5mxhMYMpfzsWTDGlOdC31ShErH
   9ykHZR9zq9CNjARl1o3e2Zq4TjGBsoBOBcosedhqhJGZ80FBClz2c1a3G
   2MRvev0lFXeWMPw39MEKmUjLqi+kTg/smg5frKxdAwSVxSDygGAeyswdB
   TLPrtDFZRYA1gtL+/hT7XBaPqvW0fPdWGfXF3CASduC+hae12QVCTAys9
   dq0VmsbWwZKor5tWSUpBGux2flCFjPqvvDZQ07HkoTM1xHN+SHPdAvx7P
   w==;
X-CSE-ConnectionGUID: +2BQ1IsETrGHUIUa2xl3gA==
X-CSE-MsgGUID: vIlwj0vrTN6930VQGMfj+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6250178"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6250178"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:29:06 -0800
X-CSE-ConnectionGUID: nP5g5etTRoagRfz0V4nOcA==
X-CSE-MsgGUID: 9Ev4A1iLTLO0CoxT23eAvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16842427"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 14 Dec 2026 05:29:05 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd66x-000000002sn-0IG5;
	Mon, 14 Dec 2026 13:29:03 +0000
Date: Mon, 14 Dec 2026 14:28:30 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 28/30]
 kernel/smpboot.c:237:22: warning: variable 'smpboot_catalogue_generation' set
 but not used
Message-ID: <20261214142701.0OyYPZTx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 32957f9dbbbff755432c66befbee282fc9ed9d5d [28/30] cpu/hotplug: share launch and speculative preparation between online CPUs
config: powerpc-allyesconfig (https://download.01.org/0day-ci/archive/20261214/20261214142701.0OyYPZTx-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214142701.0OyYPZTx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214142701.0OyYPZTx-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/smpboot.c:427:41: error: call to undeclared function 'task_pid_nr'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     427 |         boot_kthread_mark(key, BKT_PARK_BEGIN, task_pid_nr(tsk), 0);
         |                                                ^
   kernel/smpboot.c:546:52: error: call to undeclared function 'task_pid_nr'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     546 |                 trace_cpuhp_kthread_take(cpu, BKT_SMPBOOT, slot, task_pid_nr(tsk));
         |                                                                  ^
>> kernel/smpboot.c:237:22: warning: variable 'smpboot_catalogue_generation' set but not used [-Wunused-but-set-global]
     237 | static unsigned long smpboot_catalogue_generation;
         |                      ^
   1 warning and 2 errors generated.


vim +/smpboot_catalogue_generation +237 kernel/smpboot.c

   234	
   235	static LIST_HEAD(hotplug_threads);
   236	static DEFINE_MUTEX(smpboot_threads_lock);
 > 237	static unsigned long smpboot_catalogue_generation;
   238	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

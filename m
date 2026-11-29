Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928960;
	b=vc5/h/tQOt6XqvDxWJwmT1t8mLHXvmSKnP5E3CO9v1YDU3MClaSp0FzfeDGdI/iAOlpy
	 uypqslmHKGI+xtufbBSVSnhjXxZBMA8GR4nU+xVuCGyCn8Yc35hY8U0K1iTtZb7HZfWLL
	 t8jrPYfuqEBTlOeje8oIqy0g4jTNp9d1kMTOPjmyzeoAptKyYb8JKNTnfOWOX08ke9Ob8
	 Dphf/ZqiRmzPY1iTN8DsPSkCvW1aTs2zOFH0VRdxglsA+Vvl/j9IcyIBj7uv8INf73kW+
	 a8wYdoMg1glSZe2fRBjDfP9h0Ql/qM2+kLaFKfK9fRtEyJr73+ruc8rWjCh8v6qRBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TNw62RrR+PXTQ6m3mmbTFs1PGzeXZQO3DbNLUqEhKvM=;
	b=nQ6gRA7ic7skn7LShYtrhUhqDZmsOwIAL+HfU4wsjPd9/T5SN915hI2AKIp0XN8PWxZm
	 S+iltn4h+43RjOybqqX0OxUG+QBBAkXSMRFBinm1LMndXgnIHjFLMqFulvRy+5O0RX3QT
	 3r5o9v6hyaCgC2IAjJy/9f12VPzmVbV7L07bLTVbJGFFLs3wLFIN3tk6WNWphX4PvB95o
	 hfcdb9+MHijiJkAYvV3epc+8jUfzxB0+XsRNpwHIpnHu2Xfu36jFc51aoqzqD+MuocdJw
	 JUKFCPBpfBIhFz9DPVjHJtOiTup2krv7knzvD6wUejKB5IDOdkdXuMgOYXGlvZEDLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="J+nHw/C5";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58464606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 05:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58464606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+nHw/C5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795928959; x=1827464959;
  h=date:from:to:cc:subject:message-id;
  bh=rlJokdkKGoazwrJISsKhk2o82kS8M9tHWIdxh6Un/MY=;
  b=J+nHw/C5oHbaI2Os4eFzE5k3a/5DExDsuoQBm3ZryFXekmGrn5H4daI+
   jAnUD4U0khIeXpBG2R/ZezR5VyIsDnye60vaGsCMmcs4iNAiGI4UzCTOm
   X8bDKztm4YO3YKaHxdkfF5SHS5KULJkrUf++om2hw8d0bNxa15Ufbzopw
   HNKsdSBspKmY9xWq/j3OZ9jiMDdoUkyF7GVRi2Y5Y9G10d7jdb2/Cq2sy
   Oza6LHrKz9E4OR4wQ2JeAQB+KBGBpyZSE1miZagWHBNrEfuWm/9qsrvxC
   pXYtIdXI7mR3sOZYMms/UXejwW00qM3LRmjiAjpAfBkZVtFu/qU5KcSmk
   w==;
X-CSE-ConnectionGUID: c+9LudDkTImEKcg6tuYqRg==
X-CSE-MsgGUID: xs52a0auTVC6K1dsNe85tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4687002"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4687002"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 21:09:18 -0800
X-CSE-ConnectionGUID: 2FjLXuWxSou059vsO/r0LQ==
X-CSE-MsgGUID: DNAic+eyTvSUb4fYW2vN5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="14690221"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 28 Nov 2026 21:09:17 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXXA2-00000001YRB-3eWI;
	Sun, 29 Nov 2026 05:09:14 +0000
Date: Sun, 29 Nov 2026 13:08:19 +0800
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android12-kiwi-5.10 332/332]
 arch/x86/kernel/traps.c:176:46: warning: format specifies type 'unsigned
 long' but the argument has type 'void *'
Message-ID: <20261129130032.IhTWLkwh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Idan,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   0453373a7fdf03ac0f4bdc1c4830bd9ece442f09
commit: e4f1f4c9a6f6bdc4ed2f2d6d05fe5cd78af07bdf [332/332] ANDROID: Add kiwi_fault_logging kernel parameter
config: x86_64-allnoconfig (https://download.01.org/0day-ci/archive/20261129/20261129130032.IhTWLkwh-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 04597ff5c4eda9d66da39a536aa26a7bab2fb2dd)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129130032.IhTWLkwh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129130032.IhTWLkwh-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/x86/kernel/traps.c:176:46: warning: format specifies type 'unsigned long' but the argument has type 'void *' [-Wformat]
     175 |             printk(KERN_ALERT "%s[%d]: do_error_trap for %s at %lx trapnr %lx signr %lx sicode %lx ip %px sp %px error %lx",
         |                                                                ~~~
     176 |                         current->comm, task_pid_nr(current), str, addr, trapnr, signr,
         |                                                                   ^~~~
>> arch/x86/kernel/traps.c:176:60: warning: format specifies type 'unsigned long' but the argument has type 'int' [-Wformat]
     175 |             printk(KERN_ALERT "%s[%d]: do_error_trap for %s at %lx trapnr %lx signr %lx sicode %lx ip %px sp %px error %lx",
         |                                                                                     ~~~
         |                                                                                     %x
     176 |                         current->comm, task_pid_nr(current), str, addr, trapnr, signr,
         |                                                                                 ^~~~~
   arch/x86/kernel/traps.c:177:4: warning: format specifies type 'unsigned long' but the argument has type 'int' [-Wformat]
     175 |             printk(KERN_ALERT "%s[%d]: do_error_trap for %s at %lx trapnr %lx signr %lx sicode %lx ip %px sp %px error %lx",
         |                                                                                                ~~~
         |                                                                                                %x
     176 |                         current->comm, task_pid_nr(current), str, addr, trapnr, signr,
     177 |                         sicode, (void *)regs->ip, (void *)regs->sp, error_code);
         |                         ^~~~~~
   3 warnings generated.


vim +176 arch/x86/kernel/traps.c

   170	
   171	static void do_error_trap(struct pt_regs *regs, long error_code, char *str,
   172		unsigned long trapnr, int signr, int sicode, void __user *addr)
   173	{
   174		if (unlikely(kiwi_fault_logging)) {
   175		    printk(KERN_ALERT "%s[%d]: do_error_trap for %s at %lx trapnr %lx signr %lx sicode %lx ip %px sp %px error %lx",
 > 176				current->comm, task_pid_nr(current), str, addr, trapnr, signr,
   177				sicode, (void *)regs->ip, (void *)regs->sp, error_code);
   178		}
   179		RCU_LOCKDEP_WARN(!rcu_is_watching(), "entry code didn't wake RCU");
   180	
   181		if (notify_die(DIE_TRAP, str, regs, error_code, trapnr, signr) !=
   182				NOTIFY_STOP) {
   183			cond_local_irq_enable(regs);
   184			do_trap(trapnr, signr, str, regs, error_code, sicode, addr);
   185			cond_local_irq_disable(regs);
   186		}
   187	}
   188	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

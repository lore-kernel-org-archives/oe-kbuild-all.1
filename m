Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254894;
	b=Fw/VV1bTCHP/ciYTnxnaHrKNj49i7jWPZHXGCZxiH123IW8X6K6jfpQkf25WJhCf653H
	 moq4ABOaegns6hJj9YnjqPUTGXGzdf02hadQ91vy4+JsmApyDXYVMttfUNIf5IiNuSvYD
	 Dgf0JK0lZei3/jg8n4SjdJSefQVrN9zz2Mhq/jR0/IPYjcE3dLSZA20uKfmPi8ioEW7p3
	 GZkV37A6MAkQ+S2P9iPE/J5dJqx3WFLo+3ezYPFzf4Zq9BKoKcCPJr2YlI2rJLQahXKwi
	 skdslwUj5iqqSv8AHt4sXh0wlYFWhkvBvne4OUcDKXiLGCYcXLw3t3RHSGDexl84Jvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254894;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZUTEbXEE6iYnqRq7gCsE9TytlLgsaZCtYMErorK1Q3o=;
	b=hPeGE8LIX1I1DaogMsY2kjn6+Iz5wwgC/9USbWpaUmPlhwGJpe/aDv/RCXay85w030U1
	 EyNSTEvTIsbgNZlh6Jl+nfGZMSFH/RbmNraL0wRLm97onHCopvVrGvxZJsiTLIrFvA1ND
	 YmLTiQld/IeV1KwdQOzJgAhm900h1idtlHF5hwlBCB0VOkhL212PJAmfLGfHeU5z5fXFP
	 8wA8vYNiVZHQ0gcGzjjFLkHkYonx56DF6Zgl90mddnKgU9Pp2KpbD/PXu6w3g9iCeIOw3
	 +FshJ5kjj/L6myg7RXzBl0ut6f/pPnCvjnEnDtUyG2YD0UoDwfaikdNPe8+ahADQ8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TuHgKrKH;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB75606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 23:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TuHgKrKH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796254894; x=1827790894;
  h=date:from:to:cc:subject:message-id;
  bh=ZUTEbXEE6iYnqRq7gCsE9TytlLgsaZCtYMErorK1Q3o=;
  b=TuHgKrKHket5QrvQLvcCHDc86Ws/Q6wMUEYom7tnGd5Fb0olDmihU0o0
   JaYsiDLNRUzDCunAxYfleGHwQrSOEMZyonzmXVhY+SgaHGJBCj4kTaX70
   GwvqzEeACnaHH25YRyvHix8A/tKse/hl13wXfNfjn4e4mG1ACqs5pbanp
   7zdYOX9ZNC/IiOvvCdJF1eTmdiez7c2XB6ew1CzSalrbhRjzkJA0qmlGd
   bY/Ony0hMJYTosrKhu/ZEL4CnQLEqVFk1CO8TCv4gvU+ZiFHLOQPTaVPC
   0QmnxcSitzhgVTGa6F1NZGbH5YS1I9obsdXCV2mWVjPvngOyqusMP8nGU
   Q==;
X-CSE-ConnectionGUID: eZIpAknIQzGAwfURNGMl+w==
X-CSE-MsgGUID: f9TVAQtBTySaOHf/+Urgkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5204272"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5204272"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:41:34 -0800
X-CSE-ConnectionGUID: xmrzYD3fSSK2DTEeSGC3oQ==
X-CSE-MsgGUID: JUzAVSwxSp65STuAfhFupQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13485622"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Dec 2026 15:41:32 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYtx3-000000003IE-3FLN;
	Wed, 02 Dec 2026 23:41:29 +0000
Date: Thu, 03 Dec 2026 00:41:21 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:single-pass-kallsyms 8/8] arm-linux-gnueabi-ld:
 warning: orphan section `.kallsyms_exit_offsets.exit.text' from `vmlinux.o'
 being placed in section `.kallsyms_exit_offsets.exit.text'
Message-ID: <20261203003941.i6x21HnU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   d44ac1c961133ee48e858699c94d13fbee643b76
commit: d44ac1c961133ee48e858699c94d13fbee643b76 [8/8] kallsyms: Generate the tables from vmlinux.o
config: arm-randconfig-2001-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203003941.i6x21HnU-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203003941.i6x21HnU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203003941.i6x21HnU-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arm-linux-gnueabi-ld: warning: orphan section `.kallsyms_exit_offsets.exit.text' from `vmlinux.o' being placed in section `.kallsyms_exit_offsets.exit.text'
>> arm-linux-gnueabi-ld: warning: orphan section `.kallsyms_exit_names.exit.text' from `vmlinux.o' being placed in section `.kallsyms_exit_names.exit.text'
>> arm-linux-gnueabi-ld: warning: orphan section `.kallsyms_exit_offsets.text.exit' from `vmlinux.o' being placed in section `.kallsyms_exit_offsets.text.exit'
>> arm-linux-gnueabi-ld: warning: orphan section `.kallsyms_exit_names.text.exit' from `vmlinux.o' being placed in section `.kallsyms_exit_names.text.exit'
   vmlinux.o: in function `__fortify_strlen':
   include/linux/fortify-string.h:218:(.text+0x406): relocation truncated to fit: R_ARM_THM_CALL against symbol `strlen' defined in .text section in vmlinux.o
   vmlinux.o: in function `class_preempt_notrace_destructor':
   include/linux/preempt.h:497:(.text+0x562): relocation truncated to fit: R_ARM_THM_JUMP24 against symbol `preempt_schedule_notrace' defined in .sched.text section in vmlinux.o
   include/linux/preempt.h:497:(.text+0x6d8): relocation truncated to fit: R_ARM_THM_CALL against symbol `preempt_schedule_notrace' defined in .sched.text section in vmlinux.o
   include/linux/preempt.h:497:(.text+0x886): relocation truncated to fit: R_ARM_THM_CALL against symbol `preempt_schedule_notrace' defined in .sched.text section in vmlinux.o
   vmlinux.o: in function `calibrate_delay_direct':
   init/calibrate.c:50:(.text+0xc64): relocation truncated to fit: R_ARM_THM_CALL against symbol `delay_read_timer' defined in .text section in vmlinux.o
   init/calibrate.c:74:(.text+0xcbe): relocation truncated to fit: R_ARM_THM_CALL against symbol `delay_read_timer' defined in .text section in vmlinux.o
   init/calibrate.c:80:(.text+0xcf4): relocation truncated to fit: R_ARM_THM_CALL against symbol `delay_read_timer' defined in .text section in vmlinux.o
   init/calibrate.c:78:(.text+0xd40): relocation truncated to fit: R_ARM_THM_CALL against symbol `delay_read_timer' defined in .text section in vmlinux.o
   init/calibrate.c:87:(.text+0xd72): relocation truncated to fit: R_ARM_THM_CALL against symbol `delay_read_timer' defined in .text section in vmlinux.o
   init/calibrate.c:89:(.text+0xda8): relocation truncated to fit: R_ARM_THM_CALL against symbol `delay_read_timer' defined in .text section in vmlinux.o
   init/calibrate.c:109:(.text+0xe24): additional relocation overflows omitted from the output

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

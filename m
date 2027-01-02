Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884131;
	b=UrlkAQeHNGuIy+KxEbnihj/6/RBOix9cTg6ML0TgFolm7PYVxPbYKX7R5Vqo/HQwFY91
	 HFH8tob8rN7im+8ZeKW8zRPI0MoMpZNDQkMP7yxol3jn/W85IU1x8FNonUzi6jVvJ8uKR
	 Nue1wIkziXr+s00Wsjpvk/pJm5AMS/cDN+8MOdp4chjqOSBMoA4sIK0+clU30g7I1TwVL
	 pcLsaeNZghEBPaC06VSr/Ktot6vOZ7KD2ZyISb3+5s3wkaqv4nujUeutSW7qnUWEoIwva
	 Hw4tm1LerXqiGjektns+vJ8HsLQ8NvQ3qvQ2Iwd23cmTK4ZL3Y0HUM+oXiAcTu9uldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jy9lQ//0bznsBCmkdDYoSJxOof1CNa2mFKfei8U/vYY=;
	b=qPhVzCV3jKD6o+6nPJayz6oepaFFDlw7VjmMzE7uN3dC4KCyc91VitjLT/dKNlzdHX+2
	 V3xxQ9CjF1pouJ/E3PCcZpy4cSqShUUHj9namPIbdQ1jv3y4kSijDZOUK13Rt5ylM0WnN
	 +n8m1hN9llqBQE/wiTl0T3bcfmZWhmxmjwN+gtaK13DwZTa/Q8Rop3g/QxT2ep/pyjHMq
	 s/o/nxHIs3OLKA4uXbiRlOjcLk+KPJ/KtsY6u7hecTA9+4BRPO5VkxVMyT9mDjeMRomY5
	 rHH88YqCWgZeA6LAy6qHMFtqaTr6xN3QQK714jvOsxOvbg5mOFa+xIKzGCulSvhaHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WSSPwuBC;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F95606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 10:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WSSPwuBC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798884130; x=1830420130;
  h=date:from:to:cc:subject:message-id;
  bh=53WmS13d+27Zd5yOiYGlR5gMFbnxWfxMQVmeAXU7brY=;
  b=WSSPwuBCKYBsEEJros//osCMehaE9w/pWVr+MF3Y+s3MnZ+qk8Wo6roO
   G9oBraXfkXPN9D2j+TheQurdtcuvwN1Dy9XxtjuM9Axsf1jB3ujE+n0jS
   KreaHMOYbZ8fQS+bpGC7dq1IheeI1kvMSZOrm1sYXeCtDwoVg+XYdFSv9
   xNl4z1oTaDBI6mrXxKTzh9BFey3C+0GU+t8sYVwiiqK9dEYlh8DWRRFUH
   2jLaQHGmhQ8tooAOV2E07Ks9ijzXywEOr+ZUw04cA7vIR2V9s89ZAqfMo
   1ri1yBklsJtrvppGrZvSA55z7TfNtXJGKu3KiWPj03S73+Dz1Oj2U8HGn
   g==;
X-CSE-ConnectionGUID: GujnqdD7TVK+aeWYueTb4A==
X-CSE-MsgGUID: MVzoukyITRSwywU1Z9Vp4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1356926"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="1356926"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:02:09 -0800
X-CSE-ConnectionGUID: VSG89kT4TQOBTCpGo+YENg==
X-CSE-MsgGUID: jYsYvmynT/W/ylKkQhoh2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="22841349"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 02 Jan 2027 02:02:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjvw5-000000001EB-3pHV;
	Sat, 02 Jan 2027 10:02:05 +0000
Date: Sat, 02 Jan 2027 11:01:50 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 561/612] Warning:
 kernel/time/timer.c:1307 function parameter 'base' not described in
 'add_timer_on_locked'
Message-ID: <20270102105150.XgUMpiSe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 7710375f60e18cfcc3a19e073a43d21ec1af77e8 [561/612] time: Replace __context_unsafe() with context annotations
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102105150.XgUMpiSe-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102105150.XgUMpiSe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102105150.XgUMpiSe-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/time/timer.c:1307 function parameter 'base' not described in 'add_timer_on_locked'
>> Warning: kernel/time/timer.c:1307 expecting prototype for add_timer_on(). Prototype was for add_timer_on_locked() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

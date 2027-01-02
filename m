Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871406;
	b=rPV/aFETQF1+FfPWOMOUpXPG9mu8Om4PPHqsXr+Yf8Ji82+RlYCURaIahNLB7we3Mhy5
	 kipYH6s3KxAgOg/MOK0+FwZO9Y2LuhLWL1oRpCugF0GAt+DksO4ht3MVuYVIRfkVaI9X9
	 7xoKvHFwvt94sUh1weU7LPwCFPwN016rETE4U0qXjwLsBZUPXnu9ZD92cYDkg31slZAvN
	 eVtvBakuFEUSb3iSHT+lSTuMwYMJCba1Io83pegKDBOtAFI+LrKfZLXtQBVITayaTxISi
	 2dnNVCPvJ8B6qDgWv0z6oBkyiXNhlLQw+ta4x8JZU4C3i247c3pCNlM5EUArTa6Am5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ri5APgmwUnXqpoP9iyynuB+OazpleVKgxKLteEedgHk=;
	b=UxRoJKEjGRe8PcYQCatVlBtyTV7CnYlI3KpgXc/m3cmeU2/WBVEOybhHwRPcfPGJxoJD
	 v8M5CyiIf/Gqok5e0uDFX/7u9ZNsTqg+svzR+Rqv6Oo0vbsfp5QlpYyeEo/kH584dHXAQ
	 N2CxMhHxFHqIJ2QaDIQ0GG6JvnCZ7D4BErCzxdeOUBqJ/mZ6pZVsOUoR2ADo8Pzrqg/K/
	 iIEL4t8AuJf5osxG3qfRNe+/jd5Isw0m5xFmRwkfgumxxEa7nE+ULH7SOjV0IJkOXNHPE
	 ru5HzXtfO5JZc4LWwDfvFdevx4caJrAP/dn+cupYmCwthFTGdU37NsUxA/NDuFK/Ccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NhAlnkAW;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB99606A68B
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 06:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB99606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NhAlnkAW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798871406; x=1830407406;
  h=date:from:to:cc:subject:message-id;
  bh=ri5APgmwUnXqpoP9iyynuB+OazpleVKgxKLteEedgHk=;
  b=NhAlnkAW9nx53j2G5Jw6WdIEKmECiNkwCmA0QIhjccFtburSyYwZ+LQX
   YnjaP89l4qO8hBzTbRTnr7f7jlDnJq3Z0dlhE4OQY+sSXzCZjEYtFYw0d
   1n2Gj9W7SLBR32PKnKrfeP8GiSD8IlU4gOu8bX85hsy4pzecFA9caeD/m
   S43VVjVsCfyzV8v2lUekYOqItd2eHNCfMa3/zKePgyqKF/h6o/RCukI6g
   aOtt44a0t3O/W+OZ/O8eGW3Km3r8J84z2mTFdLkI7GyA3EMzP6JRAejNz
   S1gBjgwqLqlEObNUdGjxwfuGtbEARR/P0/L9wM9+NITzaB7QQCeJPXdin
   g==;
X-CSE-ConnectionGUID: 7k492DmHRSuJ9jZ3FThJiw==
X-CSE-MsgGUID: Th6KIp/lQbGqyVPL7xkxdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7772249"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7772249"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:30:04 -0800
X-CSE-ConnectionGUID: W7c+8+pnT82M7w6PwGauGA==
X-CSE-MsgGUID: D3HIcGqETCCmttjy0vQ/Pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22818073"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 22:30:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjscr-000000001A3-2e85;
	Sat, 02 Jan 2027 06:30:01 +0000
Date: Sat, 02 Jan 2027 07:29:58 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 535/612] Warning:
 drivers/tty/tty_io.c:1702 function parameter 'tty' not described in
 'tty_release_wait_and_close'
Message-ID: <20270102072003.yhHnnEw8-lkp@intel.com>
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
commit: 0b287a1c1868a0f25b50a4e0b384d29f3fecc213 [535/612] tty: Replace __context_unsafe() with context annotations
config: arc-defconfig (https://download.01.org/0day-ci/archive/20270102/20270102072003.yhHnnEw8-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102072003.yhHnnEw8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102072003.yhHnnEw8-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/tty/tty_io.c:1702 function parameter 'tty' not described in 'tty_release_wait_and_close'
>> Warning: drivers/tty/tty_io.c:1702 function parameter 'o_tty' not described in 'tty_release_wait_and_close'
>> Warning: drivers/tty/tty_io.c:1702 expecting prototype for tty_release(). Prototype was for tty_release_wait_and_close() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

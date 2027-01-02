Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873986;
	b=1Bg33cdBzuBcv+0A5pJnSETW6NSlm3fHlfV507Q9zEJdIo5kq0OdEvXzmGKROGY/2jIp
	 hPdCE2ji3vRuefwLnXsKPij4m7g6SVtwMZecGDY/tiCmEIOQALrLMIFHsS8M+MZt74vBf
	 P0FuefnxsgycReXVXumAvBTLK39Vd8HwFG6vr55A3P9AqsshsyPtbxmmC13mfIxpzrHih
	 a8xISHmn4ilMLqWc+JJWWzJYWT2+nskrOAXQvM19ozkrwMT2qe7IWi+0kYlEa8t63PeTz
	 D29VIzXPS8dntXNRPEA8nN2bXxdoafu169JtDZysL99Bq6ZDpU0CIkzd2xq1841HgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hV3z7cMo81YQcc5xfjzvQPcBa4hIYJcof+w+JQNe+YA=;
	b=oce9O+J7AZRmgSDtWWJjARVdMXXpFjYKy4+xw68fSvZNhp3dbjEDz19kfPDBceDrfGe0
	 ONs5wIZNC6hN8TN04HliR8KzIZNz8gjo9vvzeO0HQohdTVkfzftu+8F4v5NllTrHYqAQf
	 AyG1THFejISk4XJ2HMDvRsKA03Tq+ADMVkOqF9+zNWZL4xT6lk0x/D8zeVhSPJ/IzSxhW
	 4sKiiIfOtaDO/k1ndzXwBkNG/g5gNye11qh86BNOMx4rUE2bZoWiTCxC8z8Gfa3zlhIGm
	 CzLFr1jKK46HvRyQ56ZVfldW8vhqcgHeWolX+bynnWPW4oAmJNVlNZO0K8acB0NMIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGW5affx;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCCA606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 07:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGW5affx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798873987; x=1830409987;
  h=date:from:to:cc:subject:message-id;
  bh=hV3z7cMo81YQcc5xfjzvQPcBa4hIYJcof+w+JQNe+YA=;
  b=NGW5affxqAkLfDLs30IbPA8kd3c5HXkOwtoCR9yZIUthgRXC5z82Jw0X
   vxUwMpHppo+YMr7xnEq38fuK6nHHUAvvOB/KP2IA9np42vQk8iencECc6
   emCQE33NtXdwrifaMbIPbhPwHyQE01yzq9AdgelHJD0Bch6aNH7CUwBI7
   G7URLcChTp3HdXTZ5DEw5R5wv0awNscRHJayROkl5ZcRidTjSQoUPx7zf
   Y6xM33yVZkQt0cFqSLBmdoTylnSZqnPW4AIoIon6CBBK+GP/g91Rr9/Ua
   WNHdzzf6BH6eMRPnhFvFLlI79hGV7QiKn6t5t6Dg+/20b51oWrzizKhAN
   Q==;
X-CSE-ConnectionGUID: LzKkfEmnTNmm5b/Ob8FDWA==
X-CSE-MsgGUID: JCpZ9IOdTQ+xpbpooXmLTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7589303"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7589303"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:13:06 -0800
X-CSE-ConnectionGUID: r/594pDxQmCtqfJ/Oitbgw==
X-CSE-MsgGUID: MdeiYzCLQ6KTNFD5nbsifg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="17862060"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Jan 2027 23:13:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtIU-000000001At-0q4W;
	Sat, 02 Jan 2027 07:13:02 +0000
Date: Sat, 02 Jan 2027 08:12:47 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 249/612] Warning:
 drivers/bus/fsl-mc/mc-sys.c:246 function parameter 'atomic' not described in
 'mc_send_command_locked'
Message-ID: <20270102080522.UDvpOE0A-lkp@intel.com>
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
commit: e590d1925025a150c1067f372780af5b5f9b30c4 [249/612] bus: fsl-mc: Extract mc_send_command_locked()
config: arm64-randconfig-2001-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102080522.UDvpOE0A-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 14.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102080522.UDvpOE0A-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102080522.UDvpOE0A-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/bus/fsl-mc/mc-sys.c:246 function parameter 'atomic' not described in 'mc_send_command_locked'
>> Warning: drivers/bus/fsl-mc/mc-sys.c:246 expecting prototype for mc_send_command(). Prototype was for mc_send_command_locked() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

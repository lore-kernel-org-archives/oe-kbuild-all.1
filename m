Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556536;
	b=hz8HQDuK8FNbJ6/mb9ktZiY6kW/SJOHS16cyAlzPEvDRFl4RLesCYaSAmb4knb0e3mOW
	 Cy3SNTF/r3i2cdDnX3RMLK/AM8iHDlPsP17/2+H+xZTW4Alm68szU0rWi2XZFSYvtH/5X
	 Hjeq8CgBR998sBQELbi60GbUH6w4gCj+t7QyiR+5A6mWs/HeiQAGlsgqTGz0nhsyE4aJf
	 URyA+RQwb5yp4j/tYYHyQHp8uEVLVOAvQ2qvElq5EQr9MMAxFn87B2t0j/DOLbgn6GBKq
	 LolsJM70qqxLqOX2AfgGZ/ssC++Yk9zpdP8RkoJJ6BfcQ1OPGj/eJW8a8oyq6OQXJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2FTvyhEI0A34HlT+NcHW+ZV88ZCUv+Aoh+pufY0NMPQ=;
	b=nKJQjEOfCqIOvVUTzpiOTbwsD4KJ1nUSQmucNeBUgcsW99KsMtls+MssX+xsIWgnarD3
	 pYPX6wf02sjKx4stO58nxdDtdOOyNET8BeFN4m5f6qU9iU/9F2qyxKIAJ15dWHRouTUvc
	 DutyM3MUOT5zzXQgACArdNu2VjEDWy1iFpyVjS1ZVk6PeEiC220gq8HRwAzmV0jXKzU/2
	 DUMC7pQ57MHAgR9AbxX6ApyFTdsxoHdkVMT8sZqXTAgmByrKvf7oNVbvrHNgEFyah3+oa
	 2wMIiAWBxq2qOR7iifx4qb2TPhRQSQdH3qDUoeoXd4T9nvatNzIil59idTZZUelhnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mpu0Irrh;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBADF606A333
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBADF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mpu0Irrh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556536; x=1828092536;
  h=date:from:to:cc:subject:message-id;
  bh=2FTvyhEI0A34HlT+NcHW+ZV88ZCUv+Aoh+pufY0NMPQ=;
  b=Mpu0IrrhvZ9ddNscGQaloz22qXeJ1e1BBJ7NnJTMqZToJIDhuWTYbi4i
   cB2xihoF1cHCWtrzNmsrF+EIVjzdENFOyJ/IOn7zJhakx1sdoNKcW/wi6
   ffg44g6BI209nYkhbQ7IlWNJ7Hwlw2mUPsTFZb+ieS5D0NAVzI7D5DUjE
   URbExprxcmeikseL3NGV7El3qmBxI/NaBlrsfjucm2iVFISGlirmnIUZC
   /ISXEAusEY2D4CUFhiEU0ePGcA5WTRgvg0up10pmk1CpDRATlURF3gMw7
   o2ARioya4LZzsYeOfPsnNPjFXkCNSs/e42kLEqu6LRX7nyMjWr1zBvDsB
   A==;
X-CSE-ConnectionGUID: Uz8gcwO1RYu7JfmtzxQUdg==
X-CSE-MsgGUID: FGzazxdgSVqfvjkxjUCmSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498688"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498688"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:54 -0800
X-CSE-ConnectionGUID: /wtr4iY6TmaKMPm1VLDp+w==
X-CSE-MsgGUID: /SxB/N8WRZCD/UPlmH0Wkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804087"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004vK-44RS;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:28:00 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1] array.c:undefined
 reference to `__scoped_seqlock_bug'
Message-ID: <20261204192059.DTneK2e2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   6d4b572007c3a8209bee9c70cfce740cc85cd959
commit: 21c0b84a6e9f9d4a3483d5c17a8592e3b5c2a307 [1/1] seqlock: Change do_task_stat() to use scoped_seqlock_read()
config: arm-randconfig-r2101-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204192059.DTneK2e2-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204192059.DTneK2e2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204192059.DTneK2e2-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: fs/proc/array.o: in function `do_task_stat':
>> array.c:(.text+0x2040): undefined reference to `__scoped_seqlock_bug'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560913;
	b=EeClce1xwyfuKFnMEecYeTEQ3CvVla99YQwbj7CdtlwIo7ppaG9JJfVsWCgsSHsBHb+3
	 j0Hof+GAt5ocMVqbPdSEYJTP5ZpHiGT8rCsF1BpGf1bC3trrva+6fZcxjeMflziC1Lkrl
	 SegoZ+U9i8i2Pd90zgW2vgHD0WzsG3TDFcFI2+QZqJg7dvUutC+BybW0HQn3EvbfYCP6q
	 FrQ9ccIyXLSdGmIMIuuHWafinIuDIWWakRXUU8N94iIyhta2/RLPmPwuFVUwuB+lXP9Wk
	 fZIbLOT2U3ungxve/qywBVPhrOd1RhQdfOxKphoKVwKN2iljZyaGP6gHg2qgf94ioyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560913;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SAPP19B1F8qt+8dYncbzWmcULd56VzvVEj2P3OtyH8g=;
	b=rPIAaw7z2UBd2m7uAXcGzFVCKMqWvgMPyodBmY3uLxa4EZElZBq+6fc/B+AwrqbUXguR
	 pBcyYRcuQfO3pmRBaZ1bCQ7ZS/TBxzGUfHxbuG2lIElZ7trLpW2+5x9wI8AirO4pMKOXE
	 BzAWCCe7KMh/bRedsAd9DMDM5Mm3+rmy2ktE5wn6tm3Q9BCIIW8NqdoF9/TlJdB+R84rS
	 xje7oFpnX5w3h0JMSYrkjktqAswVsY/Gfu73NqH1an6myhYV7iOP7ASY9naAsfmCcikYM
	 bxWEyLmoRwthevL5ckLmzJZajdh8YteFc7r4T8E5ciRIvU6ayvBb7tUICYvw7+bgxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jc6eXXD0;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8171C606A31D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 02:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8171C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jc6eXXD0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797560913; x=1829096913;
  h=date:from:to:cc:subject:message-id;
  bh=SAPP19B1F8qt+8dYncbzWmcULd56VzvVEj2P3OtyH8g=;
  b=Jc6eXXD0r2r5OAUXH/axCkieBfXbZLdyY+M85q97fe8Zdc0Cwzj4eMTM
   rx4uET09sGUbQBeozFNIHZvn/U55IYKN/DBml1EPsYCU/k+bqZvdtWFRf
   xLiDVHxla5j9nQ8m4X53p94AUQFGuZ7utS2pXLi0uPHwz5as+VfdnP7xj
   pb2Gdrw0ZeV7PsAtJOy9gPPsECARk9yx+QbQoM///oGgJ0TAiGjZX9cg5
   6VRttmEooa9a5Vyx20duNKT8sWHZxJ7wxsnKCYpCJTcwdJeOR4IHthkeI
   a3ykkfkntvQ3eu1I5jGn+IHhqaxMmeppUZ6pVXrDxBGa+IGQCNgzRz4Ts
   A==;
X-CSE-ConnectionGUID: PhdpanG5Tsueeqsajv22iQ==
X-CSE-MsgGUID: UIA8JOpPT5CR8mP+n+ebPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6735097"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6735097"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:28:33 -0800
X-CSE-ConnectionGUID: cvojoRfMRaOdowM+3IpWGw==
X-CSE-MsgGUID: FcnXV58+Q7m72xM3Ne5BCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17606779"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 17 Dec 2026 18:28:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeNhs-000000004Or-1vT1;
	Fri, 18 Dec 2026 02:28:28 +0000
Date: Fri, 18 Dec 2026 03:28:21 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/kexec-boot-path 53/78] WARNING:
 modpost: vmlinux: section mismatch in reference: x86_boot_read_cache+0xdc
 (section: .text) -> x86_boot_native_cpuid (section: .init.text)
Message-ID: <20261218032238.lejo3GiW-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/kexec-boot-path
head:   d7c3e1dd5686ab3967d63b28bb953b3de55a9ea4
commit: b988d87bc4491d1bd01bb37f37c129be38424933 [53/78] cpu/hotplug: snapshot AP cache CPUID and witness RCU preparation
config: x86_64-randconfig-2301-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218032238.lejo3GiW-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218032238.lejo3GiW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218032238.lejo3GiW-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: x86_boot_read_cache+0xdc (section: .text) -> x86_boot_native_cpuid (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

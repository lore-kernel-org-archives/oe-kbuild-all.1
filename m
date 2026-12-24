Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113303;
	b=IcEybnSiUNKBYF1W7n53wVh9D0muxQQ9QHMEWTyDOejlDyJs44H7fZf2KeKxitM7NI2+
	 2J5QA4MUxEKoTlquM6/6ENc/X11BKS5iYHLTxDwmjMLEDGeyJRGLX+FFBKg8gVyQzjBu2
	 35+j+I1DqfC5VohvXt/v1psbZOf4X+I4HKcOcMKCM6wS9s1TwJsk5/Xh2T8M08DbjBKFW
	 wHJzcs3x7BQiPJZ0G/iBbwCVGua93REuXcfHklVYUIUiaR+SpIjIP+h+yThChKLaIMgj3
	 6sG17yry+lZnYYjS1EFcOO+uXaL7HMkt8GFwgWX9xWiFvvLqQ02KIpRW3F2w9FltM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113303;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uVQjxUaMLhLV8QC86soaQgTWPVHJ9g0E4k5EU+tTiD0=;
	b=HuyoBiqVGRww2maH+2m71Tlg1t1pI0in6ooA1wQFsGrMsoGXB3s4BpInV93SU0nNvqzP
	 ZddfH41wyaqYR/mGQ3TWmrRE4Ct6hXCJvWZxYbvDt6iTZXbzEasxOckKry5AQLlzWY+nY
	 hf9l5ul/1QQ3z7T6G+H3WYz2v3tuhroX4shKcbOoEJDSI9aImhf1g+uwOa+r0QVnz+eeU
	 +k8qVkg0Fz3W2vbKAniYzCPaslS6t0ZCphyTKN68zRGZCIClbz8mUmwVQI4gkjIl0Xl6K
	 U2EV6KtLdmS6DnEgq3sH2iJH6CUXdRIgw2L6QdyhDLDSmVMfQE8BRbj0ffEIUjF7MNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MB21qPqA;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A9E606A338
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 11:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A9E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MB21qPqA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798113302; x=1829649302;
  h=date:from:to:cc:subject:message-id;
  bh=uVQjxUaMLhLV8QC86soaQgTWPVHJ9g0E4k5EU+tTiD0=;
  b=MB21qPqACNB5MnT+ByZGa/kfG+oNy0CsDfSoS18cKZ3KrESObv6qaZtw
   bDFb8XDBH3NE+pMNjz+aHFpvTUoJWEG8LZgwzU7gM62m0pjzTp1WwKp8o
   lPV9SfqNzrO80tDHVXLxD+c5UJeuSxfRdvZAdkB5usqBUILCe1DNvGPDN
   We8NDyg+I+MiL+Jb1OKk0VZWMXm2q+BcISeTYo99CQF3lKRG3UVP8xhNY
   C2xiOLkTYlGdQrn3vOWhFkO0prIMXLi0S56JChJH3fogn75/mo2ZlAtsq
   gHpueYlBonmmvAbwyAW1Nr5MN6qJY/8qGofpRjy3QgtiIBIJ3N/UhnMZp
   w==;
X-CSE-ConnectionGUID: I9eg2GPATouslBNZgUG6Vw==
X-CSE-MsgGUID: +TTwNydWRRSon6h3B6xlEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7266156"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7266156"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 03:55:02 -0800
X-CSE-ConnectionGUID: 8SGLIHQWQwCopqYeA6pKZw==
X-CSE-MsgGUID: iGCsXNLPSP6yLERu1iZBNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19806348"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 24 Dec 2026 03:55:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xghPO-000000001p9-39MM;
	Thu, 24 Dec 2026 11:54:58 +0000
Date: Thu, 24 Dec 2026 12:54:20 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-p3s 4/4] /usr/bin/ld:
 tools/testing/selftests/vfio/lib/vfio_pci_driver.o:undefined reference to
 `dsa_ops'
Message-ID: <20261224125047.U3FOZa93-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi David,

First bad commit (maybe != root cause):

tree:   https://android.googlesource.com/kernel/common android17-6.18-p3s
head:   edcb9fe3b2da6a2de04d21cbbddf1eaf8b35ce56
commit: 35b05bd96204bc40a2ca8620bad1a5d139c20060 [4/4] vfio: selftests: Add driver for Intel DSA
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261224/20261224125047.U3FOZa93-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224125047.U3FOZa93-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 35b05bd96204 ("vfio: selftests: Add driver for Intel DSA")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224125047.U3FOZa93-lkp@intel.com/

All errors (new ones prefixed by >>):

>> /usr/bin/ld: tools/testing/selftests/vfio/lib/vfio_pci_driver.o:(.data.rel+0x0): undefined reference to `dsa_ops'
   /usr/bin/ld: tools/testing/selftests/vfio/lib/vfio_pci_driver.o:(.data.rel+0x8): undefined reference to `ioat_ops'
   collect2: error: ld returned 1 exit status

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

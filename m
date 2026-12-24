Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087981;
	b=jf6oeWohlTjIrZRV6khfFrWKAdruXgJg3R6tFFhF7ExmH+Duu2JepD8JDxveXrzbH8YQ
	 MaGyTVXmywHjfY9HCdhTApjmhsOrUC+J2dnj4aBSUyxqjAKqFlDZFtO5z0ItP8d/oHK40
	 lmVjFxqacmun2/ufVIN0nOKj57bGgsNWVth8pFx2JwNsP8tw7o2ZLt45PiZRZCxXFyapH
	 2NEkuE2QlQEG3qgUXSlMfmI1vYP8WAqLmERLON0nA4hXaWFhCqhKVYbwuv03CNmQryERv
	 HYKt2ov+S6sBTZlF0sN+sHXAAl9rOV6ggUvhkpCn5PlNAKJLlVhnEKDOm+A+PsQVklQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087981;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=D6Bw7VbtMP5FmKsSrxWHO4AzqWUqGctfrALW/kAZGNY=;
	b=zFLVO5FqXJn7GyW1bj+beoMF7D795C5Ruq3XyB0C9obYehl/klz+i/xNv9zqg7YoV//w
	 kDS3e/qD8PuH1pQw1dqcTr5nBf6iIpI+cXwn9teuSrV2gQmlCdOY9mbWBMWYV2aC3l/rG
	 b8DJFOE/ihYCYPr7vj0KoQ9n9vBf/XYNn//IWcbCv956QPYEATlqQWRq7a6j5b1jswnNY
	 co0M9mwzdjS8oK5dTdWJWyfyt3+3m0WBo/6nbD5WSK+9f0sj2k9cA4ySVEi3MN2sErruD
	 c8I8VDkDgxbmuWxkH6B2Xs95R7ASg4GiviMAh+goBxTD/XEwOSCvA5QM2Ncg+7iXguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZnQYpsns;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A092606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 04:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A092606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZnQYpsns
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798087980; x=1829623980;
  h=date:from:to:cc:subject:message-id;
  bh=D6Bw7VbtMP5FmKsSrxWHO4AzqWUqGctfrALW/kAZGNY=;
  b=ZnQYpsnsbXn70Wb9+0m8+we1vhRawJhBC3CCgiJJKFIdbIqklwiYmazX
   AQOBtYRUQYnrKvqPIBRMQwmcDlYjwULaEzbg21tV1VzGKV/Nz5XinO/gQ
   cN7B23igbAH1O5WPjRutTLzATgBbajIzUmpSUXkM1eooPf2ymjv5MzH8k
   gNZAYp97wlqyx4sHQqKxh56wX9vUiegHqiobQgpfhyZPbF19cQvUzWPrC
   3D6TrqgqkJ5eSp1Bhe2/mVix5aseBDFanV4YVApphkYvWNtttuZckyn92
   r7bFn+m4HsCau51/1nP07sR9/cEJ52QDQDZkXf/D7Hkr7MF/ReCVJnSF2
   Q==;
X-CSE-ConnectionGUID: Tn6o8z7yR2OjNrlR0bKWWw==
X-CSE-MsgGUID: vTo1MT3ITletdAQCaHeedQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7204050"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7204050"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:52:59 -0800
X-CSE-ConnectionGUID: 413itDFwRPWpEOwOiZgVNw==
X-CSE-MsgGUID: IFMLS0gqQhCZa2jhfuGONQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19749736"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 20:52:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgaot-000000001hZ-1sMt;
	Thu, 24 Dec 2026 04:52:51 +0000
Date: Thu, 24 Dec 2026 05:52:48 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-p3s 4/4] /usr/bin/ld:
 tools/testing/selftests/vfio/lib/vfio_pci_driver.o:undefined reference to
 `ioat_ops'
Message-ID: <20261224054840.ogfiT3Tm-lkp@intel.com>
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
commit: 2223587df5c5e935cc6f973f62a9608eef81bec8 [4/4] vfio: selftests: Add driver for Intel CBDMA
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261224/20261224054840.ogfiT3Tm-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224054840.ogfiT3Tm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2223587df5c5 ("vfio: selftests: Add driver for Intel CBDMA")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224054840.ogfiT3Tm-lkp@intel.com/

All errors (new ones prefixed by >>):

>> /usr/bin/ld: tools/testing/selftests/vfio/lib/vfio_pci_driver.o:(.data.rel+0x0): undefined reference to `ioat_ops'
   collect2: error: ld returned 1 exit status

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

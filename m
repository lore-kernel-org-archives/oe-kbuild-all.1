Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176675;
	b=nxelgOzIuQ6S+gdXjyNVcsm7MVOM6/ICl40pcMsAJH6MQxnsxGTRsYvfZIQG7NG1BbnD
	 0/oJBIGr7oGznZIFyXBFdNOa+pccEKQgJ7KODG7ZiMLxn+LUrVNA4KWC4+umlrBvcAUPH
	 KKX6UMmn7HbxEZF0hVu9dq+Bm6M7cqkvMBmecqO87lnAuVg2pms36GbdobjRKEvBnn7nC
	 B/kVnuCAYMW3bKSxlfyIBedAalLVwj2x9kGP5X+93Vmm4c2zSBRr/iUaAHKRUTukX2pvA
	 yW3bLDl0zc0K5m7xb7YkH2FgoRQwRExpOwVwhT+vqW4oQyr+4Pn0Z5jMHSipJxSt74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=jyU1gY/aXQ3Uw2MSZkwzs8rdw66dHIcpAal9UIezAJ0=;
	b=1N1N5oepLg3SBkpRkt9pEd3WSI1+q5EsSj9cjJxd1enqpbBFrLj2yiKQoLd5UH4kTQHq
	 qgiNLbACs72ATsrkjrqBU7ec1kuQwxI5mL8TnKnZZKIbeHtjAW2t9MZT2p/lxAbPJAQPc
	 dg+mUGFqGzAVZUdrb7CbeUpMYL8BLPmW/sUBPO7K1E2keA6mWn3SU4dj8PwIQJTCnsdG5
	 DtMcSzbrKMvWvSrQOZWOFuQp1rwqhY979b/HpRKA3VxlQLV6QMTuLkvXmI/yB64cNR+80
	 TKgbq6UkHRo67fwWzetkCTXRaic5xcRlJd1lBRA07jmfmVR5yqEWILzN1kar6zqRMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kB2LkJ+b;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B3E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 15:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kB2LkJ+b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797176674; x=1828712674;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=W76OQfLuhvrc9ahtG943XsDQ6Af3afqQ8VziRaT/GIE=;
  b=kB2LkJ+bwL8FDh+mmJQBB9c35retZdL5Nz7xB0AR0lkDCoaq6XlAV+T9
   LzTqR0ZdfH9O5SX3rzPjxX6HN50YMC/wQSVZMJOeS6EB3CtrjfseDzPMu
   h3/AtgMEtKHBDFmrRdn2FBOPEmWggCAEb+UCu3wX7hWevkiPz9nZXqsnh
   5nZYd0fNOWlY3WNxAQC47gh6AcKMUMtO0H6ocr7frXtRYToHWSI0YvjvU
   LzNoxVTysaSBKQzLx8B3pENUC+e4ymCLBSPLluIyBtoLLgpEdCSdoYyXq
   BE1Srt1CV+Vg8JXTvCsY3bz+SEYh0n/gO5ESx3Wq2hprZIRieEKW2a8Sf
   g==;
X-CSE-ConnectionGUID: Bptt+RTGSXWG6Wl+TP863g==
X-CSE-MsgGUID: 3kfwny+qRieWtfRCbOxvyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="545674"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="545674"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 07:44:33 -0800
X-CSE-ConnectionGUID: j0/tqQHMRvKcOuaqSu4nSg==
X-CSE-MsgGUID: 1uHhgzH2R8u7Dl8nXXzA7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16849075"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 13 Dec 2026 07:44:32 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xclkT-000000002ZR-2IgO;
	Sun, 13 Dec 2026 15:44:29 +0000
Date: Sun, 13 Dec 2026 16:43:44 +0100
From: kernel test robot <lkp@intel.com>
To: =?utf-8?Q?"Iv=C3=A1n?= Ezequiel Rodriguez" <ivanrwcm25@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 Will Deacon <will@kernel.org>, Mark Brown <broonie@kernel.org>
Subject: [arm64:for-next/selftests 11/13]
 usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list
 before '__DECLARE_FLEX_ARRAY'
Message-ID: <20261213164226.arke3T0x-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-next/selftests
head:   8883e24372eccbdea6487b0737f3d4e4ee7800e0
commit: e2c22fcab26af2070c95f7ae2899b47b052c4c54 [11/13] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
config: arm64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/config)
compiler: aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213164226.arke3T0x-lkp@intel.com/

Note: the arm64/for-next/selftests HEAD 8883e24372eccbdea6487b0737f3d4e4ee7800e0 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   In file included from gcs-uring-worker.c:20:
>> usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
     865 |         __DECLARE_FLEX_ARRAY(struct io_uring_restriction, restrictions);
         |         ^~~~~~~~~~~~~~~~~~~~
   usr/include/linux/io_uring.h:906:17: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
     906 |                 __DECLARE_FLEX_ARRAY(struct io_uring_buf, bufs);
         |                 ^~~~~~~~~~~~~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

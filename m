Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957398;
	b=KO0mdhpoNMN82Au/ioRMyUN0NQDp8LfOpWAGApkmGYuW1PCt8SrQuCPOiEvvghq+wH3R
	 34k3GO15vkn93qWZUNJJmjDUNjmEc4dvqmZ1aeaNwpVNnJIvJcbzZ/wBkv4juiC9bTEGp
	 8FDfJMnRfJeKzOt6Zskok3VnEdN2CpIrAhgF264i+o2GN0NQHVIjqoydBCsvMjoMn1ZM+
	 SdqL3GxMx3lUE5qJd/v4B4ff98AxPWcEQqDX6/WXsZqSAzZgtBRS93pQkkj5SCvyVbVf0
	 3dYlHNaQmVhSzOgHhmA2LItPwhG4EInRssc65y/F/UJLgt2CN0f+FnGkzjTxqIyEMxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S+sRlqRATJRdeiWk6bjE79LZaTFdEhbrfc2osrXHV0g=;
	b=Gd2fB/Ackq1FJ0CBsbJC46rykg7T9nOFS1CEvgKvhELv11WH9Im/VidTMu6Kd2T4bNsF
	 ePIaRLPqqLCxtEm3G4MMjttz4q6SRpxelK2UZUryj+bWMw5KJF+PIiIsytwkt7Sls5Ybs
	 aUIyOrM8qyOZGbg86BrOgdMAPeegdhN5kcLQg1UTM7qTW9IBkXiagwGvHxsNbNuUfmnL4
	 H4lEQcWaTNESmrADPdA62umpXYCGK1F4Ceb+TVp6XLwUmJnp79hMvZOSz0gTr1LqHw1KY
	 zRkbKQmOSarVINS18jSgqfrhOQiT8CRp0x9RvK377WRZvDDJtq9mwWhjLIEkiuasmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HZ4uFdWb;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE31606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 16:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HZ4uFdWb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957398; x=1829493398;
  h=date:from:to:cc:subject:message-id;
  bh=S+sRlqRATJRdeiWk6bjE79LZaTFdEhbrfc2osrXHV0g=;
  b=HZ4uFdWbYcvH2y6jWBOiAb+g00kCCW7koOsKc5pxXLzVQEhdacHH0yHk
   fKLRLZG/khYOfxS1YWiwWvRvrpRpb3lALVcrivyu+y2kVw/NW0IT8JUm9
   UINZ1OJgswbPLpK5lcWFNv59HeRVwggZoodNk6NbCLCdJLHzfHYuYdwqA
   DZ8+WCAhadJPjN/qfGU/C2sN+2a4z3BEO1wjGJ8xHqIga5SBQ52RQbmCa
   jgCF783TzAsmmGQ6oY4KZZUpvVudzfKYTlzOOp0SC+qS9Muoy+RiWXOPE
   +ZFWoCWdAYKkGPqIxGKVro9EID7naeO9byq8fBOceNYvaW2V+E5HMt2Vr
   g==;
X-CSE-ConnectionGUID: QtiFHMoNR5ipsQCa8zXLuA==
X-CSE-MsgGUID: ccMCtuDkTAyNv2dJkgrSUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6956196"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6956196"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:36:37 -0800
X-CSE-ConnectionGUID: x4Y7eLr1Q/yZ6Ol3Y9fPng==
X-CSE-MsgGUID: ZefCrkpTQLiqWvwn+m2PMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20806913"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 22 Dec 2026 08:36:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg2qo-000000000wv-07Mo;
	Tue, 22 Dec 2026 16:36:34 +0000
Date: Tue, 22 Dec 2026 17:35:42 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for NET_DEVLINK when selected by
 GKI_HIDDEN_NET_CONFIGS
Message-ID: <20261222172512.ZBRjcJnD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   83e61af78a91f6739c14cd2eb99dffe1daeead00
commit: 18f6de80677061d31a7bfa2507f3d6b62b5c02c4 [1/1] ANDROID: devlink: Select CONFIG_NET_DEVLINK in Kconfig.gki
config: arm64-kismet-CONFIG_NET_DEVLINK-CONFIG_GKI_HIDDEN_NET_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222172512.ZBRjcJnD-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222172512.ZBRjcJnD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222172512.ZBRjcJnD-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for NET_DEVLINK when selected by GKI_HIDDEN_NET_CONFIGS
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for PAGE_POOL
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for NET_DEVLINK
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

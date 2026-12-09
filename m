Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855765;
	b=OqA4WljW2zPNsL8Mj0Ve/J80Q2MmMnyaJkBXs262knudN16JtAJNOzl4w6DecSvLkuKl
	 s8GAzFHpeIRP2xCrIZ6z1y9YMPvpwCdCrY2BS+QK8jo31dkIk0Ow8LlwcQHs5wRY7wz+T
	 Ug6LIdwYLnTgmjBe2W5iMWHcOQ5tO/EDD/Dr3Ye0VxpV7Qc6ajIO6kqccqBQA+3KT6c1z
	 h9NqI5Wt+6WotDaM834YkVz0nfl6FHJWNrwRsV1rg28ocF8JP1HSS0m5dz5ckiEXh78uQ
	 5x/f0HqmpP/pWdxGq0V+FkByQ4lAXuwm5WFfAUZr59TDQ6mkzbBd7rJJK43tU8iG40g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bJZOFIMSE695EJ7CcRs7bKcv/A5YBL6Sx3jnAll1O3A=;
	b=MiRkzEwvhJBTrpWjNLpPCPoRiEmK967RFTCp5amGSL9ONtKqJOVrCbnVZcltsuQWBjaH
	 QHf32/Gr5i4iJHpXLQuiFABuMIzhTaMWgoJ0dq3wdzwBEAtRumyxyrrMwUMDC6uZNMvz0
	 8YM4AK77WQLJtrUqI8D8fdmozTW8Gf4zJdkJVCvIxoY4JmClYMu/Thd3kZOWHZlKeJURm
	 Kjk92LG+2T4zL/sRAUcpJp4CuaNMSz+A7AJ6n+jK/xw+ySTPg5CuEbz6LQjuHpf/rkL4C
	 rC+JPb//toUQzKMycBs7Z5JviMiezb5i+qu0TfWnpjSi1eZJmHhjSshkFFnbTBbIP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=adfRVqtp;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3046606A323
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 22:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3046606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=adfRVqtp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796855765; x=1828391765;
  h=date:from:to:cc:subject:message-id;
  bh=bJZOFIMSE695EJ7CcRs7bKcv/A5YBL6Sx3jnAll1O3A=;
  b=adfRVqtptrm4rA8yY+QUK+3GgQ/IxbZhs8XEQ4OS1MPNMkxuLx1BUZIg
   VjM9EICuKE8lhQeeHa3TqcTASHaD9qGw6ba4xLyXUBvnFhJtPHppQ6JUI
   iU/G0GFi4yvbBCCuf7kzMdDjJGP8OnsdyR6rAVsPVaDqx+7+0iF4AVftr
   EBcyx+mLN//YOx6Y2BcxQd0yuwiqmxY+Zc+b2kGq3EQJza6po+NhEgs28
   sBjN7XMhYFLB9njoCXz2fbQJB2F3UT5uOR0m1peHXIWRc6mBHBLRwBgDb
   AZFKRugJhEHVcP9erjCI1wam9jcisVn+0A1NRIjTi8Akie8OiaMlAnjLU
   w==;
X-CSE-ConnectionGUID: Q5FL43PjR7KOFaGJg+FnVQ==
X-CSE-MsgGUID: eM3nE3IfTPeBeyVB85ntkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5829939"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5829939"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:36:03 -0800
X-CSE-ConnectionGUID: LPDIDbhcQaaY+NlxlBtcSQ==
X-CSE-MsgGUID: PlMxh1HHTSOITRtA+gap2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15826523"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 14:36:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbQGV-000000001LH-1piM;
	Wed, 09 Dec 2026 22:35:59 +0000
Date: Wed, 09 Dec 2026 23:35:46 +0100
From: kernel test robot <lkp@intel.com>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [djiang:cxl-reset-v18-repro 7/24] checkpatch:
 WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
Message-ID: <20261209233014.53NILElj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git cxl-reset-v18-repro
head:   3f0be7f1cbe2eaada072eaa41ebb8ba1afec2005
commit: b878613e89bfd612beb192c54ae6600d78d30bf4 [7/24] cxl: Move decoder declarations to shared header
reproduce: (https://download.01.org/0day-ci/archive/20261209/20261209233014.53NILElj-lkp@intel.com/reproduce)

# many are suggestions rather than must-fix

WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
#115: FILE: include/cxl/cxl.h:53:
+ * @reset: device/decoder-type specific callback to reset hw settings
+*/

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

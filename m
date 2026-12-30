Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613813;
	b=ir12UDyshwSN5hnpd3cqAvrhID7uWHlYtatbUJimUxcv9ELkfAm10WpvVBWrvz8uTSeD
	 j2+ocsSIOzEQ4Wcao6A5fzpCkwV/Wfz/Sex8fgo71RCcLukJ3yWF7kmk7MU5c7WZ8W/35
	 k3c3OtT91zMHSJvv/pfTPANZoDxeHqDZGCXFKS9wlEZnoPlxyL+VW9gNITnSsdd0Tov6x
	 DrbewxrxH6cn2gd8Up4ATtwWuLlMP/t2IHPF3qtzJ7Ls0iJdS7PQ9GyeVZRc/yeYI0yuj
	 uknfO9T56OQ622KOMlnZEEEi4KXI4I/1Ss1kCBtRdkZoaMtAhbXukW7AXPEgyDEouaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613813;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ab3cMno9j+BGgQ0e2m8PohSRscgQb7hgkaBm4/mjkRs=;
	b=ocBrMg+Sun8sbLMmjzs9loD3k3yglhIorj+31soBC1RP5c5ubypv8XMMvAbftjiqMDvR
	 9PTGWvVUXp08Yh9oQHhSxGREef1ixHfqqtpOm/yacK6OlEP0nSRpLAfg2A9/2spJjHDCm
	 vqHdFnOJerjbmKa0WZxtffvNr2ksx68sFWau0a6PxjZsNpddN5pEo7vyujaR4VKiPP50l
	 LxNkse9Nob7UtkjKHvdGUzuHLgRiBQ/i4OiKmVZLwrMx2BmArI16E2utH/92ecTIYlYw2
	 jlwCLwMyJ5s4/IjF6S8RLzE+f6dRBcf/DqgZRVfrTuhNVcMZy6Caqmc1k7i4DoE3nwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SA1fz6PA;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A0B606A682
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 06:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A0B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SA1fz6PA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798613811; x=1830149811;
  h=date:from:to:cc:subject:message-id;
  bh=Ab3cMno9j+BGgQ0e2m8PohSRscgQb7hgkaBm4/mjkRs=;
  b=SA1fz6PA/U6ijZ21QWn+bMHTYgWTe1gC9HUoeajf08v9M1EEVJ6Kl4l+
   bOzPJCMTefJl4v16UIAXttGx12KxRhMCXF3pb1RDjJoa6i9RQYGIH50t5
   O2f4Z/COmmcTJoVySknYUqKJwZicav/u0Hs9wWanDZvYugircSc/fObw1
   8d8AavhevTHO0yKePe3ZND8LgWA3xUE4GPEpoXJwa3mrly2UdyibxTbqL
   vuKKo5j2ccPJI8sV+UcSyxft6QAtg1x2sClnvakciwzzbDxmT5IccJnio
   ZKGt/pfTluUt1XrLJuAm02/968axgEIg5Ds3bc5g+DYpYoEakY38W5zlu
   Q==;
X-CSE-ConnectionGUID: pvBUg9VYReS07JRTUzq/8g==
X-CSE-MsgGUID: as1t8L4ZS3qwnnh7hBvBzw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7473118"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7473118"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 22:56:50 -0800
X-CSE-ConnectionGUID: ojDmKTzcSY2j3rmPph4JiQ==
X-CSE-MsgGUID: 7uJVAp/7QLaHwo0uhsYJXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17800515"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 29 Dec 2026 22:56:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xinc6-000000004Xl-3TRr;
	Wed, 30 Dec 2026 06:56:46 +0000
Date: Wed, 30 Dec 2026 07:55:58 +0100
From: kernel test robot <lkp@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Brian Nguyen <brian3.nguyen@intel.com>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20:
 xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but
 lacks __must_hold(&tlb_inval->pending_lock) or
 __must_hold_shared(&tlb_inval->pending_lock)
Message-ID: <20261230075026.QgjFgoiU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 44ece22518594ec9ffd9ab8c4c500b522278289e drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers
date:   1 year, 1 month ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230075026.QgjFgoiU-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 44ece2251859 ("drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230075026.QgjFgoiU-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20: xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:220:1-20: xe_tlb_inval_seqno_past() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:49:1-20: xe_tlb_inval_fence_signal() asserts &fence->tlb_inval->pending_lock is held but lacks __must_hold(&fence->tlb_inval->pending_lock) or __must_hold_shared(&fence->tlb_inval->pending_lock)

vim +210 drivers/gpu/drm/xe/xe_tlb_inval.c

   201	
   202	/**
   203	 * xe_tlb_inval_reset_timeout() - Reset TLB inval fence timeout
   204	 * @tlb_inval: TLB invalidation client
   205	 *
   206	 * Reset the TLB invalidation timeout timer.
   207	 */
   208	static void xe_tlb_inval_reset_timeout(struct xe_tlb_inval *tlb_inval)
   209	{
 > 210		lockdep_assert_held(&tlb_inval->pending_lock);
   211	
   212		mod_delayed_work(system_wq, &tlb_inval->fence_tdr,
   213				 tlb_inval->ops->timeout_delay(tlb_inval));
   214	}
   215	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753464;
	b=c/KjgWGIZBRM3ZHtCB79BpZXh4hjHFrlYEIePyIZBNSyI9HjEfEO5za+L+BDejAaF2Qo
	 zaFHnuAzIUxSAC4lbsvoUOuxTUV5Hmulfxgkx8QRsmZIW+cpGkOYplgPrMq7Hv2IULIU+
	 64DCByCNA7m9BcnFxfpniPt0cnbuuro9iKy752kSM7llnDVM1jgK8EnL474jX89BsxjDd
	 M3qZD1FOen7xGGYom5727a/xEfDqRZyS3pRKT9VgjFUkuGbNMfVGOjGiUhnQN/A84ORkx
	 VLfP1ow3UN4Xh1V/KLTs63K6kUasFyMQ2Buq5Yve337yc1ZYzj14wdMn+99EnSl9FjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=bsrpBZqLIbE7S46bvVepyW7/Qh4t/c/oxfhaSfO55jI=;
	b=XBCfKh404N0WxVQxrPC0An2bHHDCWhPI9VEYP3zeZ6Bzsnlncl8/lKd9fYuxFntXiU1o
	 dgoImiwMnqWLlTdkJz6NeV6Q0Punh9XOEqK5KZrCpuxZr5aDtffnYpTePxDBiKudnlC/A
	 saFlWgHNFIAXB/KdWXv/GmmEJE0rg0z8uwc/Jkj8TsGjoiARJrk1eQldTRRqBXin8mrKa
	 t82vIjBA/G+vepojFyNRhWssw+c57oUHtetNC8TMMgagH8BRg3gy/caQqZtBTWfylQSCg
	 vVa3n+vWrnXzCz1gPv9ha9o9vDrfzxe47Nv1yNhC1goBxIRMqssLcoQyyzqBN/tWL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=joa6D9x0;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4446606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 21:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4446606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=joa6D9x0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798753464; x=1830289464;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=bsrpBZqLIbE7S46bvVepyW7/Qh4t/c/oxfhaSfO55jI=;
  b=joa6D9x0i8soa4F3c3C+D14eh4+5ztLeifGWCWcMLmTraK2M5Ngtgs7/
   ZqiPsqKeXw2WG4mAdiJVIfwLbI4DMseC1GTQL5T0i88AHEGmJpJtWJvvC
   iYewNBbUsyzSbh+n5If4RPhwHbDAd9rrFLFpRFJQPoEYqiv5I9ZePgm4n
   wzizXWOFerPLnvF/HAZZR54M8tN87CpKKIKx3wicSBqKVrNdKwmBxPzLS
   LKm3KsowYLhrgrq2s4bmXrwmQsBmIPf2+5qP5l4l+el+kuh1g2Rt87G3+
   w/XLVmjVkQGj4JGc6jx+4U1ShsRqQJ4vaCITB+50ChseVsB1Wj9is2Odo
   Q==;
X-CSE-ConnectionGUID: jQX2tTPkTwiRVD+b2YA/+A==
X-CSE-MsgGUID: HDVfKLouQPOyOLE84stAxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7598964"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7598964"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 13:44:24 -0800
X-CSE-ConnectionGUID: 678hrf+/ToyX/e/iJwNCEw==
X-CSE-MsgGUID: TaOvqUCbRIS75K5Rqv/klw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20823510"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 31 Dec 2026 13:44:21 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjNwZ-000000000cl-1Jto;
	Thu, 31 Dec 2026 21:44:19 +0000
Date: Thu, 31 Dec 2026 22:44:09 +0100
From: kernel test robot <lkp@intel.com>
To: "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20:
 pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261231224310.ygcBh58B-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 5fde66fb43d806709909d97382bc952d0136b544 drm/xe/pf: Provision VFs under mutex
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231224310.ygcBh58B-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5fde66fb43d8 ("drm/xe/pf: Provision VFs under mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231224310.ygcBh58B-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:61:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:123:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:397:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +43 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

    35	
    36	static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
    37	{
    38		struct xe_gt *gt;
    39		unsigned int id;
    40		int result = 0;
    41		int err;
    42	
  > 43		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
    44	
    45		for_each_gt(gt, xe, id) {
    46			err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
    47			result = result ?: err;
    48			err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
    49			result = result ?: err;
    50		}
    51	
    52		return result;
    53	}
    54	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

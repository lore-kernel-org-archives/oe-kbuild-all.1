Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738459;
	b=hDrezJX/XDCwrqgvALFzs1nWYdcQv6f55F7JwCnfdgfLBBqop5K/dlSdtnlwkTlwN5vz
	 1sp97qVX+wJdbbazFFaD8CYqpe2qK9m8hC6sCtf2fkG0jSU15AdCXmwnmsbidSMe2PzNy
	 r5gEojmBnmgnC8w/sSUXT8ncxlPC2hY/nHwx1HHEsO7wjhMdsxSoFFtQadxZbtSESWwxl
	 pFkX8rdHj4OWLUmCr1sm5Y7LUA20fRWNn53KhXmdazKvpOUyJ2AxrDzaYdGVC8LTrjbQ6
	 Y/NgmhewQLHXHKqVYu39JOrq9h2mSbQUQHH0Xr3w2tKSfMtz0YG3kzsQPxhfdVAgeig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738459;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=gubMZinSuH/KGKn2VosNKoPuCoIg6m2F4wJuTsK38JI=;
	b=u2N8VHdME4wKDuRmhrX2JyRdR0lK7rTmCX6F81r7nRNCkGrjksGvfPQfLhsx4mEg5gvc
	 ZIStcCuLXWoxt37vDa7aRotJqj9UKbAvHNtpIWwL9k1VSFrdaWCmMcCiPVAI5MjK6Y6Ur
	 qPVK9FHwIQKUOKSzzioUAQ2P0DspO475h3Ipf+1tGAGqH8Fxxez0ynem/JCuubudaxdMf
	 7KGBZubHWg16bXww7vVBzkYWAPShRGRC78leLn9Wds96Eo1Utqskak5VSxnnjgBDYEttW
	 qSeyonPhttt4IWp2VO9lsMdak4DZBRBSRzdGcWG7xUeAqF65e48u2V7Ek9UTK4LwYjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URzFzCtE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E17606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 17:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URzFzCtE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798738458; x=1830274458;
  h=date:from:cc:subject:message-id:mime-version;
  bh=gubMZinSuH/KGKn2VosNKoPuCoIg6m2F4wJuTsK38JI=;
  b=URzFzCtE5aCuJChWrIpj+Kk3SHhvq6idpAG/r7rps8tFbdisuEItKR1s
   09Uzl6LAp7DPQnaJLZgYEamQGnehH4d+3Cdh59ZNzG8seMtQTpaxwlHET
   zvJNTyuTMk8yz2ZhF/GPsdjsl0Xr6I7LeUVjC+gptHLwXQQPZXzrWcOmP
   ldgBEApyyaWvpVBns1wz1OGygIon/bwck+W1RXih4jc6ikiegl7nfwTms
   VkCK1SuhdqsyQ7d4f7RVEYxcgWKb5vdjqsnUZgnJ/Pigj7ine1WoBCYKY
   qVQjc8zWRoxGykDmieiEK4d6Xqir2SUf9wq7cx2jaZIAOYn+FqLwlL8oI
   Q==;
X-CSE-ConnectionGUID: DXxUoMZcTrGDztiHy54BBA==
X-CSE-MsgGUID: BMfpOsyvTB2nYFO6ZTq8sg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7631700"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7631700"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:34:17 -0800
X-CSE-ConnectionGUID: ksZsJ3M3T5uYDc7tJgC5hA==
X-CSE-MsgGUID: WSRQK5bDT96HAqFLyd1U7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21435497"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 31 Dec 2026 09:34:16 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjK2X-000000000Wd-419V;
	Thu, 31 Dec 2026 17:34:13 +0000
Date: Thu, 31 Dec 2026 18:33:33 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20:
 pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but
 lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261231183247.HMepPKhQ-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 86753d67f43b53806c823a17bfd599f5e102916b drm/xe/pf: Split the bulk priority provisioning function
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231183247.HMepPKhQ-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 86753d67f43b ("drm/xe/pf: Split the bulk priority provisioning function")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231183247.HMepPKhQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +387 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   378	
   379	static int pf_bulk_apply_priority(struct xe_device *xe, u32 prio)
   380	{
   381		bool sched_if_idle;
   382		struct xe_gt *gt;
   383		unsigned int id;
   384		int result = 0;
   385		int err;
   386	
 > 387		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   388	
   389		/*
   390		 * Currently, priority changes that involves VFs are only allowed using
   391		 * the 'sched_if_idle' policy KLV, so only LOW and NORMAL are supported.
   392		 */
   393		xe_assert(xe, prio < GUC_SCHED_PRIORITY_HIGH);
   394		sched_if_idle = prio == GUC_SCHED_PRIORITY_NORMAL;
   395	
   396		for_each_gt(gt, xe, id) {
   397			err = xe_gt_sriov_pf_policy_set_sched_if_idle_locked(gt, sched_if_idle);
   398			result = result ?: err;
   399		}
   400	
   401		return result;
   402	}
   403	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

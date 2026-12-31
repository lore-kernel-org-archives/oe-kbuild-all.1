Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734738;
	b=HD4MPvHJWBPyefTPTo/+fCNKbXDzXpV4UQHOkelPgy2ayLWpg1xvWXEts1sy6jJ/MucP
	 ojdnmemhclvNkoMbdaiwzlbbYRbcyUiBdTj+E/dUoO4h2g29rfxKIj42kn/pbUw22IR2F
	 ng/u/gO3r5OQbR9xLKKQXEGFe+0MzhEh6ia/OFKQL/tcrFHCg9C+4X75xRl/NfPfE+bO7
	 c2lmKajKA+qKdJCWURcGoGzOOctAh1Yw5sG/26f7Jl9BYgJ9yFjUkWiKYBDN1bu9p8z5N
	 cQIwcSfLNp+sysKfip004RezUf6wgr42hMULTJk7H1XLjpd7hnJ8vWdXpmWUU7bqMSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=8C6EpS9SN/0+gsW4OMiYq7M0O9RwbWgtJGFovGZTiCs=;
	b=eADZ5XAHlFnDrUs/3GKpmkUidEt6qn5AxA5CSkkLfEs85F2J0+2MnfNBJt7LruCD22FR
	 MJiEa4fixljxESUhsCYEnhE91FY8qSG8tOEPrFhOIgf0/B9Sw7XicTlkMMeTvrsOrk9F1
	 tvfDw4swjHeUTD3ifTcShw3ghKg2l6pDvddymg8DiWGWsmllbyy1D7yuLOFDeUFgBzjgS
	 9l2SC4FV1d5jPbWswD4vwwwuFbjb44EfLJ7kFv7wvRMVUWlkKjK5OZsaIrCzvFIHdrer0
	 ilN0v8JzhNfH55U77gjcXA2chtwRr0Mt+/GW5dyb/Rt3NrP1/+MriE9aSM40eodVYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELKDYd6M;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25614606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 16:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25614606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELKDYd6M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798734737; x=1830270737;
  h=date:from:cc:subject:message-id:mime-version;
  bh=8C6EpS9SN/0+gsW4OMiYq7M0O9RwbWgtJGFovGZTiCs=;
  b=ELKDYd6Mp5WFNQ5my6LD0f30gU2u/YP246KNL3j7AB9XqqGzGDkrqD4l
   8Sodh/GEL8B3fkrgNXiVRMBcjEpT+cFPDj0q6ohfxBvN/lu14MsUyC+jz
   z/eYD/FlNW3EJn0zEDabSRwnKxqcRxGBoaEbJu7k7Z8zFLg/Rw3QqEjYq
   g1endOsQ5dD8Y41Mc77gePz5575FIAp/3SvyDS/jMHe5V6NcBv9vRslXd
   9tjuv+qYRHSF/9Vj18CztvUO2oF9imU0wVDXEIPnpKL+Ac2RGXk3dyL2s
   ExmNE1KNINYZMN44WdgPIHspFeuTBR0+zctsLAzulI5Yy5Zcq2ThtqAiF
   g==;
X-CSE-ConnectionGUID: wvhAguAnTuGqgievfbfr7w==
X-CSE-MsgGUID: WoaJbFQ9SCqyiUFL2oMiug==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7539296"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7539296"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 08:32:16 -0800
X-CSE-ConnectionGUID: i3WD8crGSl+sal6dgCOaZg==
X-CSE-MsgGUID: H3kA/SSFRnimZ3ogQb8Xqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="22889256"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 31 Dec 2026 08:32:15 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjJ4W-000000000Vb-11PU;
	Thu, 31 Dec 2026 16:32:12 +0000
Date: Thu, 31 Dec 2026 17:31:27 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20:
 pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but
 lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261231172141.KoDfIVU6-lkp@intel.com>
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
commit: 0e7ec97519448489a01af4a87453e1e6671aba8f drm/xe/pf: Move locking to xe_sriov_pf_reprovision_default
date:   3 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231172141.KoDfIVU6-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0e7ec9751944 ("drm/xe/pf: Move locking to xe_sriov_pf_reprovision_default")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231172141.KoDfIVU6-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +115 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   107	
   108	static int pf_reprovision_default(struct xe_device *xe)
   109	{
   110		struct xe_gt *gt;
   111		unsigned int id;
   112		int result = 0;
   113		int err;
   114	
 > 115		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   116	
   117		for_each_gt(gt, xe, id) {
   118			err = xe_gt_sriov_pf_policy_set_sched_if_idle_locked(gt, false);
   119			result = result ?: err;
   120			err = xe_gt_sriov_pf_config_set_exec_quantum_locked(gt, PFID, 0);
   121			result = result ?: err;
   122			err = xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, PFID, 0);
   123			result = result ?: err;
   124		}
   125	
   126		return result;
   127	}
   128	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841718;
	b=lm1sVWScdOlCglOQDeX1F6arONCV2tWuA2qh83KfbcNHB/ueh6X3/3TVnE/qXBH8qnQJ
	 49W3Q3Hl+7ulkg8aKr9I+V/jH+CUtGPRcB7IhBrMfUfdTqnljLmFGf7WfOvWLzgHm6ScF
	 IKmVlHNPPNwsMSCqK+eanayd95Zu5ClQlcWpzpiSg+9EcU40BWWLDL7kvri4VcqmHb9LN
	 7e3KsmCwVmlAnoVg7QsEP1nRMlnGDbhMSTYtCo8c4A0IxMKVJYpgKxNaVKtCo9Z4jSz6S
	 VOhjV6f1sc3Yubn3f0RbPT4ho1j/PQC5/w2V+cmbJGzBYVINWhoY1KVk+ZAEQgGKrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841718;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GXxdqkb69MZL0aL06zsU1hCHXG0G3EYz9VKguv+KDx8=;
	b=4ueFiweS1KiuZ7cAcg8ZFJX3JRr8FbfFjZFuYdl1TnbJQa9ZATVC9Kh0Mz5kFaMQyeIa
	 O8fD20o2j06MuZFGUjiVC3W4VSnR3gi1ZUhSNC7WOlBzwnuAFD6bMPixM5sV41FHBIQBP
	 QDV03eR82x/32MCRnjp670KEMPwd/dmu+vsN8jkEZwADSvhveEmk7qWtDRv/nyW6H/8f0
	 wFavVpe/Akba6h52A+6dU6emDuEHtn/dpjrZ3KmnzQxEVV5gMyKSKdcKIB1332fgXfu+/
	 A5qKT8ZYos1wtqVjcB53ERgUDe1APrnITfzZuSTMMiXmkmoPcD9AfbmW6iHyHteJm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a0OHF01o;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2220B606A32F
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 18:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2220B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a0OHF01o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796841717; x=1828377717;
  h=date:from:to:cc:subject:message-id;
  bh=GXxdqkb69MZL0aL06zsU1hCHXG0G3EYz9VKguv+KDx8=;
  b=a0OHF01oFgMC+ZOmCvs2jOIyZ+gVaMWay5lrVtdO8iezCQ5PZtM/Nvdn
   vITli8+xX0a4mIgrzVI/LM/32D+MCdYQ423/B8EpwBnKvyFasXc+4225e
   9cz9McbsddwaJ+Uh2MZ6yPBImLZh4fAiwuCpvb854vYWmdoyx+uH3/rN9
   5bmu674fFax7ELK7587ktGQBdcBqplzJULHCo03PjFguhziE7eEJnhVVR
   dmAKBmUdpkiJadsGYln+gpaK7Z3hAxUkYhfxY5FB3VWFZ7N4w2G7x8TTM
   KnArq8oSomlQXkSI08SjG+/dayQy2Xp3yE85LidXjKotr5JAXRmrB90w8
   A==;
X-CSE-ConnectionGUID: 14wVN2HgSyy9jgkuh9gAWw==
X-CSE-MsgGUID: PDLWf+RmRrOd3A/OMZ2jxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5869264"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5869264"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:41:56 -0800
X-CSE-ConnectionGUID: crGvcWUGSNumb2ahNEPmlA==
X-CSE-MsgGUID: ewW46BrMRbmx4oYlibI/ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15254255"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 09 Dec 2026 10:41:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbMbx-000000001JX-1Yn9;
	Wed, 09 Dec 2026 18:41:53 +0000
Date: Wed, 09 Dec 2026 19:41:50 +0100
From: kernel test robot <lkp@intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jirislaby:next_master 98/240] mm/alloc_tag.c:548:72:
 sparse: sparse: incorrect type in argument 2 (different address spaces)
Message-ID: <20261209193734.4glD9Kfo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jirislaby/linux.git next_master
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: cab936f1335402714faa028c40254983798302dc [98/240] Merge branch 'fs-next' of linux-next
config: m68k-randconfig-r2307-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209193734.4glD9Kfo-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209193734.4glD9Kfo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209193734.4glD9Kfo-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/alloc_tag.c:548:72: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void [noderef] __user *arg @@     got void *arg @@
   mm/alloc_tag.c:548:72: sparse:     expected void [noderef] __user *arg
   mm/alloc_tag.c:548:72: sparse:     got void *arg

vim +548 mm/alloc_tag.c

dafe4808839320 Abhishek Bapat     2026-11-04  528  
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  529  /*
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  530   * Entry point ioctl function for /proc/allocinfo routing requests to fetch the
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  531   * layout content ID, seek to a specific tag, or read sequential tags.
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  532   */
d7c2fa638f9625 Christian Brauner  2026-10-30  533  static long allocinfo_ioctl(struct file *file, unsigned int cmd, void *arg)
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  534  {
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  535  	int ret;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  536  
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  537  	switch (cmd) {
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  538  	case ALLOCINFO_IOC_CONTENT_ID:
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  539  		ret = allocinfo_ioctl_get_content_id(file->private_data, arg);
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  540  		break;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  541  	case ALLOCINFO_IOC_GET_AT:
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  542  		ret = allocinfo_ioctl_get_at(file->private_data, arg);
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  543  		break;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  544  	case ALLOCINFO_IOC_GET_NEXT:
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  545  		ret = allocinfo_ioctl_get_next(file->private_data, arg);
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  546  		break;
dafe4808839320 Abhishek Bapat     2026-11-04  547  	case ALLOCINFO_IOC_TOGGLE_TRACE:
dafe4808839320 Abhishek Bapat     2026-11-04 @548  		ret = allocinfo_ioctl_toggle_trace(file->private_data, arg);
dafe4808839320 Abhishek Bapat     2026-11-04  549  		break;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  550  	default:
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  551  		ret = -ENOIOCTLCMD;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  552  		break;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  553  	}
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  554  
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  555  	return ret;
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  556  }
1d581ab2348cdb Suren Baghdasaryan 2026-07-08  557  

:::::: The code at line 548 was first introduced by commit
:::::: dafe4808839320a70ad73b81a1dc7f166bc882e6 alloc_tag: introduce IOCTLs to toggle allocation tracepoints

:::::: TO: Abhishek Bapat <abhishekbapat@google.com>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

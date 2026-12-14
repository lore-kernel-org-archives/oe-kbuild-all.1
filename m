Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236524;
	b=2Jpf+u2wqeHXNAiJ66sHwpm/Dqzw5L95gUYx0RsLrR1YXe0QGuj982IVDmd25BOZsrfr
	 b1pZQuuQh1qQY1LZpWRn0USyfNObTTB3wfmkkTVs9p4IgRogV88ONR7form4S8HIw5wjA
	 CmewKa45C1jeZdJhYFkrdi4TfvlD3W8PshH6nH+46tcX9NgYNrg3uItmEK5+SH/rRHwtI
	 2mAE/ephRFLaSYz3jzY2oKCTZyBWLKKGAc9Gc5WapwHjNwHN5O72dGCXxHyS5+55TtM0t
	 CT0i98J5IWEQTSphJnEuOK5oF+14teVfVnCkBsBtshmuHUvYO0qryKDyuqLb2yXMNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236524;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Xe9RRgy9GliUomYFMPvKrCnc8IKn29MBc0QRgbDW4UE=;
	b=KtKmDfyFFnEX1ifrvWJ5LF6OCnmfG+7orAtc1awuirIIliXcdBqmnuI4oErHdPjdIGvx
	 FS1LRjfNT+8iMQGdJGcyas6eNXw5N/iaYJSpVCzLt86XwEeLtO0x2SP5s03z5UR9ANdlF
	 /BOFC0DXSgpIU9N6O3noX44Zn7RrLp3gs2S+MWiIU6uzmEpw2yM+sYGpJEajBDsaD4W01
	 FEET+OhhUm0tBV90qXSpadCq8FcBVCFwoEGBh+Z4j0655otXQFAto6xJzgN0sYTAqs3OE
	 +dFEcbk4vSu6mOE9R+dpUaDR4Q1NlxiL//f1piVLahTXjyldw5embRGshYS8aGPSuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dIetg8j3;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2667E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 08:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2667E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dIetg8j3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797236523; x=1828772523;
  h=date:from:to:cc:subject:message-id;
  bh=Xe9RRgy9GliUomYFMPvKrCnc8IKn29MBc0QRgbDW4UE=;
  b=dIetg8j3qH5Nwryt3xeI20D6xNnGoFBV3Zp4uigBVF+LiE9Jdko/PEWr
   h3b/jagjg5Z3gK2HgwCcnHQ1HF8kZY+uyuw0TSJ0bkzTASbl85AHHD8AL
   x8YOjhQnAWaAmUKd0aCE1+fjTQyDorzmwtaGnmSj4aLOaXoRLix9H6+6G
   0l5bn8DpLc16fxghHp4L7+PoEOVer++LIQIrDV5Fxlh3BaQlsbhyNx/5t
   3Qws95FWwwUAvuBVcJmIHIsGKpHgQRXxyFFT+xsI+mRngTWJmZhtBtCaX
   0VjKtPwCzMRzucWsowDUCjHOZCpmGqcDj7U3b36uSxI8ej9Kp4PLdYvAx
   w==;
X-CSE-ConnectionGUID: 4QyRec+IR+20Pewrhx8Jjg==
X-CSE-MsgGUID: d5UvnVB+T0igR41bhhMKMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6221431"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6221431"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:22:02 -0800
X-CSE-ConnectionGUID: d2X+Tv3vScOjW6hjSpveNw==
X-CSE-MsgGUID: zQP54RGTRomKuvYDdOvwvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18275353"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 00:22:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd1Jm-000000002ov-4Bz7;
	Mon, 14 Dec 2026 08:21:59 +0000
Date: Mon, 14 Dec 2026 09:21:27 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 0/25]
 kernel/power/swap.c:645: warning: Function parameter or member 'data' not
 described in 'compress_threadfn'
Message-ID: <20261214091652.A9Gv3kuc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Nikhil,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10-arcvm
head:   3feddb3494a9fdc8d327d6ffd8eb7ea069c42ab4
commit: 31414b7c10febdb2006bacd5de9de2f63785ac58 [0/25] BACKPORT: PM: hibernate: Rename lzo* to make it generic
config: i386-randconfig-2000-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214091652.A9Gv3kuc-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214091652.A9Gv3kuc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214091652.A9Gv3kuc-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/power/swap.c:95: warning: cannot understand function prototype: 'struct swap_map_handle '
   kernel/power/swap.c:122: warning: cannot understand function prototype: 'struct swsusp_extent '
   kernel/power/swap.c:177: warning: Function parameter or member 'swap' not described in 'alloc_swapdev_block'
   kernel/power/swap.c:197: warning: Function parameter or member 'swap' not described in 'free_all_swap_pages'
   kernel/power/swap.c:541: warning: Function parameter or member 'handle' not described in 'save_image'
   kernel/power/swap.c:541: warning: Function parameter or member 'snapshot' not described in 'save_image'
   kernel/power/swap.c:541: warning: Function parameter or member 'nr_to_write' not described in 'save_image'
   kernel/power/swap.c:585: warning: cannot understand function prototype: 'struct crc_data '
   kernel/power/swap.c:601: warning: Function parameter or member 'data' not described in 'crc32_threadfn'
   kernel/power/swap.c:627: warning: cannot understand function prototype: 'struct cmp_data '
>> kernel/power/swap.c:645: warning: Function parameter or member 'data' not described in 'compress_threadfn'
   kernel/power/swap.c:891: warning: Function parameter or member 'nr_pages' not described in 'enough_swap'
   kernel/power/swap.c:958: warning: Function parameter or member 'handle' not described in 'release_swap_reader'
   kernel/power/swap.c:1062: warning: Function parameter or member 'handle' not described in 'load_image'
   kernel/power/swap.c:1062: warning: Function parameter or member 'snapshot' not described in 'load_image'
   kernel/power/swap.c:1062: warning: Function parameter or member 'nr_to_read' not described in 'load_image'
   kernel/power/swap.c:1114: warning: cannot understand function prototype: 'struct dec_data '
>> kernel/power/swap.c:1131: warning: Function parameter or member 'data' not described in 'decompress_threadfn'
   kernel/power/swap.c:1567: warning: Function parameter or member 'mode' not described in 'swsusp_close'


vim +645 kernel/power/swap.c

081a9d043c983f Bojan Smojver  2011-10-13  640  
081a9d043c983f Bojan Smojver  2011-10-13  641  /**
081a9d043c983f Bojan Smojver  2011-10-13  642   * Compression function that runs in its own thread.
081a9d043c983f Bojan Smojver  2011-10-13  643   */
31414b7c10febd Nikhil V       2024-01-22  644  static int compress_threadfn(void *data)
081a9d043c983f Bojan Smojver  2011-10-13 @645  {
081a9d043c983f Bojan Smojver  2011-10-13  646  	struct cmp_data *d = data;
081a9d043c983f Bojan Smojver  2011-10-13  647  
081a9d043c983f Bojan Smojver  2011-10-13  648  	while (1) {
981a31b7547af4 Hongchen Zhang 2023-11-16  649  		wait_event(d->go, atomic_read_acquire(&d->ready) ||
081a9d043c983f Bojan Smojver  2011-10-13  650  		                  kthread_should_stop());
081a9d043c983f Bojan Smojver  2011-10-13  651  		if (kthread_should_stop()) {
081a9d043c983f Bojan Smojver  2011-10-13  652  			d->thr = NULL;
081a9d043c983f Bojan Smojver  2011-10-13  653  			d->ret = -1;
981a31b7547af4 Hongchen Zhang 2023-11-16  654  			atomic_set_release(&d->stop, 1);
081a9d043c983f Bojan Smojver  2011-10-13  655  			wake_up(&d->done);
081a9d043c983f Bojan Smojver  2011-10-13  656  			break;
081a9d043c983f Bojan Smojver  2011-10-13  657  		}
081a9d043c983f Bojan Smojver  2011-10-13  658  		atomic_set(&d->ready, 0);
081a9d043c983f Bojan Smojver  2011-10-13  659  
081a9d043c983f Bojan Smojver  2011-10-13  660  		d->ret = lzo1x_1_compress(d->unc, d->unc_len,
31414b7c10febd Nikhil V       2024-01-22  661  					  d->cmp + CMP_HEADER, &d->cmp_len,
081a9d043c983f Bojan Smojver  2011-10-13  662  		                          d->wrk);
981a31b7547af4 Hongchen Zhang 2023-11-16  663  		atomic_set_release(&d->stop, 1);
081a9d043c983f Bojan Smojver  2011-10-13  664  		wake_up(&d->done);
081a9d043c983f Bojan Smojver  2011-10-13  665  	}
081a9d043c983f Bojan Smojver  2011-10-13  666  	return 0;
081a9d043c983f Bojan Smojver  2011-10-13  667  }
f996fc9671d088 Bojan Smojver  2010-09-09  668  

:::::: The code at line 645 was first introduced by commit
:::::: 081a9d043c983f161b78fdc4671324d1342b86bc PM / Hibernate: Improve performance of LZO/plain hibernation, checksum image

:::::: TO: Bojan Smojver <bojan@rexursive.com>
:::::: CC: Rafael J. Wysocki <rjw@sisk.pl>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

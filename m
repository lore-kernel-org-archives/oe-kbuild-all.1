Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018809;
	b=Ibr9tVZTmG1WumuVcDdSPoN67I5i1uWnkNn89sVAEAacFHNto+Mn3xzWXol3qluR0Em6
	 YNDWD2xNTMMEdB04Ms3FB/sNpmAh52PPVn5xWWRs9KFwokcDSpU0tCClXsqrIi1TZehXG
	 3mtiNapl2UsDYqOnlLVXBx36okHrOFEVz3SybC+DQuunXIjcHZ4N5oVafum3aezvT57lk
	 rWIi8gv58fY1m7d37dSjY635BE+9AfgA3ryjRqQmckG3ABfEf9pxmg0jpuiXc+txJhXAp
	 Lu/5fYR3soNbP9kH0Xpm6bjJ7VHohxBfVIlldmw8M8q81s55qhBA2fBV+xAS/s++eyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DWPnKIGNVR53lw4KmAwkcH1AIOIPXk6+0QTrWMRT9K8=;
	b=5m/Z+9H6+MbotZ6GIL/fG+TdFWYFmAvGy8h1h7FhheAZmER37RUDfs6C+C8zsm2EifZz
	 0LIXIEYxGJ0O/4zOZbUYL7Y6RDZIStvj68ObfIpPBtUW7bdKFo0H+3UYEmduzhNJPpjr4
	 EorInG0HeyvYj5wEOiaPYJyAY1HIb7Q4WoqkED7KSotJAqZecRrQZnJG2rQsf6TzQnQ6U
	 6f/aFTg5FA6H6viYmor6eTnpSnixPoPqrGaGv1/qavaQ+1XIM7C86Tph+SLpH/+jgkiTC
	 Fb45nsniiILKqutojLHfpvAgxI9Q8hlNE3ywsdxEVwuuCHwJtn0jVoys3vN+H7Pudmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iBNO5oAB;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C30A606A330
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 06:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C30A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iBNO5oAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796018809; x=1827554809;
  h=date:from:to:cc:subject:message-id;
  bh=DWPnKIGNVR53lw4KmAwkcH1AIOIPXk6+0QTrWMRT9K8=;
  b=iBNO5oABrDEi2gc5PHlxRuNXTtQYwaQSlmCcFPayNO3gGQ46XP9kqNkw
   39a3MsiYUmzpujy9uUT1LSZiurtMkuwPIRHwqjouN5j1GXMaJV0T3XTGP
   Ye//kbYl6do7YP9AG7l1YE/j4TZ5tKyagJtCUUQf+GLTeYVNmxNrPuEJr
   pH8ro6wuhDH7ti1C2I6HvLAmFvHsVzqb6R2TJeLc98fTjXU+FtZRrgMPz
   vqUd5A0mnprKWGlcQXPpHKSFmX/Ykx5pvf0hfwL8uW0FtmDHb9pjzsjx3
   uzpH1UIWPHzklmNbesyl5NNlZV3U9PeCZUVIkQ7vDkseGlcs1l76wWcNe
   Q==;
X-CSE-ConnectionGUID: HEA88d91Qk2VQBX0iX2s9w==
X-CSE-MsgGUID: jZnhe/mSQlunM6QzZod4JA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4832630"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4832630"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 22:06:48 -0800
X-CSE-ConnectionGUID: swCv0yQiR9KvNhyi8CSlew==
X-CSE-MsgGUID: NUYN0jcWS12BZWAtgi0iVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13085929"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Nov 2026 22:06:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXuXE-000000001I6-22lR;
	Mon, 30 Nov 2026 06:06:44 +0000
Date: Mon, 30 Nov 2026 07:06:08 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 0/6]
 drivers/md/dm-user.c:539:5: sparse: sparse: symbol 'target_poll' was not
 declared. Should it be static?
Message-ID: <20261130065649.nWP3zjQQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10-arcvm
head:   9c511df3c4e8efdafd8096fd3e82040c7fa4edbe
commit: 83bf345abc0bc06b98e906bfbb120a52446e1c43 [0/6] ANDROID: dm: dm-user: New target that proxies BIOs to userspace
config: i386-randconfig-2301-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130065649.nWP3zjQQ-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130065649.nWP3zjQQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130065649.nWP3zjQQ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/md/dm-user.c:525:6: sparse: sparse: symbol 'message_kill' was not declared. Should it be static?
>> drivers/md/dm-user.c:539:5: sparse: sparse: symbol 'target_poll' was not declared. Should it be static?
>> drivers/md/dm-user.c:544:6: sparse: sparse: symbol 'target_release' was not declared. Should it be static?
>> drivers/md/dm-user.c:565:6: sparse: sparse: symbol 'target_put' was not declared. Should it be static?
   drivers/md/dm-user.c:578:16: sparse: sparse: symbol 'channel_alloc' was not declared. Should it be static?

vim +/target_poll +539 drivers/md/dm-user.c

   524	
 > 525	void message_kill(struct message *m, mempool_t *pool)
   526	{
   527		m->bio->bi_status = BLK_STS_IOERR;
   528		bio_endio(m->bio);
   529		bio_put(m->bio);
   530		mempool_free(m, pool);
   531	}
   532	
   533	/*
   534	 * Returns 0 when there is no work left to do.  This must be callable without
   535	 * holding the target lock, as it is part of the waitqueue's check expression.
   536	 * When called without the lock it may spuriously indicate there is remaining
   537	 * work, but when called with the lock it must be accurate.
   538	 */
 > 539	int target_poll(struct target *t)
   540	{
   541		return !list_empty(&t->to_user) || t->dm_destroyed;
   542	}
   543	
 > 544	void target_release(struct kref *ref)
   545	{
   546		struct target *t = container_of(ref, struct target, references);
   547		struct list_head *cur;
   548	
   549		/*
   550		 * There may be outstanding BIOs that have not yet been given to
   551		 * userspace.  At this point there's nothing we can do about them, as
   552		 * there are and will never be any channels.
   553		 */
   554		list_for_each (cur, &t->to_user) {
   555			message_kill(list_entry(cur, struct message, to_user),
   556				     &t->message_pool);
   557		}
   558	
   559		mempool_exit(&t->message_pool);
   560		mutex_unlock(&t->lock);
   561		mutex_destroy(&t->lock);
   562		kfree(t);
   563	}
   564	
 > 565	void target_put(struct target *t)
   566	{
   567		/*
   568		 * This both releases a reference to the target and the lock.  We leave
   569		 * it up to the caller to hold the lock, as they probably needed it for
   570		 * something else.
   571		 */
   572		lockdep_assert_held(&t->lock);
   573	
   574		if (!kref_put(&t->references, target_release))
   575			mutex_unlock(&t->lock);
   576	}
   577	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079872;
	b=eZE3Rae7SZS6vp7++bPvqNrutmY+ojQqSciAxwQa/Z9yMLNRNxEb9Nn/YDUekp0O9H+A
	 TqHNTwc7MBk2nR4XZ8dV1o4yGUcFSgtbonUvcwuqn2g6+9HvTHZbt1e9/xnaYMzxkFYOv
	 N0As9kfD+k1teaqLar5Mwy9PX+gOLQpdtetRVv/xCUKUUIce4d6Ucpdume95N7Bmwxxbn
	 0jE1TAgY4hrf+f5BxOLkY1jHkuUsomvO8j2S1VPHyEh9XQtg9l0QcMVpM3z5r9jOJSqk4
	 LYWIHpfeEZnNHg+MH1wVbJ8Q3paKQMd5YqHT2CeLDd5y22r5kqjpLDHDGpIb4zacLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079872;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YiwhbK+kdczswPT6xr3KLyu5yiW01jlsu2USr2NOk70=;
	b=bNX6IIUSYakPn5+an/uXV6/8VAnd6q1BHVwytvB+aW7k1PaoUtS8t0guY4ByQP5XFzOD
	 GRXCfr8cM0NzJ/9n3JT4T4YGvpqqTHR4EcLj7D6XErce9IHlvUZcvaiPougNbyc5wnwq5
	 NCmJVlV/dqpiSdq3MfhWkixTY7UTEKgy9BU3kCQxoKHy3RoY7+2t4yRluJxbxTHd2qiJB
	 KCcYFLUvIQYoIb1CJH4BkDfQav3k7J6AyMa7qYeBSrwIiYzkEwMfGAg4gL6kSZlLrseST
	 7HL5n0OR7ZtccB4tbsP1RX5BrK5a5n8RmlTUuxZD89n5WJ0krUuE+DqJhxvQYd6iniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KJI6STjz;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10977606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 02:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10977606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KJI6STjz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798079873; x=1829615873;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=YiwhbK+kdczswPT6xr3KLyu5yiW01jlsu2USr2NOk70=;
  b=KJI6STjz8u23odxPfxFaPkn49DgvgKtOWtLBgszdXwJYlWLkHVL2LC47
   gIklR9a8DQcO9JcpxWl24JP+aOM1QvMsacqfKUFUZe4oo45JAETDzcEXw
   +D5DNvHx55mab6tTQiLvTHwO4vq8CPk35VvTzYB7XccX0F2mKK+EFqhwp
   RPIlIsOjU1TOoRJ28MtstGbYmJUJOYlWLTiHrWk06N++u30aVfCx9ZpBh
   +A5NtBL0PzvEiNoFWR4K9ztoX1k1yKBZKKoptEn70z+UVIyneerB15nyY
   GbhXyOgbo6n3puoRN1bXy/mXiGkIhtLdkZNuRVipEDHmADXvA0wTzXzOV
   g==;
X-CSE-ConnectionGUID: NWs7kDqwS4OEVea8drOYjA==
X-CSE-MsgGUID: w2HrcpzrSS2acnT0MYJugA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7061241"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7061241"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 18:37:52 -0800
X-CSE-ConnectionGUID: 0Yjlh4IkQ8WnGGQVrQfHmA==
X-CSE-MsgGUID: UJ2MyKk2Q3+1XbHVWZbSSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19712321"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 18:37:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgYiB-000000001e3-3Q0F;
	Thu, 24 Dec 2026 02:37:47 +0000
Date: Thu, 24 Dec 2026 03:37:43 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-2025-12 1/1]
 drivers/gpu/drm/ttm/tests/ttm_bo_test.c:225:13: error: passing argument 1 of
 'mutex_lock_nested' from incompatible pointer type
Message-ID: <20261224032718.NJR2qTFj-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://android.googlesource.com/kernel/common android16-6.12-2025-=
12
head:   f6baa122fdd87ee653204e28e5f7a89abb2f87ba
commit: d8fccd9ca5f905533dc6c26cfd1f91beb8691c95 [1/1] arm64: Allow to enab=
le PREEMPT_RT.
config: arm64-randconfig-2002-20261224 (https://download.01.org/0day-ci/arc=
hive/20261224/20261224032718.NJR2qTFj-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261224/20261224032718.NJR2qTFj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: d8fccd9ca5f9 ("arm64: Allow to enable PREEMPT_RT.")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224032718.NJR2qTFj-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/ww_mutex.h:20:0,
                    from include/linux/dma-resv.h:42,
                    from drivers/gpu/drm/ttm/tests/ttm_bo_test.c:5:
   drivers/gpu/drm/ttm/tests/ttm_bo_test.c: In function 'ttm_bo_reserve_int=
errupted':
>> drivers/gpu/drm/ttm/tests/ttm_bo_test.c:225:13: error: passing argument =
1 of 'mutex_lock_nested' from incompatible pointer type [-Werror=3Dincompat=
ible-pointer-types]
     mutex_lock(&bo->base.resv->lock.base);
                ^
   include/linux/mutex.h:161:44: note: in definition of macro 'mutex_lock'
    #define mutex_lock(lock) mutex_lock_nested(lock, 0)
                                               ^~~~
   include/linux/mutex.h:152:13: note: expected 'struct mutex *' but argume=
nt is of type 'struct rt_mutex *'
    extern void mutex_lock_nested(struct mutex *lock, unsigned int subclass=
);
                ^~~~~~~~~~~~~~~~~
>> drivers/gpu/drm/ttm/tests/ttm_bo_test.c:231:15: error: passing argument =
1 of 'mutex_unlock' from incompatible pointer type [-Werror=3Dincompatible-=
pointer-types]
     mutex_unlock(&bo->base.resv->lock.base);
                  ^
   In file included from include/linux/ww_mutex.h:20:0,
                    from include/linux/dma-resv.h:42,
                    from drivers/gpu/drm/ttm/tests/ttm_bo_test.c:5:
   include/linux/mutex.h:192:13: note: expected 'struct mutex *' but argume=
nt is of type 'struct rt_mutex *'
    extern void mutex_unlock(struct mutex *lock);
                ^~~~~~~~~~~~
   cc1: some warnings being treated as errors


vim +/mutex_lock_nested +225 drivers/gpu/drm/ttm/tests/ttm_bo_test.c

995279d280d1ef Karolina Stolarek 2023-11-29  210 =20
995279d280d1ef Karolina Stolarek 2023-11-29  211  static void ttm_bo_reserv=
e_interrupted(struct kunit *test)
995279d280d1ef Karolina Stolarek 2023-11-29  212  {
995279d280d1ef Karolina Stolarek 2023-11-29  213  	struct ttm_buffer_object=
 *bo;
995279d280d1ef Karolina Stolarek 2023-11-29  214  	struct task_struct *task;
995279d280d1ef Karolina Stolarek 2023-11-29  215  	int err;
995279d280d1ef Karolina Stolarek 2023-11-29  216 =20
588c4c8d58c413 Karolina Stolarek 2024-06-12  217  	bo =3D ttm_bo_kunit_init=
(test, test->priv, BO_SIZE, NULL);
995279d280d1ef Karolina Stolarek 2023-11-29  218 =20
995279d280d1ef Karolina Stolarek 2023-11-29  219  	task =3D kthread_create(=
threaded_ttm_bo_reserve, bo, "ttm-bo-reserve");
995279d280d1ef Karolina Stolarek 2023-11-29  220 =20
995279d280d1ef Karolina Stolarek 2023-11-29  221  	if (IS_ERR(task))
995279d280d1ef Karolina Stolarek 2023-11-29  222  		KUNIT_FAIL(test, "Could=
n't create ttm bo reserve task\n");
995279d280d1ef Karolina Stolarek 2023-11-29  223 =20
995279d280d1ef Karolina Stolarek 2023-11-29  224  	/* Take a lock so the th=
readed reserve has to wait */
995279d280d1ef Karolina Stolarek 2023-11-29 @225  	mutex_lock(&bo->base.res=
v->lock.base);
995279d280d1ef Karolina Stolarek 2023-11-29  226 =20
995279d280d1ef Karolina Stolarek 2023-11-29  227  	wake_up_process(task);
995279d280d1ef Karolina Stolarek 2023-11-29  228  	msleep(20);
995279d280d1ef Karolina Stolarek 2023-11-29  229  	err =3D kthread_stop(tas=
k);
995279d280d1ef Karolina Stolarek 2023-11-29  230 =20
995279d280d1ef Karolina Stolarek 2023-11-29 @231  	mutex_unlock(&bo->base.r=
esv->lock.base);
995279d280d1ef Karolina Stolarek 2023-11-29  232 =20
995279d280d1ef Karolina Stolarek 2023-11-29  233  	KUNIT_ASSERT_EQ(test, er=
r, -ERESTARTSYS);
995279d280d1ef Karolina Stolarek 2023-11-29  234  }
995279d280d1ef Karolina Stolarek 2023-11-29  235  #endif /* IS_BUILTIN(CONF=
IG_DRM_TTM_KUNIT_TEST) */
995279d280d1ef Karolina Stolarek 2023-11-29  236 =20

:::::: The code at line 225 was first introduced by commit
:::::: 995279d280d1ef5cc349b6eafee4dccd720c99bf drm/ttm/tests: Add tests fo=
r ttm_bo functions

:::::: TO: Karolina Stolarek <karolina.stolarek@intel.com>
:::::: CC: Christian K=C3=B6nig <christian.koenig@amd.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

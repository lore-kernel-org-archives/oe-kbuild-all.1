Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323016;
	b=1NY4HVYtYTQ6N4/tZz/ijXrRM6DblbYFDOHrYFqfRGChsBXzAtC34RBJsmtxLbQSmqxp
	 Asn62hX7tyHvswCorXAQAbLkOT579XnSbrA4TlZRRpZbjI/z64wq5SFYa1DQYKpaUjxGO
	 vSkckSjmeRcQ5jLRfGYhT8DGyBogq8O/IUt3dWVW3RjZfs7JvAJoQXUbNFlAsLiLz0im5
	 pEafTSt5u5G1vIjiGuJI0cQ1fJQlosmbUDbIkUUnAt6aUAiyl2644ye1mbBW4zJCes4Dz
	 OYb5tVRJtGqHX6gvad0HgBkum8j1MO8iz3HmpT85jT/qUquZPpDA6uZL59dDOAaJBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=PKpu/15W1mW5KHTT8617woUoEsX1A8RsQLw5vf2hsN8=;
	b=E49Sp2junqM4kiqS/8a9+eeRra288EQO4WdFPYlMbzsWbVCWQQAxH4w8vd+x0CL6PGBG
	 skP991NUWop7VkKCcVF9VP0u2ySWLtnno/kZzb0pLA6WWQoy6DJZNO2uMwmxtmpWRAIoW
	 ZH3E9wxsvGPlMZodoew/hw97VvMfalAhPpcpOK3ycJSSC0sOa4ScfqtIDnVrz14vvtQ1c
	 2y9chcRyjSW51/4M1VXs4i0UCaBwCjOsNlz5dr2bagMBXpL0QuC3tOqzYf0/UVNIdcXmg
	 FaTYSCXp+Ua5lzXYeUwreqNuQMaIZ7tmK036Gz5JOqFzFQLN4c15VHAkvcj5VHJdAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YMptJH7R;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60080606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 18:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60080606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YMptJH7R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796323014; x=1827859014;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=PKpu/15W1mW5KHTT8617woUoEsX1A8RsQLw5vf2hsN8=;
  b=YMptJH7RgREgQTdO6pcA9KwV2DhTVRolM0xFWo9ke/fTepbz97Snfjga
   3Zxoi0Mlb35CbFS0sxYWonzYAh/BQtOR5f1uMQXgz6y2Sgl1frP1ugga4
   ToHCfhg3vuLZAKw+k9OEQiek4YBYtGwnnjVIk262xkATd31J4SZBJS2Vi
   lS7B2onMLe/RX05TgFbY7vt7vuBpaQp7+co8EZxPlpWLKKHf8ngkeT/+5
   v053OH+4lbSilfL3bp/PZHy/Ue2h6AVVMxeZteKMlMm3apxIAZUiSF+v8
   t0NhRhnY1cFYI/rlwJtUmYX4/eUrUELO0ZQT5wxSCZHdSFdpkI/iTJhut
   A==;
X-CSE-ConnectionGUID: DSXCztihTOmWSy1yYrcO6g==
X-CSE-MsgGUID: 0ctaVocwR82rqKlaEYu5cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5214939"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5214939"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:36:54 -0800
X-CSE-ConnectionGUID: z5RDHmaqQq6GbVvBDuRexw==
X-CSE-MsgGUID: U3NtC08jS42cfR7zzVGmyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15641597"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 03 Dec 2026 10:36:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBfl-00000001iQ5-0q5A;
	Thu, 03 Dec 2026 18:36:49 +0000
Date: Fri, 04 Dec 2026 02:36:15 +0800
From: kernel test robot <lkp@intel.com>
To: Ivan Lipski <ivan.lipski@amd.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alex Deucher <alexander.deucher@amd.com>, Jerry Zuo <jerry.zuo@amd.com>,
 Roman Li <roman.li@amd.com>
Subject: 
 =?us-ascii?Q?drivers/gpu/drm/amd/amdgpu/../display/amdgpu=5Fdm/tests/amdg?=
 =?us-ascii?Q?pu=5Fdm=5Ffreesync=5Ftest.c:826:1:?= warning: the frame size
 of 1288 bytes is larger than 1280 bytes
Message-ID: <20261204022808.dUPje71f-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 123e9515f7e05c694d8abc6f786aecd457aab2f3 drm/amd/display: Send HDMI VRR metadata in VTEM info packet slot
date:   8 weeks ago
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204022808.dUPje71f-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204022808.dUPje71f-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 123e9515f7e0 ("drm/amd/display: Send HDMI VRR metadata in VTEM info packet slot")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204022808.dUPje71f-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_freesync_test.c: In function 'dm_test_handle_vrr_transition_round_trip':
>> drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_freesync_test.c:826:1: warning: the frame size of 1288 bytes is larger than 1280 bytes [-Wframe-larger-than=]
     826 | }
         | ^


vim +826 drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_freesync_test.c

7f50f13108a4de6 Alex Hung 2026-07-29  783  
7f50f13108a4de6 Alex Hung 2026-07-29  784  /**
7f50f13108a4de6 Alex Hung 2026-07-29  785   * dm_test_handle_vrr_transition_round_trip - Test VRR on and off transitions
7f50f13108a4de6 Alex Hung 2026-07-29  786   * @test: The KUnit test context
7f50f13108a4de6 Alex Hung 2026-07-29  787   */
7f50f13108a4de6 Alex Hung 2026-07-29  788  static void dm_test_handle_vrr_transition_round_trip(struct kunit *test)
7f50f13108a4de6 Alex Hung 2026-07-29  789  {
7f50f13108a4de6 Alex Hung 2026-07-29  790  	struct amdgpu_device *adev = dm_kunit_alloc_adev(test);
7f50f13108a4de6 Alex Hung 2026-07-29  791  	struct dc_link *link = dm_kunit_alloc_link(test);
7f50f13108a4de6 Alex Hung 2026-07-29  792  	struct dc_stream_state *stream = dm_kunit_alloc_stream(test, link);
7f50f13108a4de6 Alex Hung 2026-07-29  793  	struct drm_vblank_crtc *vblank;
7f50f13108a4de6 Alex Hung 2026-07-29  794  	struct amdgpu_crtc *acrtc;
7f50f13108a4de6 Alex Hung 2026-07-29  795  	struct dm_crtc_state old_state = { 0 };
7f50f13108a4de6 Alex Hung 2026-07-29  796  	struct dm_crtc_state new_state = { 0 };
7f50f13108a4de6 Alex Hung 2026-07-29  797  
7f50f13108a4de6 Alex Hung 2026-07-29  798  	KUNIT_ASSERT_EQ(test, drm_vblank_init(&adev->ddev, 1), 0);
7f50f13108a4de6 Alex Hung 2026-07-29  799  	acrtc = kunit_kzalloc(test, sizeof(*acrtc), GFP_KERNEL);
7f50f13108a4de6 Alex Hung 2026-07-29  800  	KUNIT_ASSERT_NOT_NULL(test, acrtc);
7f50f13108a4de6 Alex Hung 2026-07-29  801  	acrtc->base.dev = &adev->ddev;
20f1647b4c3af9a Alex Hung 2026-09-10  802  	acrtc->base.funcs = &dm_test_freesync_crtc_funcs;
20f1647b4c3af9a Alex Hung 2026-09-10  803  	INIT_LIST_HEAD(&acrtc->base.head);
20f1647b4c3af9a Alex Hung 2026-09-10  804  	list_add_tail(&acrtc->base.head, &adev->ddev.mode_config.crtc_list);
20f1647b4c3af9a Alex Hung 2026-09-10  805  	KUNIT_ASSERT_EQ(test,
20f1647b4c3af9a Alex Hung 2026-09-10  806  			kunit_add_action_or_reset(test, dm_test_freesync_crtc_cleanup, acrtc), 0);
7f50f13108a4de6 Alex Hung 2026-07-29  807  	acrtc->otg_inst = -1;
7f50f13108a4de6 Alex Hung 2026-07-29  808  	vblank = drm_crtc_vblank_crtc(&acrtc->base);
7f50f13108a4de6 Alex Hung 2026-07-29  809  	adev->ddev.vblank[0].enabled = true;
7f50f13108a4de6 Alex Hung 2026-07-29  810  	adev->dm.adev = adev;
7f50f13108a4de6 Alex Hung 2026-07-29  811  	adev->dm.dc = kunit_kzalloc(test, sizeof(*adev->dm.dc), GFP_KERNEL);
7f50f13108a4de6 Alex Hung 2026-07-29  812  	KUNIT_ASSERT_NOT_NULL(test, adev->dm.dc);
7f50f13108a4de6 Alex Hung 2026-07-29  813  	mutex_init(&adev->dm.dc_lock);
7f50f13108a4de6 Alex Hung 2026-07-29  814  
7f50f13108a4de6 Alex Hung 2026-07-29  815  	old_state.base.crtc = &acrtc->base;
7f50f13108a4de6 Alex Hung 2026-07-29  816  	old_state.stream = stream;
7f50f13108a4de6 Alex Hung 2026-07-29  817  	new_state.base.crtc = &acrtc->base;
7f50f13108a4de6 Alex Hung 2026-07-29  818  	new_state.stream = stream;
7f50f13108a4de6 Alex Hung 2026-07-29  819  	new_state.freesync_config.state = VRR_STATE_ACTIVE_VARIABLE;
7f50f13108a4de6 Alex Hung 2026-07-29  820  
7f50f13108a4de6 Alex Hung 2026-07-29  821  	amdgpu_dm_handle_vrr_transition(&adev->dm, &old_state, &new_state);
7f50f13108a4de6 Alex Hung 2026-07-29  822  	KUNIT_EXPECT_EQ(test, atomic_read(&vblank->refcount), 1);
7f50f13108a4de6 Alex Hung 2026-07-29  823  
7f50f13108a4de6 Alex Hung 2026-07-29  824  	amdgpu_dm_handle_vrr_transition(&adev->dm, &new_state, &old_state);
7f50f13108a4de6 Alex Hung 2026-07-29  825  	KUNIT_EXPECT_EQ(test, atomic_read(&vblank->refcount), 0);
7f50f13108a4de6 Alex Hung 2026-07-29 @826  }
7f50f13108a4de6 Alex Hung 2026-07-29  827  

:::::: The code at line 826 was first introduced by commit
:::::: 7f50f13108a4de6ea69b6b45910ca9e5d455865b drm/amd/display: test VRR transitions

:::::: TO: Alex Hung <alex.hung@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

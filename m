Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031073;
	b=kSAep1wDXDjbbrX8XUOQZRKnmn/GrZrNfZ/FOar2N+PrpXX7P6FUcUt++Hp/qq/WFwlf
	 FCqW/gCqGLSnye/E4eKuiLDisjaFeb0aFI2HqDBu4D0CMK/Na3mSjbvNtuFlW7DF9DviZ
	 SLbRPj7cIBTyHQzKkiyFtSnR12sDqhCx7Skv/zS9nepIas8IdtJNNxA6poUB9R436hKQv
	 QbuoJHZ5FPDGuzGO2JgFb/b02hjwg0ghnxxkg0RYgwffYk173dLCjG0GMXprCVUz98uZX
	 Ff7Shxks6X7KbF4LWrFlyGnHt0M9c3VNKEcixnpw8xuX+VTHVPDkFOmZsEwkoKEdzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=cRMxwhAWETHn5WkPbYO2YB49pSUMHp4VA5+oeUvnimI=;
	b=3GYNnppc3gt9ywmD/lRGcPioFrTgMtJx/Q1utaJZ6OsLdLGDP34QnJmWsojLJdBpsyKD
	 wKuhrVGhyiNSf8LWWhmy1sqWQlKIqLv+U4rcBzQ61j1RMKkfxKqy+6t3NvwKasZ5cTumP
	 ilfeRg/yML1cNu0XCEe8GZ7lmtiM2fw1P6EAx3mQ89Hbo2lbxVGteu067RFLRiJ44CJvd
	 fqOwjty6F07A9ymmKasZrjSKijjLR+kW/UjWvjf7/k+YUdlMOIOvEjFTCB5BSu7MJCF5f
	 uq4Cev+7kb47oloTG/K9ia0lOoRKqNTkFqbUwInnepKWOd3jWc+bduygOwV+EvTDQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c5grayCd;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAF9606A6A1
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 09:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAF9606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c5grayCd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796031065; x=1827567065;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=cRMxwhAWETHn5WkPbYO2YB49pSUMHp4VA5+oeUvnimI=;
  b=c5grayCdOdKYyhfpzkeQayDwF7cIk03d/vrIdZhno7vTAXa4X2iaqTQW
   nQ+2oeb57iuJsWLKffx2BqkmbgP2zhlox6LFgoVBEPnfiOXU9OWU9EIkF
   962Gir4QAaia27Qe5GZ84xwIMwYUcpe3xdWWuGdiUCthr7eGQS+e5Sgpx
   yOjd/NcOrKGvhj48LlK11AZExO/FvgzFVMGlMzP1M8lLzocmNI6JV7d+o
   1oxTNEh5yDo0W+JgpeSvVY/23QdHkEN+t1fkch+KHkm2cq3ATvRAetTZo
   AD9JHwA3i1v3/9AWXlJTtOTLpj+XzjpFBJmjNcjoDp93BMFQ/1/lNCOm9
   Q==;
X-CSE-ConnectionGUID: j8F7kUo7QtWYe/tVv3EpHw==
X-CSE-MsgGUID: w5U0VhRmR/a3yF0tTh7yyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4762721"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4762721"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:31:05 -0800
X-CSE-ConnectionGUID: GFqVD2TiQE6aQO20DlbPWQ==
X-CSE-MsgGUID: pXxxzUkDQJGNc9vrPqxEiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4411256"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 01:31:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXxiv-000000001Kg-27Ne;
	Mon, 30 Nov 2026 09:31:01 +0000
Date: Mon, 30 Nov 2026 10:30:34 +0100
From: kernel test robot <lkp@intel.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [dakr:wip/drm_ioctl 3/9] ERROR: modpost: buf_printf output
 truncated for string
 =?us-ascii?Q?KSYMTAB=5FFUNC(=5FRINvXs=5FNtNtNtCsjYlAz7NZ3Sw=5F4core4iter?=
 =?us-ascii?Q?8adapters5chainINtB5=5F5ChainINtNtNtB9=5F7sources4once4OnceO?=
 =?us-ascii?Q?NtNtBb=5F3ffi6c=5FvoidEINtNtB15=5F7from=5Ffn6FromFnNCNvMNtCs?=
 =?us-ascii?Q?buTvttuFvbr=5F6kernel6xarrayINtB2f=5F6XArrayI...?=
Message-ID: <20261130102010.wHfePnto-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/dakr/linux.git wip/drm_ioctl
head:   635bb36591d8e4bfe64babaa63c4a83b9b22834c
commit: a9dff6f818e4da0dcc38967ee0d5d8eb94d88af1 [3/9] rust: xarray: add allocation and deferred ownership recovery
config: x86_64-randconfig-2302-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130102010.wHfePnto-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130102010.wHfePnto-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130102010.wHfePnto-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: buf_printf output truncated for string KSYMTAB_FUNC(_RINvXs_NtNtNtCsjYlAz7NZ3Sw_4core4iter8adapters5chainINtB5_5ChainINtNtNtB9_7sources4once4OnceONtNtBb_3ffi6c_voidEINtNtB15_7from_fn6FromFnNCNvMNtCsbuTvttuFvbr_6kernel6xarrayINtB2f_6XArrayINtNtNtB2h_5alloc4kbox3BoxNtNtNtB2f_5tests5suite5EntryNtNtB32_9allocator7KmallocEE4iter0EENtNtNtB9_6traits8iterator8Iterator8try_folduNCINvXs0_NtB7_9map_whileINtB5g_8MapWhileBO_NCB2c_s_0EB4p_8try_folduNCINvMs0_NtNtBb_3ops9try_traitINtB6l_17NeverShortCircuituE10wrap_mut_2uINtNtNtBb_3ptr8non_null7NonN: 659 bytes needed, 500 available

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

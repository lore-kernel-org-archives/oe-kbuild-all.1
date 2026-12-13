Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120853;
	b=Sif2R6CL/pqfFyr47lRPbilOPJos7MmDn5rNVElEjd5oQ9r4WNICx/3I5nhaUTdT4j9z
	 pjA/yetjkzAxET5QU+fd9VkSlqWesOzg26AqnNVlFwwWHotkBaDSBA+GrwXGJ21bcRK1W
	 EY8whRK8U0cWPZyZPnjhom7ZnKVCKcRAdJsK+PQ5S4x07dovjNf+fAh1m1l78NQG/mRDi
	 UafBCwNtd3APTgkx5edgWfWCrtaz2mqMuYNRmnPeCC3o4AFZf13l39x7N0x+Mmad4AfXh
	 Ku9EuD8v+N+IdNR0056WMCbCZ4EsRYlaj8lAr0IWUEq6Zq52XXR/RzJ1Y/4YYNobXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120853;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0nTRkg6wxWQ3FzdiGq9OPSL4kixsM5eHpK4DkR3MA0Q=;
	b=4hCGE/b+tjWshTvvR6ZqJS3aCINs5swjQ20gnAIX3PF7GHgX7yuN3iLR6vaUTgpEXwHM
	 mjWPYX9DHGkHVxXdBHuvWocDBkqNFUYNhasyOFE0mm8vG/FEzVPq8o60rhCMoMkRXVCTA
	 vIOX3lsK7kWb4lnzSaqLVDypGjQVFW2jIZMcpkPqabD4wtDjRSk1y1T/lyYL1zc/BWi6X
	 hD5vj7xRZbUic+XVlgagBe+qdGXQ+25YPCqh8eyhxVOPhkGmmMo/lpPu6joeTr7wVhgtX
	 XY9uTOHspujmwxX9/BPth6M3Lrjn6KccRanAk7wQU6ghBZD1bjfhcABj4AXk9cxsnUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDMShL0m;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F59F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 00:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F59F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDMShL0m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797120852; x=1828656852;
  h=date:from:to:cc:subject:message-id;
  bh=0nTRkg6wxWQ3FzdiGq9OPSL4kixsM5eHpK4DkR3MA0Q=;
  b=UDMShL0mScip372YYJzzDUmyYMHAudHFKqGumGtE0SNlvSk0NTcwp/A+
   z2hH+mwX5iRKaYUhhSEAm5HVv3I87atSW6NlQhH9VZ2Hve0SZpQfcdjOL
   TGhlv9xehl5sCuCGbyd3VZODMQ8IWCiYxJ4FdG/RbC8pfCwFezTn2GEcW
   beMhGrB+fzdqBOQj770p21VGLGj3siUQxC+nelF+PJnYw0mt1HwrbwK62
   Eo9iOZ16mQHeZ03138/NnwUPu7YUztcoe0hgDCVXsA5Oxot6AXuphsJhQ
   dJp1WpQ+Ys4oOSK0ZZ0J8/ock4n7rdiDhEVcQGbMrSRuOUOMLEBAaY4V0
   A==;
X-CSE-ConnectionGUID: UDlzSOaURduc+1I2i7TTRQ==
X-CSE-MsgGUID: 4kvBKIDLS12CwJzjcxFgbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6187837"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6187837"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 16:14:12 -0800
X-CSE-ConnectionGUID: 5rQQBHSyRM25m/PJjbVx9g==
X-CSE-MsgGUID: BpkohwxJTHmcviJECJBl7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16836011"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 12 Dec 2026 16:14:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcXE8-000000002HX-0Zfk;
	Sun, 13 Dec 2026 00:14:08 +0000
Date: Sun, 13 Dec 2026 01:13:11 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64 0/1] htmldocs:
 Documentation/filesystems/porting.rst:1417: WARNING: Inline emphasis
 start-string without end-string. [docutils]
Message-ID: <20261213011200.b7HJK4Fx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Christian,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   ef306b23a0e13726315d716689c477dd0f7f8072
commit: 025756ee7b476241270dd8ccbe17cc4c473800fa [0/1] fs: port mnt_idmap() and file_mnt_idmap() to const mnt_idmap
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261213/20261213011200.b7HJK4Fx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 025756ee7b47 ("fs: port mnt_idmap() and file_mnt_idmap() to const mnt_idmap")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213011200.b7HJK4Fx-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Ring Design
   ----------- [docutils]
   WARNING: ./include/linux/jbd2.h:523 struct member 'h_invalid' not described in 'jbd2_journal_handle'
   WARNING: ./include/linux/jbd2.h:523 struct member 'h_invalid' not described in 'jbd2_journal_handle'
>> Documentation/filesystems/porting.rst:1417: WARNING: Inline emphasis start-string without end-string. [docutils]
   WARNING: ./drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:732 struct member 'power_module' not described in 'amdgpu_display_manager'
   WARNING: ./drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:732 struct member 'hdmi_frl_status_polling_wq' not described in 'amdgpu_display_manager'
   WARNING: ./drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:732 struct member 'hdmi_frl_status_polling_delay_ms' not described in 'amdgpu_display_manager'
   WARNING: ./drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:732 struct member 'boot_time_crc_info' not described in 'amdgpu_display_manager'
   WARNING: ./drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:732 Excess struct member 'dm_boot_time_crc_info' description in 'amdgpu_display_manager' (did you mean one of: 'boot_time_crc_info')


vim +1417 Documentation/filesystems/porting.rst

  1416	
> 1417	All struct mnt_idmap pointers handed to filesystems are const now.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

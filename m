Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=GvJk6lk+YqfhMxpDoPiN60Cy9wGR3Ipt9D7jnU1tRLtkk6gu3ZE3kjxwOzndsetC+8pg
	 xlNVoqG03uzS+hSAwWPcjXLLmgnvPZ4JeuVXjbkkWF/PLsdGbbwjgFQjoKFdHIfOoYy0s
	 tEZxCCr0zZPxJ7MMbpxldDFqGy0bRinrtXrtbaJOg5+CJAFvCFByjMFfNgLaCKHcLe3Vk
	 N4tydHs1eBa8Hn/mDWCV+inti8ylGn2qgZ8ytz+x8ZCHk9uvQJgIcZ73NgAtSpz3gjjBq
	 e+LGnZj7Kf3uN0jmTKu9wdyD9iNS6cVuat2nRoTI3u8G3VCEtPvstrH7ZsrXvpNyZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=otTZtaFGnwlK0zNxaA8mub4ZWLJebfGzw3omr1xjoMY=;
	b=ro5Kj3H8SiX4oB0K9ff/fQHZdZNl/R2v6i7YWDG9uJBej9Sc1OubgHLrzWfc8aujXI00
	 uDAdRKCHAAuMi1P7zPaXZo9mCv0Jy+GBDsIxf6PXfomeoAZiVlKPTZXt24fkC5NCvPHoS
	 0/8zXcO3uyxzgT60L1FIUdAaHHCtEDfQ8N6gFVL7Jq+9W+obqDqOAocIGE6CLS94hVMew
	 J/iQSRtqrnFpT3/gi5hpNqcWy2Iq3yS/BO93DOcJRLNGGQHvZAkX5wasVQTVU7tSBpy1M
	 gEFO6htp5erTNpRueT4LoAEK5zd6iGQT/YtQC2xiM1mra0vkpSDYR3uno+jXLuhczdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k+K9s3jj;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36712606A697
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36712606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k+K9s3jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=otTZtaFGnwlK0zNxaA8mub4ZWLJebfGzw3omr1xjoMY=;
  b=k+K9s3jjydPkaqu3dFndosyVMRnxgGUQVzee8pPVPIugY03audJNLjRf
   uZZGOEe93/GdgNcLasyTzM22CTij+VNHxWL00yA91BJdaJ8e6HOPfNDk7
   9BX7dbeFpT7Z8QCpYTU11srVps7bYDv7tX40fM5QLpTlGhrD7wGuLo/Ea
   p/7IIaYzf/J3tbU3hpxofirBOtVoDQvRAKcVcJ1QrvO0zP2fMUpAQlLw4
   2YgRy/ZVdUf0f47I2UXAUf8whdi03fgw/bvBTfbPUyIzAkaWnP2S1DNEc
   9DWcW77k3MfOcpNBuvu9Ia7W6LCVJn3Zi07XmnZ7qeaFBopmW35JDwDrP
   A==;
X-CSE-ConnectionGUID: IiU/OwhLQcC5hgEBKjSYPw==
X-CSE-MsgGUID: +nh0apXTT7K2hf5t1JC1Cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498638"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498638"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: 604FFt2xQ0CNttycufKocw==
X-CSE-MsgGUID: utW/MwJoQ12FWQu1dQg2Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804002"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tU-3KGL;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:49 +0100
From: kernel test robot <lkp@intel.com>
To: Alex Hung <alex.hung@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>,
 Chenyu Chen <chen-yu.chen@amd.com>,
 ChiaHsuan Chung <chiahsuan.chung@amd.com>
Subject: [linux-next:master 13328/15362]
 =?us-ascii?Q?drivers/gpu/drm/amd/amdgpu/../display/amdgpu=5Fdm/tests/a?=
 =?us-ascii?Q?mdgpu=5Fdm=5Fdmub=5Ftest.c:859:25:?= sparse: sparse:
 incorrect type in assignment (different base types)
Message-ID: <20261204151033.pkINVtfr-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: dea5a3096daa60ac53d9ca54c7e7d207e5480e53 [13328/15362] drm/amd/display: Test amdgpu_dm_dmub alt-ch apertures
config: arc-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204151033.pkINVtfr-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204151033.pkINVtfr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204151033.pkINVtfr-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:132:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ucode_array_offset_bytes @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:132:46: sparse:     expected unsigned int [usertype] ucode_array_offset_bytes
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:132:46: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:133:35: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] ucode_version @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:133:35: sparse:     expected unsigned int [usertype] ucode_version
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:133:35: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:134:31: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] inst_const_bytes @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:134:31: sparse:     expected unsigned int [usertype] inst_const_bytes
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:134:31: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:135:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] bss_data_bytes @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:135:29: sparse:     expected unsigned int [usertype] bss_data_bytes
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:135:29: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:713:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] bss_data_bytes @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:713:29: sparse:     expected unsigned int [usertype] bss_data_bytes
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:713:29: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:859:25: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] list_num @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:859:25: sparse:     expected unsigned int [usertype] list_num
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:859:25: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:860:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] reserved_region_id @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:860:43: sparse:     expected unsigned int [usertype] reserved_region_id
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:860:43: sparse:     got restricted __le32 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:861:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long long [usertype] reserved_region_size @@     got restricted __le64 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:861:45: sparse:     expected unsigned long long [usertype] reserved_region_size
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:861:45: sparse:     got restricted __le64 [usertype]
>> drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:862:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long long [usertype] reserved_region_start @@     got restricted __le64 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:862:46: sparse:     expected unsigned long long [usertype] reserved_region_start
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:862:46: sparse:     got restricted __le64 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:863:43: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] reserved_region_id @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:863:43: sparse:     expected unsigned int [usertype] reserved_region_id
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:863:43: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:864:45: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long long [usertype] reserved_region_size @@     got restricted __le64 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:864:45: sparse:     expected unsigned long long [usertype] reserved_region_size
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:864:45: sparse:     got restricted __le64 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:865:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned long long [usertype] reserved_region_start @@     got restricted __le64 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:865:46: sparse:     expected unsigned long long [usertype] reserved_region_start
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:865:46: sparse:     got restricted __le64 [usertype]
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:1979:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] bss_data_bytes @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:1979:29: sparse:     expected unsigned int [usertype] bss_data_bytes
   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c:1979:29: sparse:     got restricted __le32 [usertype]

vim +859 drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c

   850	
   851	static void dm_test_set_reserved_regions(struct kunit *test, struct amdgpu_device *adev,
   852						 u32 num_regions, u64 aperture2_size)
   853	{
   854		struct mem_reserved_info_table_v1_0 *table;
   855	
   856		table = kunit_kzalloc(test, sizeof(*table), GFP_KERNEL);
   857		KUNIT_ASSERT_NOT_NULL(test, table);
   858	
 > 859		table->list_num = cpu_to_le32(num_regions);
 > 860		table->list[0].reserved_region_id = cpu_to_le32(G7_PSTATE_APERTURE1_ID);
 > 861		table->list[0].reserved_region_size = cpu_to_le64(DM_TEST_APERTURE1_SIZE);
 > 862		table->list[0].reserved_region_start = cpu_to_le64(DM_TEST_APERTURE1_START);
   863		table->list[1].reserved_region_id = cpu_to_le32(G7_PSTATE_APERTURE2_ID);
   864		table->list[1].reserved_region_size = cpu_to_le64(aperture2_size);
   865		table->list[1].reserved_region_start = cpu_to_le64(DM_TEST_APERTURE2_START);
   866	
   867		adev->discovery.mem_reserved_table = table;
   868		adev->gmc.vram_start = DM_TEST_VRAM_START;
   869		adev->vm_manager.vram_base_offset = DM_TEST_VRAM_BASE_OFFSET;
   870		adev->ip_versions[DCE_HWIP][0] = IP_VERSION(6, 0, 0);
   871	}
   872	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=HEbwk0xbD1bYbqAZjETpx4b0VBkb8NiAXiIavzDwgTIRq+tNdh1F54oiBgrY/ReJekBO
	 1sLInaVfyzlJo/pupNLkOKNR9gkAQ0aNxp0Q+03fpmhN0xXbQ/z+FPpUH2899LuaRzpMi
	 Qn2vEVIjw8nMEngbs9mu7czy/qyymBCORCwhFN4E/6KteNG8i4npllQq94sT5a0X1MlUM
	 NGaWoTWY4kpBQrPRJ71xlpukE+TR46sWYxrIUqDR4FwLLqWk9A/9VyoGIi6DlwNvhuLnC
	 8Id7E1ApW55RUdPsNKurKvyWs0WJ/PCCWI+ZhhvfwTdfW/s/ozmyjpb2RJ1q77aOA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QNrHyqwKjumkecJTH4bmSXa0HNHfe32yzJzOOO91Z6Y=;
	b=IxonIG1iv13UwfkNIR9XmhLKb6c2UQDCmGIZ3qmxfN1eKv9LPpm+/1+djINFA51fGNXD
	 vaQWqz9KV5hVpVWWx15H83s21prvWfki9627BfajhietAnIxzqlCpqVoHobzA/ylN/VGO
	 ox59jfFE9khSy9bpfBnkSN9fgXozCbGg7fouMtsm2BpmMKn2AMpNYR1fBjeIun99MJ8sM
	 UKnH9hEMBaqFcfp//pPjDdP73Ln2tdBZ7SFaAAZywio/xcy2WeOdErSWDI+f/XBh8lk/f
	 Odo4/B9A1yoPR+6cLMElb0gN1QmEC6obsafB4yXwRVU5RqkgeW6Gs9qNQ2UchzXt+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJtYsyKa;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23552606A68D
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23552606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJtYsyKa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=QNrHyqwKjumkecJTH4bmSXa0HNHfe32yzJzOOO91Z6Y=;
  b=iJtYsyKa5nBBo/rid1MOQOZLQuuwiHD8rTyDSJB6Okv7P2Hmox2Sgpvx
   RVJYnxjTjh0SOixMrOIbcdL0ffQCdLYeRseZOFNPUlSP8WyXeYLMORK7K
   qKoJm+2JQvnr7H4z8lavto8jWWBrG0vJTvDgcf9y7nlLOShRJZcP6L+uy
   kq3j9PI9bVRYnYgimBZ1GOkW5DQhnuj3DyhaAAX5kLk66eYlagpFjbHqK
   M89A1xL6tmAJ3lTtmCtrFKX7EHfrpgUt6XBQtBWeAB/kcC7oSNBcu4McT
   LNLVUw6dQjx608vX1r/uE8ec55Rl5pPfXSN/gTymEdoJpzml/q3vDIlcl
   w==;
X-CSE-ConnectionGUID: SPXG6XIGQkK1p0cDR4/lYw==
X-CSE-MsgGUID: oep0JAmXQjyTzG/g9fCeng==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498636"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498636"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: kT26xq2ZSMS2orl6xN6nHg==
X-CSE-MsgGUID: ah9dmyo7Se2QwkdzUY2nJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804000"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tX-3Vpi;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:17 +0100
From: kernel test robot <lkp@intel.com>
To: David Belanger <david.belanger@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>
Subject: [linux-next:master 13342/15362]
 drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:197:44: sparse:
 sparse: cast removes address space '__user' of expression
Message-ID: <20261204091259.z9xlzWq2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 57c93c7aad3ab56a35a38871b5e80cccfce87d9a [13342/15362] drm/amdkfd: Add initial GC 13 support
config: um-randconfig-r2306-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204091259.z9xlzWq2-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204091259.z9xlzWq2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204091259.z9xlzWq2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:197:44: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:198:44: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:199:42: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:200:42: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:338:43: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:339:43: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:340:48: sparse: sparse: cast removes address space '__user' of expression
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c:341:48: sparse: sparse: cast removes address space '__user' of expression

vim +/__user +197 drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_mqd_manager_v13.c

   180	
   181	static void update_mqd(struct mqd_manager *mm, void *mqd,
   182			       struct queue_properties *q,
   183			       struct mqd_update_info *minfo)
   184	{
   185		struct v13_compute_mqd *m;
   186	
   187		m = get_mqd(mqd);
   188	
   189		m->cp_hqd_pq_control &= ~CP_HQD_PQ_CONTROL__QUEUE_SIZE_MASK;
   190		m->cp_hqd_pq_control |=
   191				ffs(q->queue_size / sizeof(unsigned int)) - 1 - 1;
   192		pr_debug("cp_hqd_pq_control 0x%x\n", m->cp_hqd_pq_control);
   193	
   194		m->cp_hqd_pq_base_lo = lower_32_bits((uint64_t)q->queue_address >> 8);
   195		m->cp_hqd_pq_base_hi = upper_32_bits((uint64_t)q->queue_address >> 8);
   196	
 > 197		m->cp_hqd_pq_rptr_report_addr_lo = lower_32_bits((uint64_t)q->read_ptr);
   198		m->cp_hqd_pq_rptr_report_addr_hi = upper_32_bits((uint64_t)q->read_ptr);
   199		m->cp_hqd_pq_wptr_poll_addr_lo = lower_32_bits((uint64_t)q->write_ptr);
   200		m->cp_hqd_pq_wptr_poll_addr_hi = upper_32_bits((uint64_t)q->write_ptr);
   201	
   202		m->cp_hqd_pq_doorbell_control =
   203			q->doorbell_off <<
   204				CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET__SHIFT;
   205		pr_debug("cp_hqd_pq_doorbell_control 0x%x\n",
   206				m->cp_hqd_pq_doorbell_control);
   207	
   208		m->cp_hqd_ib_control = 3 << CP_HQD_IB_CONTROL__MIN_IB_AVAIL_SIZE__SHIFT;
   209	
   210		/*
   211		 * HW does not clamp this field correctly. Maximum EOP queue size
   212		 * is constrained by per-SE EOP done signal count, which is 8-bit.
   213		 * Limit is 0xFF EOP entries (= 0x7F8 dwords). CP will not submit
   214		 * more than (EOP entry count - 1) so a queue size of 0x800 dwords
   215		 * is safe, giving a maximum field value of 0xA.
   216		 */
   217		m->cp_hqd_eop_control = min(0xA,
   218			ffs(q->eop_ring_buffer_size / sizeof(unsigned int)) - 1 - 1);
   219		m->cp_hqd_eop_base_addr_lo =
   220				lower_32_bits(q->eop_ring_buffer_address >> 8);
   221		m->cp_hqd_eop_base_addr_hi =
   222				upper_32_bits(q->eop_ring_buffer_address >> 8);
   223	
   224		m->cp_hqd_iq_timer = 0;
   225	
   226		m->cp_hqd_vmid = q->vmid;
   227	
   228		if (q->format == KFD_QUEUE_FORMAT_AQL) {
   229			/* GC 10 removed WPP_CLAMP from PQ Control */
   230			m->cp_hqd_pq_control |= CP_HQD_PQ_CONTROL__NO_UPDATE_RPTR_MASK |
   231					2 << CP_HQD_PQ_CONTROL__SLOT_BASED_WPTR__SHIFT |
   232					1 << CP_HQD_PQ_CONTROL__QUEUE_FULL_EN__SHIFT;
   233			m->cp_hqd_pq_doorbell_control |=
   234				1 << CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_BIF_DROP__SHIFT;
   235		}
   236		if (mm->dev->kfd->cwsr_enabled)
   237			m->cp_hqd_ctx_save_control = 0;
   238	
   239		update_cu_mask(mm, mqd, minfo);
   240		set_priority(m, q);
   241	
   242		q->is_active = QUEUE_IS_ACTIVE(*q);
   243	}
   244	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

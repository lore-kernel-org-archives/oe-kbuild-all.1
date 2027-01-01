Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818173;
	b=QGuzOjsuWFXrjfMiSoeRr3/NxBYlmONdnfYcIYYcn+NOBKPN49u7tkwqU3ZP2jX5qTBE
	 tCH53bb7HxOAQJrzjzOMLbSbzYdSw23vSwmOlmL/9VyQw2paxA7Lh7kpM+S0u29HTNlD/
	 sC8J+YzZ1tUCve0qfvFKEf0XEb64JYlgGQ7yft+++vgWnvXllYvfkvNWG/qyYIeR/ZKbW
	 kcRoM4CbCMPs8AcGYgNCLRPg7QYynS4pEflacOZu3P77xjrhpZaYygvqc25dyhymPCBpq
	 zN7su0bawHfo4h6K9SuaSYePEuAUd3jUfx7mKryacu93Pf2BJe4UaaO6Cnh4ho72g2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FuRTjIc3+zI67XcvSS7q2hMH/8hQi6NNwvhkRH1BRzM=;
	b=2hk4saBg6eqjGevvG5N7BTzlJW0f9Zmb6Phi1xwl/YHhxQv2hpDs4WEw8c6N6855MXnS
	 FJtPbgjDpkv8rye51ADzh26JGeYsZyDPBr8FUbdczq90TPOt4IiwxTIqncx9ka9/ogA3t
	 c3RTXGm+3CbUqhIKGPfOn4KLKaOm1EqTDhSrojL8eJSLuBWgCA58Y766K6MroJEmnWWiZ
	 UfcGi6ZBFDTBg6Kcp+u0UssB5Ydi0zuSgtHfXA7RBiFDBQb7I1kTql77YkaEw0MO/HZxw
	 QFxWiXdbfJi5ltuRt/5dE090lIuL54Ut9OAo2NVjiUwMsPdat4c/XA9Ole4cfSAuFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HD1P3kfL;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B55606A69E
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 15:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B55606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HD1P3kfL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798818171; x=1830354171;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FuRTjIc3+zI67XcvSS7q2hMH/8hQi6NNwvhkRH1BRzM=;
  b=HD1P3kfLjCmWluUY2gAZHDBXn0ONjWZKnmZlQOYb7g8JQqJgfIHxHsdu
   Zm8f444snEz35WG0jbKAYZkGiMEieWwvPfdoatnqCzQeXjhSKWabfB62Z
   dSXK6y8U3me8gYaQjuqeAwpDH94QyBTl07yaAN10jWZGxIJK8zZhWvhZ/
   eA7ehKJ5UC8KqfWLiG9vR/chdJ/+NG5yKbtAGpepynD0squ1gMMPgREBL
   7etU+bPeIKq77gyO2eWUNV5H0lFVB3ovBT0HEKVu9/63AID06s/xuW2Ck
   qQ+2QmJCSh9sFqJPBlRyoqPQj2i+viWsxj9P+VqdiOBc85KfZo8H5mR4E
   w==;
X-CSE-ConnectionGUID: UsCmGy2HTgWL+GJOE0Wydw==
X-CSE-MsgGUID: +JM5BzadQruYMaWTRXj9rQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7750386"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7750386"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 07:42:51 -0800
X-CSE-ConnectionGUID: iSgRV1zCQsqmpcnCEz/3iw==
X-CSE-MsgGUID: S2sFxnHWToitL3mR+sHaYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21410022"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 07:42:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjemF-000000000y7-3tYa;
	Fri, 01 Jan 2027 15:42:47 +0000
Date: Fri, 1 Jan 2027 16:42:45 +0100
From: kernel test robot <lkp@intel.com>
To: Aaron Dyck <aaron.p.dyck@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [RFC PATCH v3 3/5] drm/amdgpu: keep user work off a device whose
 GPU recovery failed
Message-ID: <20270101163848.TNlPSBzi-lkp@intel.com>
References: <20270101000016.2000279-4-aaron.p.dyck@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20270101000016.2000279-4-aaron.p.dyck@gmail.com>

Hi Aaron,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build warnings:

[auto build test WARNING on e7b61e848adbfe70a19a9505852d853cd9c8ffde]

url:    https://github.com/intel-lab-lkp/linux/commits/Aaron-Dyck/drm-amdgpu-clear-asic_reset_res-when-a-GPU-reset-fails/20261231-200012
base:   e7b61e848adbfe70a19a9505852d853cd9c8ffde
patch link:    https://lore.kernel.org/r/20270101000016.2000279-4-aaron.p.dyck%40gmail.com
patch subject: [RFC PATCH v3 3/5] drm/amdgpu: keep user work off a device whose GPU recovery failed
config: sparc-randconfig-r2106-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101163848.TNlPSBzi-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101163848.TNlPSBzi-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c:443:1-20: amdgpu_vram_mgr_apply_reset_cleared() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)

vim +443 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c

   433	
   434	/*
   435	 * Reset the cleared state of the free blocks if kernel jobs were completed
   436	 * without running since the last reset, see amdgpu_vram_mgr_reset_cleared().
   437	 * Only the allocation reads the cleared state of free blocks.
   438	 */
   439	static void amdgpu_vram_mgr_apply_reset_cleared(struct amdgpu_vram_mgr *mgr)
   440	{
   441		u32 seq = atomic_read(&mgr->reset_seq);
   442	
 > 443		lockdep_assert_held(&mgr->lock);
   444	
   445		if (seq != mgr->reset_seq_applied) {
   446			gpu_buddy_reset_clear(&mgr->mm, false);
   447			mgr->reset_seq_applied = seq;
   448		}
   449	}
   450	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

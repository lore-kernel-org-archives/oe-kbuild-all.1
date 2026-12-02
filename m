Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245047;
	b=UIxRsA11C+ONKZBDQLfIgZCNl4T5hV//zal3eX3lqXQZQChN5Fed9Yzkj6l2VWuyNTR3
	 TqVErw5ppG7FjlfjXhlvWBHw9YmdZUlRSnnOruJhm24mjh0XJzwdsjNsVXYYwFtgYqyx/
	 KJWR3gDApnKv+gl80vXPF/JblIrO/TKDZPoMczgz36sV9682JxR8qQlG14e82Q5qlIXDc
	 ZcvXb7Seslo3lvtwayYVPpnxCI38LeuasJxxtweZya62D8IBt9CBx/ISK61psezFc78Kg
	 XEwEnmW3gF6RZqJmn3Vh4sD6SFC78qsIUB6xePq8bosRC2TRf6qZfrzWF3yN7QN23nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hfAKldm24d1EDan+BYLhzPdbgo22yoVQKhQ5K0FT4qc=;
	b=R+oV2vVaSivrjX7wSLNT3skIMOVPXonFKrLVfmzBbwjd2iJqZHDswhYeOXergNbfON7A
	 tj9SRp1HfTnwFjk2/q0vPziPvBs2OyJ4/GHyYUwLyoVN1MjPp/WmZ5YqGGk2s2tkBzJ/9
	 J3s+f5wzFZn7xCYwSq2M4i9ginhpHlYs9JuItQdukWxIZWeaUF+Eu17yQstsM+9/JrJBc
	 pxzRh09pXyGZ8A/iSKF/obj2uP755moSZryTAZ9byTtfOIyfspmcumBDfoBr76y3ngZ2l
	 4wNE/ZZ5NJMCHIsSe7tbkHLW87Wpl50SbAoFx+f3C4Ez9VhIhLfCMuid7xMaPAsb0uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K87rlEZ2;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B98606A32C
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 20:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B98606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K87rlEZ2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796245047; x=1827781047;
  h=date:from:to:cc:subject:message-id;
  bh=hfAKldm24d1EDan+BYLhzPdbgo22yoVQKhQ5K0FT4qc=;
  b=K87rlEZ2njYPQOmjU2Ab1TEr9CmPu+ISXPffuwTH7jSu8onZnZ+ZaKqH
   fG33pz/nrNGm+HUNYmY62s3yRTJihv66Ap3OCqztKyZ2QPN06PgDq6wA7
   5IGAj6gOuHlobXYwB+c05cZc1Vojxb4ecYT9/lmdZ4WkpSC4fYB5uGYGk
   5HpWIzhGFRSrwManb9/42E2CAStTPOx/BP0B1HtZrsMWOIFhjYhqKZI6T
   4B+k02rEPQHRazG2aSSJ7M5v8dhspMY23nrjF5bqe2ClK4Woz+nabf3cF
   yZ3hfyUZbtZMOipibXJjW9gDpQDSeKzcIIQJfYP+8gp/5W81AKYqTWmZT
   Q==;
X-CSE-ConnectionGUID: 8uiUpQyHTlmbHu4C+Rs9Iw==
X-CSE-MsgGUID: QuZ10a0xQzG96+2hb6s75w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5042750"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5042750"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:57:26 -0800
X-CSE-ConnectionGUID: c++e9P91SvWhNWoKj2dHDg==
X-CSE-MsgGUID: SH7yVSaKSQKcCbWfkH7xlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13861481"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 12:57:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYrOE-000000003Cg-3usJ;
	Wed, 02 Dec 2026 20:57:22 +0000
Date: Wed, 02 Dec 2026 21:56:37 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 0/548]
 arch/x86/kvm/svm/sev.c:2256:3-19: opportunity for
 str_enabled_disabled(sev_es_supported)
Message-ID: <20261202215218.QrpqpikZ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   da0e0cddfd9341660528569376d78f0b57cd8871
commit: 2f7efda53a0a8b462fdd217e732147d7611befe2 [0/548] KVM: SVM: enhance info printk's in SEV init
config: i386-randconfig-2105-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202215218.QrpqpikZ-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202215218.QrpqpikZ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/x86/kvm/svm/sev.c:2256:3-19: opportunity for str_enabled_disabled(sev_es_supported)
   arch/x86/kvm/svm/sev.c:2252:3-16: opportunity for str_enabled_disabled(sev_supported)

vim +2256 arch/x86/kvm/svm/sev.c

  2164	
  2165	void __init sev_hardware_setup(void)
  2166	{
  2167	#ifdef CONFIG_KVM_AMD_SEV
  2168		unsigned int eax, ebx, ecx, edx, sev_asid_count, sev_es_asid_count;
  2169		bool sev_es_supported = false;
  2170		bool sev_supported = false;
  2171	
  2172		if (!sev_enabled || !npt_enabled)
  2173			goto out;
  2174	
  2175		/*
  2176		 * SEV must obviously be supported in hardware.  Sanity check that the
  2177		 * CPU supports decode assists, which is mandatory for SEV guests to
  2178		 * support instruction emulation.
  2179		 */
  2180		if (!boot_cpu_has(X86_FEATURE_SEV) ||
  2181		    WARN_ON_ONCE(!boot_cpu_has(X86_FEATURE_DECODEASSISTS)))
  2182			goto out;
  2183	
  2184		/* Retrieve SEV CPUID information */
  2185		cpuid(0x8000001f, &eax, &ebx, &ecx, &edx);
  2186	
  2187		/* Set encryption bit location for SEV-ES guests */
  2188		sev_enc_bit = ebx & 0x3f;
  2189	
  2190		/* Maximum number of encrypted guests supported simultaneously */
  2191		max_sev_asid = ecx;
  2192		if (!max_sev_asid)
  2193			goto out;
  2194	
  2195		/* Minimum ASID value that should be used for SEV guest */
  2196		min_sev_asid = edx;
  2197		sev_me_mask = 1UL << (ebx & 0x3f);
  2198	
  2199		/*
  2200		 * Initialize SEV ASID bitmaps. Allocate space for ASID 0 in the bitmap,
  2201		 * even though it's never used, so that the bitmap is indexed by the
  2202		 * actual ASID.
  2203		 */
  2204		nr_asids = max_sev_asid + 1;
  2205		sev_asid_bitmap = bitmap_zalloc(nr_asids, GFP_KERNEL);
  2206		if (!sev_asid_bitmap)
  2207			goto out;
  2208	
  2209		sev_reclaim_asid_bitmap = bitmap_zalloc(nr_asids, GFP_KERNEL);
  2210		if (!sev_reclaim_asid_bitmap) {
  2211			bitmap_free(sev_asid_bitmap);
  2212			sev_asid_bitmap = NULL;
  2213			goto out;
  2214		}
  2215	
  2216		sev_asid_count = max_sev_asid - min_sev_asid + 1;
  2217		if (misc_cg_set_capacity(MISC_CG_RES_SEV, sev_asid_count))
  2218			goto out;
  2219	
  2220		sev_supported = true;
  2221	
  2222		/* SEV-ES support requested? */
  2223		if (!sev_es_enabled)
  2224			goto out;
  2225	
  2226		/*
  2227		 * SEV-ES requires MMIO caching as KVM doesn't have access to the guest
  2228		 * instruction stream, i.e. can't emulate in response to a #NPF and
  2229		 * instead relies on #NPF(RSVD) being reflected into the guest as #VC
  2230		 * (the guest can then do a #VMGEXIT to request MMIO emulation).
  2231		 */
  2232		if (!enable_mmio_caching)
  2233			goto out;
  2234	
  2235		/* Does the CPU support SEV-ES? */
  2236		if (!boot_cpu_has(X86_FEATURE_SEV_ES))
  2237			goto out;
  2238	
  2239		/* Has the system been allocated ASIDs for SEV-ES? */
  2240		if (min_sev_asid == 1)
  2241			goto out;
  2242	
  2243		sev_es_asid_count = min_sev_asid - 1;
  2244		if (misc_cg_set_capacity(MISC_CG_RES_SEV_ES, sev_es_asid_count))
  2245			goto out;
  2246	
  2247		sev_es_supported = true;
  2248	
  2249	out:
  2250		if (boot_cpu_has(X86_FEATURE_SEV))
  2251			pr_info("SEV %s (ASIDs %u - %u)\n",
  2252				sev_supported ? "enabled" : "disabled",
  2253				min_sev_asid, max_sev_asid);
  2254		if (boot_cpu_has(X86_FEATURE_SEV_ES))
  2255			pr_info("SEV-ES %s (ASIDs %u - %u)\n",
> 2256				sev_es_supported ? "enabled" : "disabled",
  2257				min_sev_asid > 1 ? 1 : 0, min_sev_asid - 1);
  2258	
  2259		sev_enabled = sev_supported;
  2260		sev_es_enabled = sev_es_supported;
  2261	#endif
  2262	}
  2263	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

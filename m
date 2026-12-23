Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050712;
	b=E2EG8Bh6Xwy9mxOaDS+KaaKwhoBLvhL16Tuc2vZdWSr++supq6yAz6mATAHbljzP1Ccv
	 Ft/1MZ/nT8MCkore5t/d8DBXNiV0UGhx+ZKMWxrsQrJ9xXNmpPNdpDTiVZ9+Y5/DMJDZr
	 YL+9yiWGJLO+P6sPcGdzF0KeC38+8H5gjh1Yrd6bJJ1uHQyANl4aWye86iyruPGJGClhp
	 PCXTxT81K+Xg7n3L4gz1mVw+3xnTkCSOBqy+UrWPOa3vuxcmVhCd3Q7HO4rP+PIQNpEEe
	 WXF2GWHxlay4xncpIccu7xXi6kH7iP3eL2NeJf/gpdhZXnZNh7Sd+MHOu8haavQ6K9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050712;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ziYi4662ae77cUVmaI0QKV4rg91ad7tcpmalIZ1YlOo=;
	b=ZqRMc2mxaXvksBFfGzs20y9vBIuheyiwS5wlrAymD8s6wNG/vkv2za2EWfe4PVW5Imwq
	 4ncHsx7BNIt0uQ+/TqoSXyMK9b7aeg5PJoh1OUuM+RTmbD0mR8bSupJYnTYMge2ClsfQw
	 wYaWxXX06WqJXWzPfLdHgK8Dh5+v1o1QDmntCHoKZKAZ+IHNd+woqwKYOyEP1UYWuasiF
	 bwVCKs2hKwNEMEcaAZIRDRSkKfGkKkmYzXjc40zWMupWk2Ppt/1Ln6MLJUSGRkDv0fsC6
	 UBfzisXjG9IeY6CPW3Yj5UvQpK05oZ40GGN6vCvHXVoKT52rrh7ot/Re6pzHRQN3m+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oc+DRPey;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDD6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 18:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oc+DRPey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798050712; x=1829586712;
  h=date:from:to:cc:subject:message-id;
  bh=ziYi4662ae77cUVmaI0QKV4rg91ad7tcpmalIZ1YlOo=;
  b=Oc+DRPeyl46TkIutPAzG8t3J9uDhHSM7lGfjJiOx68t0wBwjIvc7KXfV
   V9vzZnCnLTrcyZ/FaxWH6GpOZtPF4HttZ5wjnCW6jeF041iF3NZEtV6eX
   EIVww4946bwH76gHwV2g+DCMS79nVN1spSy9rTGYMygdHuxEpB1xIU8vV
   Wyz29gMdGm7Eh19kv40OF/mt6P1PA6mMxAOe97vzc8w5l2EkGB0GI+b4V
   evC0x7E7Gwaek24zkRKZWAENgyerW7AGy3hjp3Vzx81TMHV1jJCXlWM2K
   LTDdafOB+9hSGF5UwDv0zTAhJQTBAYh8NPpoqeshginuT7/TjD1jkSYzs
   w==;
X-CSE-ConnectionGUID: IY20mO0pSWu1h4H84a+mtA==
X-CSE-MsgGUID: GnVWJOGVS8qXNpgloy2X8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7099358"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7099358"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 10:31:46 -0800
X-CSE-ConnectionGUID: j6utuPObRoOD1BAExQDdQg==
X-CSE-MsgGUID: FKlMZ02vRr6Z+iPNM7FKBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="16185802"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 10:31:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgR7d-000000001QT-1f9w;
	Wed, 23 Dec 2026 18:31:33 +0000
Date: Wed, 23 Dec 2026 19:30:48 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/18]
 drivers/cpufreq/amd-pstate.c:845:47: warning: variable
 'lowest_nonlinear_freq' set but not used
Message-ID: <20261223193000.n1x2H2Sj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 6212f2ee18061a0d1910a6769cacff9231005447 [0/18] cpufreq: amd-pstate: Unify computation of {max,min,nominal,lowest_nonlinear}_freq
config: x86_64-randconfig-2302-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223193000.n1x2H2Sj-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223193000.n1x2H2Sj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223193000.n1x2H2Sj-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/cpufreq/amd-pstate.c: In function 'amd_pstate_cpu_init':
>> drivers/cpufreq/amd-pstate.c:845:47: warning: variable 'lowest_nonlinear_freq' set but not used [-Wunused-but-set-variable]
     845 |         int min_freq, max_freq, nominal_freq, lowest_nonlinear_freq, ret;
         |                                               ^~~~~~~~~~~~~~~~~~~~~
>> drivers/cpufreq/amd-pstate.c:845:33: warning: variable 'nominal_freq' set but not used [-Wunused-but-set-variable]
     845 |         int min_freq, max_freq, nominal_freq, lowest_nonlinear_freq, ret;
         |                                 ^~~~~~~~~~~~
   drivers/cpufreq/amd-pstate.c: In function 'amd_pstate_epp_cpu_init':
   drivers/cpufreq/amd-pstate.c:1327:47: warning: variable 'lowest_nonlinear_freq' set but not used [-Wunused-but-set-variable]
    1327 |         int min_freq, max_freq, nominal_freq, lowest_nonlinear_freq, ret;
         |                                               ^~~~~~~~~~~~~~~~~~~~~
   drivers/cpufreq/amd-pstate.c:1327:33: warning: variable 'nominal_freq' set but not used [-Wunused-but-set-variable]
    1327 |         int min_freq, max_freq, nominal_freq, lowest_nonlinear_freq, ret;
         |                                 ^~~~~~~~~~~~
--
>> drivers/cpufreq/amd-pstate.c:808: warning: Function parameter or member 'cpudata' not described in 'amd_pstate_init_freq'


vim +/lowest_nonlinear_freq +845 drivers/cpufreq/amd-pstate.c

880221822c11c49 Meng Li    2024-01-19  795  
6212f2ee18061a0 Perry Yuan 2024-04-25  796  /**
6212f2ee18061a0 Perry Yuan 2024-04-25  797   * amd_pstate_init_freq: Initialize the max_freq, min_freq,
6212f2ee18061a0 Perry Yuan 2024-04-25  798   *                       nominal_freq and lowest_nonlinear_freq for
6212f2ee18061a0 Perry Yuan 2024-04-25  799   *                       the @cpudata object.
6212f2ee18061a0 Perry Yuan 2024-04-25  800   *
6212f2ee18061a0 Perry Yuan 2024-04-25  801   *  Requires: highest_perf, lowest_perf, nominal_perf and
6212f2ee18061a0 Perry Yuan 2024-04-25  802   *            lowest_nonlinear_perf members of @cpudata to be
6212f2ee18061a0 Perry Yuan 2024-04-25  803   *            initialized.
6212f2ee18061a0 Perry Yuan 2024-04-25  804   *
6212f2ee18061a0 Perry Yuan 2024-04-25  805   *  Returns 0 on success, non-zero value on failure.
6212f2ee18061a0 Perry Yuan 2024-04-25  806   */
6212f2ee18061a0 Perry Yuan 2024-04-25  807  static int amd_pstate_init_freq(struct amd_cpudata *cpudata)
6212f2ee18061a0 Perry Yuan 2024-04-25 @808  {
6212f2ee18061a0 Perry Yuan 2024-04-25  809  	int ret;
6212f2ee18061a0 Perry Yuan 2024-04-25  810  	u32 min_freq;
6212f2ee18061a0 Perry Yuan 2024-04-25  811  	u32 highest_perf, max_freq;
6212f2ee18061a0 Perry Yuan 2024-04-25  812  	u32 nominal_perf, nominal_freq;
6212f2ee18061a0 Perry Yuan 2024-04-25  813  	u32 lowest_nonlinear_perf, lowest_nonlinear_freq;
6212f2ee18061a0 Perry Yuan 2024-04-25  814  	u32 boost_ratio, lowest_nonlinear_ratio;
6212f2ee18061a0 Perry Yuan 2024-04-25  815  	struct cppc_perf_caps cppc_perf;
6212f2ee18061a0 Perry Yuan 2024-04-25  816  
6212f2ee18061a0 Perry Yuan 2024-04-25  817  
6212f2ee18061a0 Perry Yuan 2024-04-25  818  	ret = cppc_get_perf_caps(cpudata->cpu, &cppc_perf);
6212f2ee18061a0 Perry Yuan 2024-04-25  819  	if (ret)
6212f2ee18061a0 Perry Yuan 2024-04-25  820  		return ret;
6212f2ee18061a0 Perry Yuan 2024-04-25  821  
6212f2ee18061a0 Perry Yuan 2024-04-25  822  	min_freq = cppc_perf.lowest_freq * 1000;
6212f2ee18061a0 Perry Yuan 2024-04-25  823  	nominal_freq = cppc_perf.nominal_freq;
6212f2ee18061a0 Perry Yuan 2024-04-25  824  	nominal_perf = READ_ONCE(cpudata->nominal_perf);
6212f2ee18061a0 Perry Yuan 2024-04-25  825  
6212f2ee18061a0 Perry Yuan 2024-04-25  826  	highest_perf = READ_ONCE(cpudata->highest_perf);
6212f2ee18061a0 Perry Yuan 2024-04-25  827  	boost_ratio = div_u64(highest_perf << SCHED_CAPACITY_SHIFT, nominal_perf);
6212f2ee18061a0 Perry Yuan 2024-04-25  828  	max_freq = (nominal_freq * boost_ratio >> SCHED_CAPACITY_SHIFT) * 1000;
6212f2ee18061a0 Perry Yuan 2024-04-25  829  
6212f2ee18061a0 Perry Yuan 2024-04-25  830  	lowest_nonlinear_perf = READ_ONCE(cpudata->lowest_nonlinear_perf);
6212f2ee18061a0 Perry Yuan 2024-04-25  831  	lowest_nonlinear_ratio = div_u64(lowest_nonlinear_perf << SCHED_CAPACITY_SHIFT,
6212f2ee18061a0 Perry Yuan 2024-04-25  832  					 nominal_perf);
6212f2ee18061a0 Perry Yuan 2024-04-25  833  	lowest_nonlinear_freq = (nominal_freq * lowest_nonlinear_ratio >> SCHED_CAPACITY_SHIFT) * 1000;
6212f2ee18061a0 Perry Yuan 2024-04-25  834  
6212f2ee18061a0 Perry Yuan 2024-04-25  835  	WRITE_ONCE(cpudata->min_freq, min_freq);
6212f2ee18061a0 Perry Yuan 2024-04-25  836  	WRITE_ONCE(cpudata->lowest_nonlinear_freq, lowest_nonlinear_freq);
6212f2ee18061a0 Perry Yuan 2024-04-25  837  	WRITE_ONCE(cpudata->nominal_freq, nominal_freq);
6212f2ee18061a0 Perry Yuan 2024-04-25  838  	WRITE_ONCE(cpudata->max_freq, max_freq);
6212f2ee18061a0 Perry Yuan 2024-04-25  839  
6212f2ee18061a0 Perry Yuan 2024-04-25  840  	return 0;
6212f2ee18061a0 Perry Yuan 2024-04-25  841  }
6212f2ee18061a0 Perry Yuan 2024-04-25  842  
ec437d71db77a18 Huang Rui  2021-12-24  843  static int amd_pstate_cpu_init(struct cpufreq_policy *policy)
ec437d71db77a18 Huang Rui  2021-12-24  844  {
ec437d71db77a18 Huang Rui  2021-12-24 @845  	int min_freq, max_freq, nominal_freq, lowest_nonlinear_freq, ret;
ec437d71db77a18 Huang Rui  2021-12-24  846  	struct device *dev;
ec437d71db77a18 Huang Rui  2021-12-24  847  	struct amd_cpudata *cpudata;
ec437d71db77a18 Huang Rui  2021-12-24  848  
919f45576969396 Wyes Karny 2022-11-17  849  	/*
919f45576969396 Wyes Karny 2022-11-17  850  	 * Resetting PERF_CTL_MSR will put the CPU in P0 frequency,
919f45576969396 Wyes Karny 2022-11-17  851  	 * which is ideal for initialization process.
919f45576969396 Wyes Karny 2022-11-17  852  	 */
919f45576969396 Wyes Karny 2022-11-17  853  	amd_perf_ctl_reset(policy->cpu);
ec437d71db77a18 Huang Rui  2021-12-24  854  	dev = get_cpu_device(policy->cpu);
ec437d71db77a18 Huang Rui  2021-12-24  855  	if (!dev)
ec437d71db77a18 Huang Rui  2021-12-24  856  		return -ENODEV;
ec437d71db77a18 Huang Rui  2021-12-24  857  
ec437d71db77a18 Huang Rui  2021-12-24  858  	cpudata = kzalloc(sizeof(*cpudata), GFP_KERNEL);
ec437d71db77a18 Huang Rui  2021-12-24  859  	if (!cpudata)
ec437d71db77a18 Huang Rui  2021-12-24  860  		return -ENOMEM;
ec437d71db77a18 Huang Rui  2021-12-24  861  
ec437d71db77a18 Huang Rui  2021-12-24  862  	cpudata->cpu = policy->cpu;
ec437d71db77a18 Huang Rui  2021-12-24  863  
1ec40a175a4841a Meng Li    2024-01-19  864  	amd_pstate_init_prefcore(cpudata);
1ec40a175a4841a Meng Li    2024-01-19  865  
ec437d71db77a18 Huang Rui  2021-12-24  866  	ret = amd_pstate_init_perf(cpudata);
ec437d71db77a18 Huang Rui  2021-12-24  867  	if (ret)
41271016dfa4a08 Huang Rui  2021-12-24  868  		goto free_cpudata1;
ec437d71db77a18 Huang Rui  2021-12-24  869  
6212f2ee18061a0 Perry Yuan 2024-04-25  870  	ret = amd_pstate_init_freq(cpudata);
6212f2ee18061a0 Perry Yuan 2024-04-25  871  	if (ret)
6212f2ee18061a0 Perry Yuan 2024-04-25  872  		goto free_cpudata1;
6212f2ee18061a0 Perry Yuan 2024-04-25  873  
ec437d71db77a18 Huang Rui  2021-12-24  874  	min_freq = amd_get_min_freq(cpudata);
ec437d71db77a18 Huang Rui  2021-12-24  875  	max_freq = amd_get_max_freq(cpudata);
ec437d71db77a18 Huang Rui  2021-12-24  876  	nominal_freq = amd_get_nominal_freq(cpudata);
ec437d71db77a18 Huang Rui  2021-12-24  877  	lowest_nonlinear_freq = amd_get_lowest_nonlinear_freq(cpudata);
ec437d71db77a18 Huang Rui  2021-12-24  878  
ec437d71db77a18 Huang Rui  2021-12-24  879  	if (min_freq < 0 || max_freq < 0 || min_freq > max_freq) {
ec437d71db77a18 Huang Rui  2021-12-24  880  		dev_err(dev, "min_freq(%d) or max_freq(%d) value is incorrect\n",
ec437d71db77a18 Huang Rui  2021-12-24  881  			min_freq, max_freq);
ec437d71db77a18 Huang Rui  2021-12-24  882  		ret = -EINVAL;
41271016dfa4a08 Huang Rui  2021-12-24  883  		goto free_cpudata1;
ec437d71db77a18 Huang Rui  2021-12-24  884  	}
ec437d71db77a18 Huang Rui  2021-12-24  885  
ec437d71db77a18 Huang Rui  2021-12-24  886  	policy->cpuinfo.transition_latency = AMD_PSTATE_TRANSITION_LATENCY;
ec437d71db77a18 Huang Rui  2021-12-24  887  	policy->transition_delay_us = AMD_PSTATE_TRANSITION_DELAY;
ec437d71db77a18 Huang Rui  2021-12-24  888  
ec437d71db77a18 Huang Rui  2021-12-24  889  	policy->min = min_freq;
ec437d71db77a18 Huang Rui  2021-12-24  890  	policy->max = max_freq;
ec437d71db77a18 Huang Rui  2021-12-24  891  
ec437d71db77a18 Huang Rui  2021-12-24  892  	policy->cpuinfo.min_freq = min_freq;
ec437d71db77a18 Huang Rui  2021-12-24  893  	policy->cpuinfo.max_freq = max_freq;
ec437d71db77a18 Huang Rui  2021-12-24  894  
ec437d71db77a18 Huang Rui  2021-12-24  895  	/* It will be updated by governor */
ec437d71db77a18 Huang Rui  2021-12-24  896  	policy->cur = policy->cpuinfo.min_freq;
ec437d71db77a18 Huang Rui  2021-12-24  897  
e059c184da47e92 Huang Rui  2021-12-24  898  	if (boot_cpu_has(X86_FEATURE_CPPC))
1d215f0319c2066 Huang Rui  2021-12-24  899  		policy->fast_switch_possible = true;
1d215f0319c2066 Huang Rui  2021-12-24  900  
41271016dfa4a08 Huang Rui  2021-12-24  901  	ret = freq_qos_add_request(&policy->constraints, &cpudata->req[0],
41271016dfa4a08 Huang Rui  2021-12-24  902  				   FREQ_QOS_MIN, policy->cpuinfo.min_freq);
41271016dfa4a08 Huang Rui  2021-12-24  903  	if (ret < 0) {
41271016dfa4a08 Huang Rui  2021-12-24  904  		dev_err(dev, "Failed to add min-freq constraint (%d)\n", ret);
41271016dfa4a08 Huang Rui  2021-12-24  905  		goto free_cpudata1;
41271016dfa4a08 Huang Rui  2021-12-24  906  	}
41271016dfa4a08 Huang Rui  2021-12-24  907  
41271016dfa4a08 Huang Rui  2021-12-24  908  	ret = freq_qos_add_request(&policy->constraints, &cpudata->req[1],
41271016dfa4a08 Huang Rui  2021-12-24  909  				   FREQ_QOS_MAX, policy->cpuinfo.max_freq);
41271016dfa4a08 Huang Rui  2021-12-24  910  	if (ret < 0) {
41271016dfa4a08 Huang Rui  2021-12-24  911  		dev_err(dev, "Failed to add max-freq constraint (%d)\n", ret);
41271016dfa4a08 Huang Rui  2021-12-24  912  		goto free_cpudata2;
41271016dfa4a08 Huang Rui  2021-12-24  913  	}
41271016dfa4a08 Huang Rui  2021-12-24  914  
4d78331c193919d Wyes Karny 2023-11-17  915  	cpudata->max_limit_freq = max_freq;
4d78331c193919d Wyes Karny 2023-11-17  916  	cpudata->min_limit_freq = min_freq;
ec437d71db77a18 Huang Rui  2021-12-24  917  
ec437d71db77a18 Huang Rui  2021-12-24  918  	policy->driver_data = cpudata;
ec437d71db77a18 Huang Rui  2021-12-24  919  
41271016dfa4a08 Huang Rui  2021-12-24  920  	amd_pstate_boost_init(cpudata);
abd61c08ef349af Perry Yuan 2023-01-31  921  	if (!current_pstate_driver->adjust_perf)
abd61c08ef349af Perry Yuan 2023-01-31  922  		current_pstate_driver->adjust_perf = amd_pstate_adjust_perf;
41271016dfa4a08 Huang Rui  2021-12-24  923  
ec437d71db77a18 Huang Rui  2021-12-24  924  	return 0;
ec437d71db77a18 Huang Rui  2021-12-24  925  
41271016dfa4a08 Huang Rui  2021-12-24  926  free_cpudata2:
41271016dfa4a08 Huang Rui  2021-12-24  927  	freq_qos_remove_request(&cpudata->req[0]);
41271016dfa4a08 Huang Rui  2021-12-24  928  free_cpudata1:
ec437d71db77a18 Huang Rui  2021-12-24  929  	kfree(cpudata);
ec437d71db77a18 Huang Rui  2021-12-24  930  	return ret;
ec437d71db77a18 Huang Rui  2021-12-24  931  }
ec437d71db77a18 Huang Rui  2021-12-24  932  

:::::: The code at line 845 was first introduced by commit
:::::: ec437d71db77a181227bf6d0ac9d4a80e58ecf0f cpufreq: amd-pstate: Introduce a new AMD P-State driver to support future processors

:::::: TO: Huang Rui <ray.huang@amd.com>
:::::: CC: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

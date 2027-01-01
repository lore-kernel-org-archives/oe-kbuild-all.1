Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813252;
	b=YEaACMnM+xWsfe6qpGDT0iKpqapjea9uGDPObUWhtzFhBTWG94yM4G4wCRl0rMiKrD59
	 DVh9SNhYg2Up6nIS0xN0E3pD56yJFymkpHgsShNMxEFvKfcifSjfM7mZKZLeyua+6FLAR
	 yljI5mT8B9GTYtH3iIEJB2dGVA5L7KViqEelNX6dla8gqxrM45twLv8Mh+fgj3Mn9ogvp
	 HWcLYJdAOVCwOwcrl/oL/Vc5lWYNKCcSlGNrMsQGWhuXARe9rF048H9bYtifXDWr9DLQX
	 sve/t1BYhwNOa9P8FfQgnCnh4TWHbUFiR0cw0ckKYIINLlkIuIhaY9Kcb8RHwZfwRIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813252;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PNbeCEwuyLm8EYuZmlkGbjZJ+NTcA/Iw1Ocuyv/mUjI=;
	b=dOSE8ecEGUN7axqv29Ahmm+2S2gMe/8pwxprozOZVl4uJe1uGYDDfxZlRIzukH0u6QUe
	 Qi9DmLPhKk2rPYnml37rJbRUb+5F6t3rP5t7OXekc9Yg9tGWvNmwZLak80796Xh/OOrez
	 kz1YXrzgjBedJ7g+ZsXxxbPrDnSYYlfUgYCFjmDpuJu51oYV91H+2ONh+roMygcgPOBa3
	 RsK0KW2/QXFHhHKmFYWxLaQg9Kdad7L2KhZrb7WT+6pELaICb+tMJyZtyNzmj8vTnKzce
	 0VXXGhdRr1xqC6Ne7pz4uCq7ToS+7JIQlsGJiM61k7JKSeDOFsMbXncbcM7OpxcFPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGX02GOE;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B72F606A684
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 14:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B72F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGX02GOE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798813251; x=1830349251;
  h=date:from:to:cc:subject:message-id;
  bh=PNbeCEwuyLm8EYuZmlkGbjZJ+NTcA/Iw1Ocuyv/mUjI=;
  b=UGX02GOEYR5x91M2+Wwyi2LLdRP53dh0xQZ+AxCUEuxU/JAwkFOeQK+A
   /9Lvqyc3VpXxlJY8DeMkkiD7zMzCtdzc5p7niN+3/M3MDsUTq8iQLA6Ko
   UFV8wz+RnOQlPUYwZZzfB8AUUfmI5Nt2glt7zNoeWifa0cSe7778KOCmp
   bzerZv/5Fopz2F95RruC1rAeaOuQcoY47luqbsQcQh+IcE9nZikDXS1r/
   GV09M7t+hXU2oLPWgL0U7fl57ijp3cgWKGUXdlnaN2OhhRp1ud76SEqc7
   djTogTn1sZEmVhAaD8Z6mkoCcO+C0OFWtusYhKdy9qKQKWN/eOYLWEIoj
   w==;
X-CSE-ConnectionGUID: F2qA5VA0T3+V9OF3wINthA==
X-CSE-MsgGUID: a1to+o9WT2awkysIIyotHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7593434"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7593434"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 06:20:51 -0800
X-CSE-ConnectionGUID: ZbqY5RYQQUmoX1QTBY6yaA==
X-CSE-MsgGUID: ZgHmDzIZRNub/wn5I4Km8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21045268"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 01 Jan 2027 06:20:49 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjdUt-000000000xL-1EGa;
	Fri, 01 Jan 2027 14:20:47 +0000
Date: Fri, 01 Jan 2027 15:20:13 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:pr/239]
 drivers/soc/qcom/smem_dramc.c:235:87: sparse: sparse: restricted __le32
 degrades to integer
Message-ID: <20270101151838.O76OcH0W-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: 1d234eeafc56af8c9af6eee857f41a4310615e78 soc: qcom: smem: Expose DDR data from SMEM
date:   5 months ago
config: s390-randconfig-r2303-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101151838.O76OcH0W-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101151838.O76OcH0W-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1d234eeafc56 ("soc: qcom: smem: Expose DDR data from SMEM")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101151838.O76OcH0W-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/soc/qcom/smem_dramc.c:235:87: sparse: sparse: restricted __le32 degrades to integer
>> drivers/soc/qcom/smem_dramc.c:385:19: sparse: sparse: unsigned value that used to be signed checked against zero?
   drivers/soc/qcom/smem_dramc.c:384:45: sparse: signed value source

vim +235 drivers/soc/qcom/smem_dramc.c

   226	
   227	static void smem_dram_parse_v3_14freqs_data(struct smem_dram *dram, void *data)
   228	{
   229		struct ddr_details_v3_14freqs *details = data;
   230	
   231		for (int i = 0; i < MAX_DDR_FREQ_NUM_V3 + 1; i++) {
   232			struct ddr_freq_table *freq_entry = &details->ddr_freq_tbl.ddr_freq[i];
   233	
   234			if (freq_entry->freq_khz && freq_entry->enabled)
 > 235				dram->frequencies[dram->num_frequencies++] = 1000 * freq_entry->freq_khz;
   236		}
   237	}
   238	
   239	static void smem_dram_parse_v4_data(struct smem_dram *dram, void *data)
   240	{
   241		struct ddr_details_v4 *details = data;
   242	
   243		/* Rank 0 channel 0 entry holds the correct value */
   244		dram->hbb = details->highest_bank_addr_bit[0][0];
   245	
   246		for (int i = 0; i < MAX_DDR_FREQ_NUM_V3; i++) {
   247			struct ddr_freq_table *freq_entry = &details->ddr_freq_tbl.ddr_freq[i];
   248	
   249			if (freq_entry->freq_khz && freq_entry->enabled) {
   250				u32 freq_khz = le32_to_cpu(freq_entry->freq_khz);
   251				dram->frequencies[dram->num_frequencies++] = 1000 * freq_khz;
   252			}
   253		}
   254	}
   255	
   256	static void smem_dram_parse_v5_data(struct smem_dram *dram, void *data)
   257	{
   258		struct ddr_details_v5 *details = data;
   259		struct ddr_regions_v5 *region = &details->ddr_regions;
   260	
   261		dram->hbb = le32_to_cpu(region[0].highest_bank_addr_bit);
   262	
   263		for (int i = 0; i < MAX_DDR_FREQ_NUM_V5; i++) {
   264			struct ddr_freq_table *freq_entry = &details->ddr_freq_tbl.ddr_freq[i];
   265	
   266			if (freq_entry->freq_khz && freq_entry->enabled) {
   267				u32 freq_khz = le32_to_cpu(freq_entry->freq_khz);
   268				dram->frequencies[dram->num_frequencies++] = 1000 * freq_khz;
   269			}
   270		}
   271	}
   272	
   273	static void smem_dram_parse_v7_data(struct smem_dram *dram, void *data)
   274	{
   275		struct ddr_details_v7 *details = data;
   276		struct ddr_regions_v5 *region = &details->ddr_regions;
   277	
   278		dram->hbb = le32_to_cpu(region[0].highest_bank_addr_bit);
   279	
   280		for (int i = 0; i < MAX_DDR_FREQ_NUM_V5; i++) {
   281			struct ddr_freq_table *freq_entry = &details->ddr_freq_tbl.ddr_freq[i];
   282	
   283			if (freq_entry->freq_khz && freq_entry->enabled) {
   284				u32 freq_khz = le32_to_cpu(freq_entry->freq_khz);
   285				dram->frequencies[dram->num_frequencies++] = 1000 * freq_khz;
   286			}
   287		}
   288	}
   289	
   290	/* The structure contains no version field, so we have to perform some guesswork.. */
   291	static int smem_dram_infer_struct_version(size_t size)
   292	{
   293		/* Some early versions provided less bytes of less useful data */
   294		if (size < sizeof(struct ddr_details_v3))
   295			return -EINVAL;
   296	
   297		if (size == sizeof(struct ddr_details_v3))
   298			return INFO_V3;
   299	
   300		if (size == sizeof(struct ddr_details_v3_14freqs))
   301			return INFO_V3_WITH_14_FREQS;
   302	
   303		if (size == sizeof(struct ddr_details_v4))
   304			return INFO_V4;
   305	
   306		if (size == sizeof(struct ddr_details_v5) +
   307			    4 * sizeof(struct ddr_region_v5))
   308			return INFO_V5;
   309	
   310		if (size == sizeof(struct ddr_details_v5) +
   311			    4 * sizeof(struct ddr_region_v5) +
   312			    sizeof(struct ddr_xbl2quantum_smem_data) +
   313			    sizeof(struct shub_freq_plan_entry))
   314			return INFO_V5;
   315	
   316		if (size == sizeof(struct ddr_details_v5) +
   317			    6 * sizeof(struct ddr_region_v5))
   318			return INFO_V5_WITH_6_REGIONS;
   319	
   320		if (size == sizeof(struct ddr_details_v5) +
   321			    6 * sizeof(struct ddr_region_v5) +
   322			    sizeof(struct ddr_xbl2quantum_smem_data) +
   323			    sizeof(struct shub_freq_plan_entry))
   324			return INFO_V5_WITH_6_REGIONS;
   325	
   326		if (size == sizeof(struct ddr_details_v5) +
   327			    6 * sizeof(struct ddr_region_v5) +
   328			    sizeof(struct ddr_misc_info_v6) +
   329			    sizeof(struct shub_freq_plan_entry))
   330			return INFO_V6;
   331	
   332		if (size == sizeof(struct ddr_details_v7) +
   333			    4 * sizeof(struct ddr_region_v5) +
   334			    sizeof(struct ddr_misc_info_v6) +
   335			    sizeof(struct shub_freq_plan_entry))
   336			return INFO_V7;
   337	
   338		if (size == sizeof(struct ddr_details_v7) +
   339			    6 * sizeof(struct ddr_region_v5) +
   340			    sizeof(struct ddr_misc_info_v6) +
   341			    sizeof(struct shub_freq_plan_entry))
   342			return INFO_V7_WITH_6_REGIONS;
   343	
   344		return INFO_UNKNOWN;
   345	}
   346	
   347	static int smem_dram_frequencies_show(struct seq_file *s, void *unused)
   348	{
   349		struct smem_dram *dram = s->private;
   350	
   351		for (int i = 0; i < dram->num_frequencies; i++)
   352			seq_printf(s, "%lu\n", dram->frequencies[i]);
   353	
   354		return 0;
   355	}
   356	DEFINE_SHOW_ATTRIBUTE(smem_dram_frequencies);
   357	
   358	static int smem_hbb_show(struct seq_file *s, void *unused)
   359	{
   360		struct smem_dram *dram = s->private;
   361	
   362		if (!dram->hbb)
   363			return -EINVAL;
   364	
   365		seq_printf(s, "%d\n", dram->hbb);
   366	
   367		return 0;
   368	}
   369	DEFINE_SHOW_ATTRIBUTE(smem_hbb);
   370	
   371	struct dentry *smem_dram_parse(struct qcom_smem *smem, struct device *dev)
   372	{
   373		struct dentry *debugfs_dir;
   374		enum ddr_info_version ver;
   375		struct smem_dram *dram;
   376		size_t actual_size;
   377		void *data;
   378	
   379		/* No need to check qcom_smem_is_available(), this func is called by the SMEM driver */
   380		data = __qcom_smem_get(smem, QCOM_SMEM_HOST_ANY, SMEM_DDR_INFO_ID, &actual_size);
   381		if (IS_ERR_OR_NULL(data))
   382			return ERR_PTR(-ENODATA);
   383	
   384		ver = smem_dram_infer_struct_version(actual_size);
 > 385		if (ver < 0) {

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

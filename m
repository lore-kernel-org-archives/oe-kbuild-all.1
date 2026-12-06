Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=FsesRYUeAQ7A4nScfQVoHiTTA5bhps6BvrOpklxmnuhSofxVktGdGCi7CKrecLJB3Z46
	 +4fumvDGVhwecCD110hV8OZ8vBwN6CyKGgi9+nVSxGxGs2WNK5tQ3f67xlXH2sfIHWwCc
	 oPkRWKk8dnYZWgL91l602+qhGCaSkVMrtc64MJ/ypmLxbr/uk0C4UvEamECqRh9bq63GF
	 byQ1J4PP2cQFmT4wgd75H7alZcmYSFLuG8/puaEETYAGhbU1DxMV4LQ0trDKnabcUu+Qn
	 w/nD+MHGJmEfjOA9ZZifQ6scmMANRElfPKULmr03D1DImipIi3xzYKadFJ0E59dZAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CD/gO1hENwK9NFOdxYpYajlPJLqtJRvT/cm9+tq8uPI=;
	b=T3+PIjOWkSJxtjRkzqvEtolqyZDJ+PTUuxFAkuuR2zg6ZeF/S6smeakUAmfoY16FhG3Z
	 eSQNg7tJPaZlz+3N53PQX0brfFA2+CLMZCrKSBKXiapQaSym76neOjTiruXB2GTury1Zz
	 71BLruJHGdYqxe5PuBTcu6jyX5+OeEjysFPBY5SNvPYFDDmSbyb9rZFpp9YjBBxUnM8AO
	 sa0JKAU1BDUeC/EpjtlatrMwPEkHFSZ28fGSNhusnOQO70j1+rdgJr2D8Wyjx9aTtuMjE
	 12NJ4CxGdSt8K4adZtGzd2OkyTI2Gy2n47FR+LHJrnENBRbvztKDWn8UTGcLfXDH2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZybV6XyY;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2137D606A332
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2137D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZybV6XyY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=CD/gO1hENwK9NFOdxYpYajlPJLqtJRvT/cm9+tq8uPI=;
  b=ZybV6XyY1Kf3AOPi30ll5nUqGdoQDL0nxkmdjsuBmCTWL8nihdVKYwiH
   xNczHbc8dCeIP37GztQZpl2mHhjdNAjdPyancpYzyUF3CJmNtfD4gwE5u
   UJlmqwuqC4W9U1wuBkecy07c/jtrelxpnBDjEr5xbT7IaFU1arSg4fvjC
   fuKw4OPZruEMrBRUZBPznkQqO8natmSDXcwzj44XsgI/kjJd7jv9gvB32
   apdufZokvwksFOtJgsrnmdkx+DVUsdH1NuZlwYQuBJitmUUCluBY/vcJi
   SSl0j92NvJZLpcupFxENMlvxRDnUjjz6rKajfb2Spb0sXYzN6MZ2XnBEK
   w==;
X-CSE-ConnectionGUID: SeUtxP8NS5KQXfe8Bket1A==
X-CSE-MsgGUID: I1Vilps9QFu83EGRcLAk/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498749"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498749"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: wppx61gKTxuY9jdIZA2OKg==
X-CSE-MsgGUID: CxMGW+kJSs6507kpzswQMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968459"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004yH-3ulE;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:29:03 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1]
 drivers/soc/qcom/qcom-geni-se.c:1061:21: sparse: sparse: cast to restricted
 __le32
Message-ID: <20261205145839.ysomYJ6Y-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   04b584496c298e636f429dbcda94f4d338a61e2c
commit: d4bf06592ad68ac4353a81c73e8e662cf88aa2cc [1/1] soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem
config: arm64-randconfig-r2300-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205145839.ysomYJ6Y-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205145839.ysomYJ6Y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205145839.ysomYJ6Y-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/soc/qcom/qcom-geni-se.c:1061:21: sparse: sparse: cast to restricted __le32
>> drivers/soc/qcom/qcom-geni-se.c:1061:21: sparse: sparse: cast from restricted __le16
   drivers/soc/qcom/qcom-geni-se.c:1436:9: sparse: sparse: Initializer entry defined twice
   drivers/soc/qcom/qcom-geni-se.c:1437:9: sparse:   also defined here

vim +1061 drivers/soc/qcom/qcom-geni-se.c

   990	
   991	/**
   992	 * geni_find_protocol_fw() - Locate and validate SE firmware for a protocol.
   993	 * @dev: Pointer to the device structure.
   994	 * @fw: Pointer to the firmware image.
   995	 * @protocol: Expected serial engine protocol type.
   996	 *
   997	 * Identifies the appropriate firmware image or configuration required for a
   998	 * specific communication protocol instance running on a  Qualcomm GENI
   999	 * controller.
  1000	 *
  1001	 * Return: pointer to a valid 'struct se_fw_hdr' if found, or NULL otherwise.
  1002	 */
  1003	static struct se_fw_hdr *geni_find_protocol_fw(struct device *dev, const struct firmware *fw,
  1004						       enum geni_se_protocol_type protocol)
  1005	{
  1006		const struct elf32_hdr *ehdr;
  1007		const struct elf32_phdr *phdrs;
  1008		const struct elf32_phdr	*phdr;
  1009		struct se_fw_hdr *sefw;
  1010		u32 fw_end, cfg_idx_end, cfg_val_end;
  1011		u16 fw_size;
  1012		int i;
  1013	
  1014		if (!fw || fw->size < sizeof(struct elf32_hdr))
  1015			return NULL;
  1016	
  1017		ehdr = (const struct elf32_hdr *)fw->data;
  1018		phdrs = (const struct elf32_phdr *)(fw->data + ehdr->e_phoff);
  1019	
  1020		/*
  1021		 * The firmware is expected to have at least two program headers (segments).
  1022		 * One for metadata and the other for the actual protocol-specific firmware.
  1023		 */
  1024		if (ehdr->e_phnum < 2) {
  1025			dev_err(dev, "Invalid firmware: less than 2 program headers\n");
  1026			return NULL;
  1027		}
  1028	
  1029		for (i = 0; i < ehdr->e_phnum; i++) {
  1030			phdr = &phdrs[i];
  1031	
  1032			if (fw->size < phdr->p_offset + phdr->p_filesz) {
  1033				dev_err(dev, "Firmware size (%zu) < expected offset (%u) + size (%u)\n",
  1034					fw->size, phdr->p_offset, phdr->p_filesz);
  1035				return NULL;
  1036			}
  1037	
  1038			if (phdr->p_type != PT_LOAD || !phdr->p_memsz)
  1039				continue;
  1040	
  1041			if (MI_PBT_PAGE_MODE_VALUE(phdr->p_flags) != MI_PBT_NON_PAGED_SEGMENT ||
  1042			    MI_PBT_SEGMENT_TYPE_VALUE(phdr->p_flags) == MI_PBT_HASH_SEGMENT ||
  1043			    MI_PBT_ACCESS_TYPE_VALUE(phdr->p_flags) == MI_PBT_NOTUSED_SEGMENT ||
  1044			    MI_PBT_ACCESS_TYPE_VALUE(phdr->p_flags) == MI_PBT_SHARED_SEGMENT)
  1045				continue;
  1046	
  1047			if (phdr->p_filesz < sizeof(struct se_fw_hdr))
  1048				continue;
  1049	
  1050			sefw = (struct se_fw_hdr *)(fw->data + phdr->p_offset);
  1051			fw_size = le16_to_cpu(sefw->fw_size_in_items);
  1052			fw_end = le16_to_cpu(sefw->fw_offset) + fw_size * sizeof(u32);
  1053			cfg_idx_end = le16_to_cpu(sefw->cfg_idx_offset) +
  1054				      le16_to_cpu(sefw->cfg_size_in_items) * sizeof(u8);
  1055			cfg_val_end = le16_to_cpu(sefw->cfg_val_offset) +
  1056				      le16_to_cpu(sefw->cfg_size_in_items) * sizeof(u32);
  1057	
  1058			if (le32_to_cpu(sefw->magic) != SE_MAGIC_NUM || le32_to_cpu(sefw->version) != 1)
  1059				continue;
  1060	
> 1061			if (le32_to_cpu(sefw->serial_protocol) != protocol)
  1062				continue;
  1063	
  1064			if (fw_size % 2 != 0) {
  1065				fw_size++;
  1066				sefw->fw_size_in_items = cpu_to_le16(fw_size);
  1067			}
  1068	
  1069			if (fw_size >= MAX_GENI_CFG_RAMn_CNT) {
  1070				dev_err(dev,
  1071					"Firmware size (%u) exceeds max allowed RAMn count (%u)\n",
  1072					fw_size, MAX_GENI_CFG_RAMn_CNT);
  1073				continue;
  1074			}
  1075	
  1076			if (fw_end > phdr->p_filesz || cfg_idx_end > phdr->p_filesz ||
  1077			    cfg_val_end > phdr->p_filesz) {
  1078				dev_err(dev, "Truncated or corrupt SE FW segment found at index %d\n", i);
  1079				continue;
  1080			}
  1081	
  1082			return sefw;
  1083		}
  1084	
  1085		dev_err(dev, "Failed to get %s protocol firmware\n", protocol_name[protocol]);
  1086		return NULL;
  1087	}
  1088	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

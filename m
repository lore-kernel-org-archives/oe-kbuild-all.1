Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829379;
	b=3gvLjB6eSSEeujQyaRNVlOsi+Jq0xSrLTSmYbJncOuuaSOK6iU++V8dil2KvijVj91Hv
	 rEHjnjjMbvEr51aYJjC4xlEss/vYUM3JTInaR2DCbTyH9qmKsctFDKvBBHWm4tZGBp+U6
	 5kyafZZaUSfr3rit+RLFX5ujvLfR/Fz8+d3yn4JSB0aknDsolJY9g2iYGsEg5UMutxQ4k
	 2ZHiW6+LOioUUxvkvLWoJIS/WEZ+8nID4sI5ozFHK7cM7LoeHwHbDx1dJUB+Ml+NdrPkL
	 Y3r0aQxt+CeBuQsahl4ruILLVsn0l0XBfrNAef3z5d83Zu4nXTd3mei9gqXDq83QY3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829379;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=F+gWNBUPm8AV0Fx5ITF2CivYP+ZtRf9d3Ev+iGJaQlA=;
	b=hlpWzkTk++nWeF0sGqJX9A7kC4PmS4LIUom9kC5zWK7j/umFW0Bb4U6d+DkqK5n4Hic1
	 l/5lNy/fWKjABqdm9+LxReO95UEq/YsnC6xprrknGAmQIwscL5StvP9eNTuCbmUw2k+/6
	 rmWsNkoc+Ha9i0RbpkQvlwTm4MtES9WGbce/x048/u0MF5JJGEPiB9y4uUPFvsjHbNBbS
	 n92T1ub1EpSP27HSmpC1AlkZoL55MdtNQYL+J0RrMXuzVuLc/IMJziCDncG5b/PB/Oeyi
	 PLnU0hxHU7T0Pr8z5e0fsyiJ3QtFQIwAG10ZJiRIJV2y4VTFDomD/HgwxDHhQ3sc20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M1E4rHWF;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070CD606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 05:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M1E4rHWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797829379; x=1829365379;
  h=date:from:to:cc:subject:message-id;
  bh=F+gWNBUPm8AV0Fx5ITF2CivYP+ZtRf9d3Ev+iGJaQlA=;
  b=M1E4rHWFbct5VaYZ7QYSSd5Pf31s0Ft2sqzWSajMy//a3MMNXMCvsguw
   +PiEKDqLcaodbT3gND2eBt0UN5xrNUvVhvFheUMnuJ2Id2EnFOLjGAuXC
   jUUyjljyYfRW63mVaJdg0tT9TdScClON7jdeLoeHC/kwh4UN0YMfg6kd5
   aVaOyl0W2AlVmyKSt8SUZJMe7nX0bsxzz2XWm/3CtBu96W3rH9Woj6rVc
   FNiPnl3RYddhBHN72bdxtZ+kLlUur0fmKuLCw0T7Bu50OKH2FC+wif9IA
   ZXy9p7Hiu75YeNQOoDBHUPNYDNBjdqci3UxeTHtz9FNNjvlUSfmws4bx9
   A==;
X-CSE-ConnectionGUID: +7jRWqbwSJi75KQevYW34A==
X-CSE-MsgGUID: GhbDfq/pQJGPufjG4E9zQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6768553"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6768553"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:02:58 -0800
X-CSE-ConnectionGUID: 0RdBHGjbRK22Gtn2Oc0TpQ==
X-CSE-MsgGUID: tS3mNHsUSCGPLiVVsftWfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="10169728"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 20 Dec 2026 21:02:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfVXy-000000000K7-0qYr;
	Mon, 21 Dec 2026 05:02:54 +0000
Date: Mon, 21 Dec 2026 06:02:09 +0100
From: kernel test robot <lkp@intel.com>
To: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>
Subject: [agd5f:asdn-7.2 727/1311]
 sound/soc/amd/acp/acp-sof-mach.c:102:26: sparse: sparse: symbol
 'nau8821_max98388_acp7x_dailink_data' was not declared. Should it be static?
Message-ID: <20261221055916.NqB7AkDa-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://gitlab.freedesktop.org/agd5f/linux.git asdn-7.2
head:   daebab22691416366c30db2ad13ef2d18adf912b
commit: 0b63aa232eef7c1b9edc9324e79e44f8758decee [727/1311] ASoC: amd: acp: add nau8821-max98388 ACP7x machine DAI configuration
config: i386-randconfig-2302-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221055916.NqB7AkDa-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221055916.NqB7AkDa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221055916.NqB7AkDa-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/amd/acp/acp-sof-mach.c:102:26: sparse: sparse: symbol 'nau8821_max98388_acp7x_dailink_data' was not declared. Should it be static?

vim +/nau8821_max98388_acp7x_dailink_data +102 sound/soc/amd/acp/acp-sof-mach.c

    79	
    80	static struct acp_card_drvdata sof_nau8821_max98388_data = {
    81		.hs_cpu_id = I2S_SP,
    82		.amp_cpu_id = I2S_HS,
    83		.bt_cpu_id = I2S_BT,
    84		.hs_codec_id = NAU8821,
    85		.amp_codec_id = MAX98388,
    86		.soc_mclk = true,
    87	};
    88	/*
    89	 * struct acp_dai_link_info - ACP7x DAI link table entry
    90	 *
    91	 * Initializer layout:
    92	 * { name, id, cpu_id, codec_id, capture_only, tdm_mode }
    93	 *
    94	 * @name:		DAI link name
    95	 * @id:			Backend endpoint ID (enum acp7x_be_id)
    96	 * @cpu_id:		ACP CPU DAI endpoint (enum acp7x_cpu_endpoints)
    97	 * @codec_id:	Codec endpoint (enum codec_endpoints, or PDM0/PDM1)
    98	 * @capture_only:	Non-zero for capture-only links (e.g. DMIC)
    99	 * @tdm_mode:	Enable TDM mode for this link
   100	 */
   101	
 > 102	struct acp_dai_link_info nau8821_max98388_acp7x_dailink_data[] = {
   103		{"acp-i2s0-codec", I2S0_BE_ID, I2S0, NAU8821, 0, 0},
   104		{"acp-i2s1-codec", I2S1_BE_ID, I2S1, NONE, 0, 0},
   105		{"acp-i2s2-codec", I2S2_BE_ID, I2S2, MAX98388, 0, 0},
   106	};
   107	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

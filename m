Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875307;
	b=sAintsIsoiMTrrpG9vLfplCsj4hBB/VrQuwP1uvxLuqk5d+9Hu4NfGue+ZZZBzowwAQy
	 aDNnM0Rta7fLK5Bj2OJzbdue8dQwG+9slgpCaxbyDx77ke+kV6P7QMokH5oJn5aJnkEyn
	 9xvoQmbodp4aj5Jeub/5yBrxTJOAY9so4sKRJlNDVQzE82Fl+DynQluowWO+GMGBE6IfO
	 XM/svvzruK0afEmHisFjAM3HNjLLc63TwmZRMGFCH0PuOywUc7gObJqbRRhQRIuVqnIvn
	 s0VD57bIa4u6xIzjU28iGqXL97Rfs5C8bavLhLFbn84pMcGOHxyPlt1ou1XIBmYl8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875307;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7aj3/j1LsKhRqR3yYQstj12jxj9fB5PZcljNosgqZYo=;
	b=dHGVINKTzYhEzF84vjT49K+7gxbG181+x6IHa7KcYIufA9T4dTofba53Md9P4U4qGkB0
	 hawtQzjMe/FW0JYNDI3Pu0ZHVFePU0moUOLxKAV/hnxDGU11YOXTJtALyG6034jX0YEPa
	 nDto2BOiQ1eNtxhxvaOLMZ3EJ/r6PgaLTZbXULxyH09B+sP5bL8a+rCTOWxRYay4OgwPA
	 TXGnO+WTgKgXJTdcjFAXCkikeZUS4d6L+3kkgjq7rOxQ9caEupdkRDrzW4gYvkSxK5du0
	 xLi6AjEtrucOQyjrU5AQ2uZ1p1MVelz2xSlYQTEGw/9cm6xIk7/ilIPu69TDOf4L48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ki5wbCsK;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0571B606A684
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 07:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0571B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ki5wbCsK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798875307; x=1830411307;
  h=date:from:to:cc:subject:message-id;
  bh=7aj3/j1LsKhRqR3yYQstj12jxj9fB5PZcljNosgqZYo=;
  b=ki5wbCsKPjOPS4C6XrdNyHt9O/nH8CYaWa7YZAt6+F691GmmSwYz13sw
   c+/xBenGeh9CV2ulxjHQE4+W1chhqTJs+SllbDgYdjJdozqVrbw+rkdAk
   4WuLBU5hUzVSW+1i6tm+sLD3jXIod0TSxK2PoSeJWmybuBFVUGJoOeDMk
   zEZ5JEnal1AzSd7STzvK4+b9ihu000qe9giv5UWPbd64NhKvXxzMMWCnL
   BvKfRWPQF68MVYzzHCXXlr35cW+T5B03U3LFy6pYJ4vcnrciYtVH0hQYE
   Fxrq13hR82QKbbCCqNF7r7iExNNz0oQKbHtp3ctYlIrzQuXwwFcO6HR/N
   w==;
X-CSE-ConnectionGUID: qhnKcVuESHm09EMH8d78AA==
X-CSE-MsgGUID: jvFRBHXwT2+lwKUUGkNOOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7713147"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7713147"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:35:07 -0800
X-CSE-ConnectionGUID: GyOspXldTrClT3C7vkyUDw==
X-CSE-MsgGUID: RhS9X8DHRoGA4OKsTA7Nsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21506428"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 23:35:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtdn-000000001BS-1V3x;
	Sat, 02 Jan 2027 07:35:03 +0000
Date: Sat, 02 Jan 2027 08:34:15 +0100
From: kernel test robot <lkp@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jarkko-tpmdd:hibernate 3/18]
 drivers/firmware/efi/tpm-security.c:48:undefined reference to
 `tpm_default_chip'
Message-ID: <20270102082429.Gh7k8Nae-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git hibernate
head:   21555d3fc58af93823e57b920a7ef98dfff790dc
commit: 392574abcb9c263d31b39f02f2fe63897c487a72 [3/18] efi: Add a mechanism to modify TPM state depending on kernel security features
config: i386-randconfig-r2103-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102082429.Gh7k8Nae-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102082429.Gh7k8Nae-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102082429.Gh7k8Nae-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: drivers/firmware/efi/tpm-security.o: in function `efi_tpm_check_pcr5':
>> drivers/firmware/efi/tpm-security.c:48:(.init.text+0x88): undefined reference to `tpm_default_chip'
>> ld: drivers/firmware/efi/tpm-security.c:54:(.init.text+0xa7): undefined reference to `tpm_is_tpm2'
>> ld: drivers/firmware/efi/tpm-security.c:69:(.init.text+0x111): undefined reference to `tpm_pcr_read'


vim +48 drivers/firmware/efi/tpm-security.c

    20	
    21	static int __init efi_tpm_check_pcr5(void)
    22	{
    23		struct linux_efi_pcr5_log *log;
    24		unsigned int recorded = 0, changed = 0;
    25		struct tpm_chip *chip;
    26		size_t size;
    27		u32 count;
    28		int i, rc;
    29	
    30		if (efi_pcr5_log == EFI_INVALID_TABLE_ADDR)
    31			return 0;
    32	
    33		log = memremap(efi_pcr5_log, sizeof(*log), MEMREMAP_WB);
    34		if (!log) {
    35			pr_err("Failed to map PCR 5 log\n");
    36			return 0;
    37		}
    38		count = log->count;
    39		memunmap(log);
    40	
    41		size = struct_size(log, digests, count);
    42		log = memremap(efi_pcr5_log, size, MEMREMAP_WB);
    43		if (!log) {
    44			pr_err("Failed to map PCR 5 log\n");
    45			return 0;
    46		}
    47	
  > 48		chip = tpm_default_chip();
    49		if (!chip) {
    50			pr_warn("No TPM available to verify PCR 5\n");
    51			goto out;
    52		}
    53	
  > 54		if (!tpm_is_tpm2(chip)) {
    55			pr_warn("PCR 5 log requires a TPM 2.0\n");
    56			goto out_put;
    57		}
    58	
    59		for (i = 0; i < count; i++) {
    60			struct linux_efi_pcr5_digest *d = &log->digests[i];
    61			struct tpm_digest digest = { .alg_id = d->hash_alg };
    62	
    63			if (d->digest_size > sizeof(d->digest)) {
    64				pr_err("Invalid PCR 5 log entry for bank 0x%04x\n",
    65				       d->hash_alg);
    66				continue;
    67			}
    68	
  > 69			rc = tpm_pcr_read(chip, PCR5_INDEX, &digest);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

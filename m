Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090689;
	b=cM+jn+oOQsCBxB94W2lv82egGAKXsP8B5OB8Hvrn/SjuQJLAKgoJZtrbTOPXqQiZS+Hi
	 jjBxX9yGjOKFRe+9lnlH3yOFr9y23Xce6MqNDDXPXz5Cp9SFSsru4DEGhO6arfCKxX7kJ
	 xXd0a8eKkGy/emZ3HOKYVboy/MUJTezlulN4Xwx67oH2TSV32BWrpcgcUbWd9IYtrMG8A
	 YAJCP32kQ05uz9wzNCduZ4gh8mu4p9oKhFxoVjMWj2a5emJG7Csa03SDvpWfTiIrQLIVU
	 h6zaN8iMd0zvpqTAtKzQRAoH3aICstEDri/l+nbkZU3q0E1gw1YISObGtbmzViQumxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SasBSbpb1JDnQatW9V0Ff1U6zvZecHujqpl/npo6Xt8=;
	b=3TgwZre8DU47Ss8PwHkt+dVmZJeAgPE9zKnhTsrabyGl2jadrFvq4u47LH97wyhIY/ol
	 wgFiernTtW3KPa44SS0re3DG1nmz1f90NfmEIoizZkJFd5M6DMW6heZ1JVtpd8I831sOW
	 nJPP/vIV4HpBbyVGthQpmRCDCFZvXhePr7mgmjzvghlj1J00vXy0wnDL1PqVZ/QpVXx5y
	 JxAImQOR/5CBDHfgfZG0sBNyZZHm2V5iklBWMV8rrkiHFwrXgVxubh6K75D6v4nCx1Y5i
	 z7LwVjakP9n/hyIs/WDHwCuzIX9kJdB97UltiO5BUCfhYeYrOs9T/PPTAsdnWl+Qf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DYfW9oz/";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319CB606A32A
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 02:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319CB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYfW9oz/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796090689; x=1827626689;
  h=date:from:to:cc:subject:message-id;
  bh=SasBSbpb1JDnQatW9V0Ff1U6zvZecHujqpl/npo6Xt8=;
  b=DYfW9oz/naIaQZB3DEOoeab8fH/+Zjyu8AwpJ2pYfc/egMfdYeODSssc
   Cqkx7xB+zH1tp749YroLs4iv/7H77dYEU2JRHKtSAvwpe4WOzJTqVyAq2
   YEbpgkKVbg15a7ICq7irrL8reLvlgvVgcs1K8uL9hds9Hl1tcAI3IuE3m
   UluQ6UBSu2F8aEqFiNG8WzEwByP/fbL07MMSiMp97effkWWe0B8Bfu3+U
   v5f9pg1WoG0Bb4z3I7t6wVMJ6ThkGEuR8qszhgBuEDQxriqvXWX5sgSzx
   +66Hm1ECqg5XGZqnZgAJDbjwP5z6qjLXRDcs/3gPtQENFdr1JpUvz1rru
   Q==;
X-CSE-ConnectionGUID: raDw46TmSTmB9dFU3HHQ8A==
X-CSE-MsgGUID: Y03LHm1oRWOcuSao3R7JVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4909850"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4909850"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:04:48 -0800
X-CSE-ConnectionGUID: zNqq44HaSrKWTCPS1fZrjQ==
X-CSE-MsgGUID: f4QOKXMkQ9GayqfdvGTHBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13273306"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Nov 2026 18:04:47 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYDEa-000000001YE-2h7R;
	Tue, 01 Dec 2026 02:04:44 +0000
Date: Tue, 01 Dec 2026 03:04:05 +0100
From: kernel test robot <lkp@intel.com>
To: Qu Wenruo <wqu@suse.com>
Cc: oe-kbuild-all@lists.linux.dev, David Sterba <dsterba@suse.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [btrfs:pr/1630 14/105] {standard input}:74097: Error:
 operand out of range (0xffffffff not between 0 and 0x3f) `l.slli r7,r2,-1'
Message-ID: <20261201025728.2ncGO3Fi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/btrfs/linux.git pr/1630
head:   418f7723b545cf064fc584529710b28d1347188e
commit: 0cc6acd5731629533408824409be466782f29da8 [14/105] btrfs: add a new 'stripe_len' parameter to btrfs_stripe_nr_to_offset()
config: openrisc-randconfig-r2105-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201025728.2ncGO3Fi-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201025728.2ncGO3Fi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201025728.2ncGO3Fi-lkp@intel.com/

All errors (new ones prefixed by >>):

   {standard input}: Assembler messages:
>> {standard input}:74097: Error: operand out of range (0xffffffff not between 0 and 0x3f) `l.slli r7,r2,-1'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

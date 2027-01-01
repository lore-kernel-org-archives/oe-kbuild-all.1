Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820093;
	b=tuDOlhrYpK9W/s/ZTGVdCXCSYURm8QrREt0HStfO2Jcrz28HN+MZ5vDdv9Luk0dxOCYd
	 VIwD3fsXK00NaxsrAMtK8EbVWrMJNaNE6HN2PlF8GKajMbYC5rfZqqGC5kJxmBOXp2Uat
	 RZ5hAyed0dRfl3+VO0N2gux3R0L2nrYApLtfWbHBQZqY9xsW0sGGRxPG1zsGZurfgXO0P
	 FEuH3afWcvKsbSqZI9VDq6RSRxUuHJhPHjB2uxl8WMzE0RNID8JTVY0lMIdDNtuN7KHe6
	 j2JdC8h7TTSFmKe5NeOyBtctLYhR8J3LjsFR+3Nf+4Z1p5aFvhsgtG3s2NWu66h21Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820093;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sPS/WZFIYb1IVgxrKLw9Si3VbESIEui5i2WuFCtZOdA=;
	b=q8vjfe/BAffmXI0ZDyTZq5fmFKE7PtNgwqAcbWDAkjZXHpbSGZon8t09qkftl9TC67Mh
	 8vTpdLirsGGzd6fJqbImfBC3V4vqlFCS6oIdHYdPG56phvP7pmIPR6Fp/Cyqn+fnq9JxP
	 8CUuq2dkGiyixKLKaGT0LDUjQC+GCXA5/0K7324uKScj7eT8jsD69eFxDUWveY/0NeeD3
	 a3HuqZAu+nCPKWqDOMCjUgsIdCkKeVXPYgc3QCEPo3NBjSqRbRpnutp0dLpKN7Ga/14PV
	 Z5fsGSr7mytC+c7Tmnr6hb+BcGP0MT+laaJ6NynIEXCjG0pIuiauNcpiATHgWqmHrWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UeyK8ZQe;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98111606A68F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 16:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98111606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UeyK8ZQe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798820093; x=1830356093;
  h=date:from:to:cc:subject:message-id;
  bh=sPS/WZFIYb1IVgxrKLw9Si3VbESIEui5i2WuFCtZOdA=;
  b=UeyK8ZQeH6xaKGxeFF4+UnCWpG8cUXIRNIfyNVrm61qOKeoXsfv5onI5
   tUmPfgxyuGS3GQVUKtnV6vj2Vy3zOrqFxR38mysLXeIOiuCbaxEpNjsvZ
   5B4Ip/ZQW1+B33WI4TbXGpfbKoKd6Z9QGCxmFVLyaiQP6aMcDwWMrL0HJ
   evJbS7pQ4cWYzxhsj/+rN7b9GNzNf0tA4HXRQ9ijQytUn+mpjrsTrkYpf
   s6YjNB+rLLjsWuhEsuCRX6/yv1G4uoPSaUquUOtFpebjgNza8BN9y5PLe
   ptWzEtV5xrssJ/gLo3l2e5CAVxEslae6oBFBUF2zuz5CjF+EpUHcwp9Oj
   A==;
X-CSE-ConnectionGUID: 96urZO4ZSwOQGvWi2/Jt/A==
X-CSE-MsgGUID: gU55apYuQc++ZpM7h08G8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7681769"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7681769"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 08:14:52 -0800
X-CSE-ConnectionGUID: dFSTP89ERaiZe278DqYC/g==
X-CSE-MsgGUID: 9pk+TUZhRYy09kkEvwKydQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="17771459"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Jan 2027 08:14:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjfHE-000000000yh-1hVv;
	Fri, 01 Jan 2027 16:14:48 +0000
Date: Fri, 01 Jan 2027 17:14:35 +0100
From: kernel test robot <lkp@intel.com>
To: Hermes Wu <Hermes.wu@ite.com.tw>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/i2c/it6625.c:904:1-20:
 it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks
 __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
Message-ID: <20270101171208.4FI0MDhR-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 142e5f00bd57ffdc03fcec2699f95f0cc6b7e9c6 media: i2c: add driver for ITE IT6625/IT6626
date:   4 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101171208.4FI0MDhR-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101171208.4FI0MDhR-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/i2c/it6625.c:904:1-20: it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
>> drivers/media/i2c/it6625.c:924:1-20: it6625_set_mipi_config_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)

vim +904 drivers/media/i2c/it6625.c

   898	
   899	static void it6625_enable_stream_locked(struct it6625 *it6625, bool enable)
   900	{
   901		struct v4l2_subdev *sd = &it6625->sd;
   902		int val;
   903	
 > 904		lockdep_assert_held(&it6625->it6625_lock);
   905	
   906		v4l2_dbg(3, debug, sd, "%s: %sable",
   907			 __func__, enable ? "en" : "dis");
   908	
   909		val = enable ? B_MIPI_OUTPUT : 0;
   910		it6625_set_bits(it6625, REG_MIPI_CONTROL, B_MIPI_OUTPUT, val);
   911		it6625_update_config(it6625);
   912	}
   913	
   914	static void it6625_enable_stream(struct it6625 *it6625, bool enable)
   915	{
   916		guard(mutex)(&it6625->it6625_lock);
   917		it6625_enable_stream_locked(it6625, enable);
   918	}
   919	
   920	static void it6625_set_mipi_config_locked(struct it6625 *it6625, u32 cfg_val)
   921	{
   922		u8 mipi_data_type;
   923	
 > 924		lockdep_assert_held(&it6625->it6625_lock);
   925	
   926		dev_dbg(it6625->dev, "mipi_data_type = 0x%x", cfg_val);
   927	
   928		mipi_data_type = cfg_val & 0xFF;
   929		it6625_write_byte(it6625, REG_MIPI_DATA_TYPE, mipi_data_type);
   930		it6625_update_config(it6625);
   931	}
   932	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

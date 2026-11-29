Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983270;
	b=jIdVdPRe0i3tYLUJNMirjDrqGg/5r44+/EIKlRaYYJEIC9RB96p8ZwzDe5IGlum3fMCh
	 Et+ULWlVDLcQejJaI9PtI69NXdYZy5Zf4TNupm39aIijdk7BIiPewGehhJgXTFyIzkvPc
	 JIKGzwY6LY+X3AO+FZ6eVbC2RvQkfoqIZQ59pDrC/dQdEIOLO7xY/WRNAYhQVdN+4RsWm
	 kV7bHd2Pm6KdpB/nsEwxswVa3+qmdavulGug3JsjoR5fIWJLvfEUfkNWQezpVefqU7+jx
	 dUox784IS9F6AWtQyxmpJlqcy9xjbQqFC1C887YuLsMIWqE+DN8PLQHfB9v5K3F81Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983270;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3O1axWRbGEOITJJpBXKFwKn6Z4Lz2b7RR+VS9BXcphM=;
	b=HCRctAP6dxyH2+f//MfsNp5Q3SV5Kd2wwvPEMaTVeESp7xCFx0UEyNyIvsvgk6kmSOOd
	 Z6r5qJzeghwG87L2d1p3IcLNIcHOudHlHntJAdpV7uCSQxUEtSv6onTL9sxKMLHWTkYx/
	 wqNRjHKMxHv2aQ+lz2GwsyyW7oqQKiqWj/d1xZtjMGZG3g7uZ+sqvUd/8KQUXyySTHneC
	 6K4GL3di/A6qfTek9mWfNDPChKeZWujcikm+3kjNeijyUUqWLUu2CE/bN29fqlG7Idsph
	 trlErG/IvERp54dnPmBWzdp4ZN2rjSQ5LYqWzfIBgwfk/oC+fKvOcJrcC0GLO4bIReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MZd+iQJy;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF90606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF90606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MZd+iQJy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795983268; x=1827519268;
  h=date:from:to:cc:subject:message-id;
  bh=oMVuv3Riw2za5yylYB3zLlZY7d18Wd58BDDk4fTu/MQ=;
  b=MZd+iQJyr2bpoFc93ecovMEaIJSc2HNaAEBve6OgcSUK2PAbUkoBtY75
   F4rUNFlHdBiY6JCsNhdf7/M/nffu4X9SDP8WGU3Jd/xA4uVqFbRK0vGHz
   rkK8lbEwbnwCdDBljne8FOf8ZLTmk/wEFXTr/MqUNvDUSEJ48wlLPj/70
   aYqBPoiNrPTBCUv6UEknoJGjA//hhXhmVRUt73U5oon9r/I5Zt19S9bII
   ITu/xoQufufkI21zyVCIydCQQ5pkEheR+Zemfu/G11pTUHjsuvjxE8pNP
   q2QFb56xBFQBLEJ32qL+Hk7XjOQOhWc/HUwjcHE5L/ftl3xJhRdEi6494
   g==;
X-CSE-ConnectionGUID: IpF7L6tlS+u9opSeZPwPyw==
X-CSE-MsgGUID: sUsyRzMzQdmn9A1uxLvbng==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4800234"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4800234"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 12:14:28 -0800
X-CSE-ConnectionGUID: DcROvo8xSzOH9wFXw1KOxg==
X-CSE-MsgGUID: zpDI6xdPQXyS++T+ythZuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12779068"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 12:14:26 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXlI0-0000000017i-09pm;
	Sun, 29 Nov 2026 20:14:24 +0000
Date: Sun, 29 Nov 2026 21:14:06 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:fermata 399/444] undefined reference to
 `blk_mq_bpf_resume'
Message-ID: <20261129210332.nywGo5sA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux fermata
head:   99cb897c7745d4bd21c78c19214a3cb54f9161d5
commit: ab51fc17ec98547b2d1aee70d7097086be681687 [399/444] nvme-tcp: Let a struct_ops hold a request, its frame in the request
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261129/20261129210332.nywGo5sA-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129210332.nywGo5sA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129210332.nywGo5sA-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/nvme/host/tcp.o: in function `bpf_nvme_tcp_release':
>> (.text+0x9970): undefined reference to `blk_mq_bpf_resume'
   sh4-linux-ld: drivers/nvme/host/tcp.o: in function `nvme_tcp_init_module':
>> tcp.c:(.init.text+0xb8): undefined reference to `blk_mq_bpf_keeper_register'
   sh4-linux-ld: drivers/nvme/host/tcp.o: in function `nvme_tcp_cleanup_module':
>> tcp.c:(.exit.text+0xa4): undefined reference to `blk_mq_bpf_keeper_unregister'
   sh4-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_probe':
   tc358746.c:(.text+0x1d2c): undefined reference to `devm_clk_hw_register'
   sh4-linux-ld: tc358746.c:(.text+0x1d38): undefined reference to `devm_of_clk_add_hw_provider'
   sh4-linux-ld: tc358746.c:(.text+0x1d3c): undefined reference to `of_clk_hw_simple_get'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

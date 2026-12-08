Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764023;
	b=3BdWav5kRfylco4dXYVqHRTaj6etFSDnDIRr9tJuLz0kmts//8t1bcd5w8fzjo74ioi6
	 HGijZ7EJbmRoDkG1RthXqj9MJK3vK91PYQ0176M1gfHw/i96C10kuWLtHy9RNzrg9kBDX
	 hcnF8HhMpvx2YaXczgz3Hlle4af1gVur/AD6Q4/gkQmMCp0z9kp3NpP2pD+VtDevGq6CG
	 EtIWD06onFqKCfb9ZzJp1bZlCNHeBKovP7YKaZWjbrXk/h80OuHtja3v5fIt0rPnXGuDZ
	 ZK4p+qGdwX/PaXrqZfUFaxyGRQu0iMqMyWNR4sI3F2F+xVJlJxseFqNuHm30r9LE/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qlVxu1NNwsQonN+0sJOw+g5NUhEUnh2k/SP/k3Zh+r0=;
	b=Frv7nXVPnvKjut01RvTHhHHzUBOWKjqxFyjs6CuqfiVSmuJC0/RnCARVR6rtqmTWpFS1
	 +Pr8NAerKp0K2TqqifqKu3qdcIqG7Lw5r6PGGLTxpOA6EZBz+Z6QMb0VAqRzWZxTYwDP/
	 g3rQMbPXrrC86T/yEB+C7qT7R1CuBFvnM/rnJveRR6oR03Ms/qhw/W01FfCx7+C46cNh0
	 RGsTExtVh5XgchdL8niNmjGU3V8tlbeP/EegSvJayrAT9JfPtET9HR3d8DS48X93HzP9l
	 kdTbh4LbnTPFvGhts46BFkT6SkIAef2uS8Q8cVNZkUanSoyELbbxzlTV3d0VJQie+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ccOcmCDh;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A25606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 21:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ccOcmCDh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796764022; x=1828300022;
  h=date:from:to:cc:subject:message-id;
  bh=qlVxu1NNwsQonN+0sJOw+g5NUhEUnh2k/SP/k3Zh+r0=;
  b=ccOcmCDhBHAw6fS7ggDyugor5fi3nb/1x8Nih3+6ZxCSSJKx63qASQ+y
   93RPudE2ADjXkKAcGwr4XiYuDfP7mxaOPYgYg2Bp/uHMIjmyVkcLHg3as
   B7jjLa2o4csTCoviggXLANAs1ku9mFUKsEx2/J2kko4+5pkogsdHW6/Y8
   Ro4XgHXRwapHcQZVPsKEHAzlu+Ayt1UIUwxtYrjW1TTozgsNrmpVWUUbl
   ZEAh39RWe4rsRfOvCSWnhVYKQlYSLOkPnAlzljpIQcJw4XBTplW9HFSU3
   yyg3oQBule2LBCWeFUWVoXhRkI33XAqDr3CKrSkl3755gjXgxWuznzQG2
   Q==;
X-CSE-ConnectionGUID: dBwpFojPRUWC6jfQZMHYow==
X-CSE-MsgGUID: K+rZ0/SlTdCy+TFs4jLvlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5768716"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5768716"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:07:02 -0800
X-CSE-ConnectionGUID: bncJjR3oQcW0mS0Jmq123A==
X-CSE-MsgGUID: gfS7C/RURVSeWgNed9DbNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15097495"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 13:07:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb2Oo-000000000k8-1Yrg;
	Tue, 08 Dec 2026 21:06:58 +0000
Date: Tue, 08 Dec 2026 22:06:00 +0100
From: kernel test robot <lkp@intel.com>
To: Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thesofproject:topic/sof-dev 7661/9049]
 mtk-adsp-common.c:undefined reference to `mtk_adsp_ipc_send'
Message-ID: <20261208215530.IWLdEtQv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Bard,

FYI, the error/warning still remains.

tree:   https://github.com/thesofproject/linux topic/sof-dev
head:   b1b31650a24797ed459da6d18c3be98d25bc52fe
commit: 3e55a76d727eddf6b3bad82139a6788172168a01 [7661/9049] Merge branch 'sound/upstream-20250414' into merge/sound-upstream-20250414
config: arm64-randconfig-r2308-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208215530.IWLdEtQv-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208215530.IWLdEtQv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208215530.IWLdEtQv-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: Unexpected GOT/PLT entries detected!
   aarch64-linux-ld: Unexpected run-time procedure linkages detected!
   aarch64-linux-ld: sound/soc/sof/mediatek/mtk-adsp-common.o: in function `mtk_adsp_send_msg':
>> mtk-adsp-common.c:(.text+0x4c): undefined reference to `mtk_adsp_ipc_send'
   aarch64-linux-ld: sound/soc/sof/mediatek/mtk-adsp-common.o: in function `mtk_adsp_handle_request':
   mtk-adsp-common.c:(.text+0xe0): undefined reference to `mtk_adsp_ipc_send'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

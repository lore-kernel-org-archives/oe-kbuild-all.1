Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068521;
	b=UbfeIQNbsl+X0Ms7KHxrT1PBx+hs8u4uQl53F63r4HDPRBsz41dmF0kM5uMLOnKVO3Am
	 QO6OjqDYnp0FxPJe5jQOEFT62bpjNME2HQEtFpfY5zyTrkvD0Qhe1Y86TM5TIvfIlER2K
	 OUZ/Mi61hVRwHC9sFzP+CEnFgC0dBhP4MQj+YuAEWXtkF5GNrnHRoDA6fKLMNPFFD3AB/
	 hOPTRgoXynzn/eXjsEK+9vtcqWAwEbxg0DBJYTlJBUq1GpZge7v/uCEVyzDbes0EErUVS
	 GEMSkPrPN9CzgnDCMN95p/VLJGYq7O3oLNgLvj2UZsPXzDob9nIPX+5xqLx5NNgq9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TX8qjxYxFHSJAuaUt2LsQvKkmY8eeoAylMmikEPmAvQ=;
	b=5AzwIAFBJhwJ7MoYknd8f9ojJ76iFtgvF6on0FwaSxR0LJmrylMGCIpt9ZnemwKVUGus
	 BlAXkvXtSkh2iOj1Nbq2QAB0JLf/836dNpr52pKObPbnLSFgqHGItVmsNJSvwL5HINwp0
	 mvZYu1Lvkr4VRIuf1xrjkQFDGV376EjD0KiZ7HyxT9Os1QoIUTbUTaHoFUTuUHek9F8uy
	 4WCtKlFSSg5CpqKdVWL1JlcQPSx50v9Umm+pfIubDd7CgDYSfs1Wako/A99j3zr/I/qAM
	 svkvZoDN0gLWQjLc+zdsA7pchPNZ3CNr3lFBlXFm9fOMKaCahVcdL3GKnwoX7OniKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mlYmqtjM;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123D9606A329
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 19:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mlYmqtjM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068522; x=1827604522;
  h=date:from:to:cc:subject:message-id;
  bh=TX8qjxYxFHSJAuaUt2LsQvKkmY8eeoAylMmikEPmAvQ=;
  b=mlYmqtjMTrQdydT9MnjfoK3PdA5STUTej5Kd0WMC6FlFYSd7cRNJeoEO
   yTKtmWTsxJF2a9FXJnC0unSK1l9D9PoolbJJth8DNh2CNb5LPr+h8eQtO
   orCDvzFzOdCLf4sw5CaFCRBA920Tt2DA/xUDDRwkqxoN1E+R6lm9sIfh0
   qRCdFJ0ZA6PKpq2+7R2NPeeETDM6wpn0jJCsPopsv3T5xcy9SeQWs6Epf
   ui1I9bni7V/oS1JxIH6jpA8AHUgjJga58VjgCuhG8i2fwT4nCkXW3CMDS
   Vl6p+uIYdbsXNCxSlDaOg1kTxKxCv7jCkz7DW0B1cvVh0aYju8tuFyg7f
   Q==;
X-CSE-ConnectionGUID: O4rXSvWvSCS5NqOgFwgsYg==
X-CSE-MsgGUID: LrHLTh3KTU6GwsXd/ra8iA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4854919"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4854919"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:55:21 -0800
X-CSE-ConnectionGUID: USjxd54nQxyvNXaefdt3Tg==
X-CSE-MsgGUID: LsahS5YxTv2uTCHtAZBKBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13339857"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 11:55:19 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY7T2-000000001Rm-37Nj;
	Mon, 30 Nov 2026 19:55:16 +0000
Date: Mon, 30 Nov 2026 20:54:31 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 535/535]
 arch/arm64/kvm/hyp_trace.c:595:36: warning: 'hyp_trace_ops' defined but not
 used
Message-ID: <20261130204802.pTftdBCc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   85755440ef5a7c9031783edad129242c364585f6
commit: a6af57723d00e6d80d21f6171f3cb4574aba159d [535/535] ANDROID: KVM: arm64: Remove the non-consuming hyp trace interface
config: arm64-randconfig-2002-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130204802.pTftdBCc-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130204802.pTftdBCc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130204802.pTftdBCc-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/hyp_trace.c:595:36: warning: 'hyp_trace_ops' defined but not used [-Wunused-const-variable=]
    static const struct seq_operations hyp_trace_ops = {
                                       ^~~~~~~~~~~~~


vim +/hyp_trace_ops +595 arch/arm64/kvm/hyp_trace.c

34305ad4b1bbf0 Vincent Donnefort 2022-08-25  594  
34305ad4b1bbf0 Vincent Donnefort 2022-08-25 @595  static const struct seq_operations hyp_trace_ops = {
34305ad4b1bbf0 Vincent Donnefort 2022-08-25  596  	.start	= ht_start,
34305ad4b1bbf0 Vincent Donnefort 2022-08-25  597  	.next	= ht_next,
34305ad4b1bbf0 Vincent Donnefort 2022-08-25  598  	.stop	= ht_stop,
34305ad4b1bbf0 Vincent Donnefort 2022-08-25  599  	.show	= ht_show,
34305ad4b1bbf0 Vincent Donnefort 2022-08-25  600  };
34305ad4b1bbf0 Vincent Donnefort 2022-08-25  601  

:::::: The code at line 595 was first introduced by commit
:::::: 34305ad4b1bbf0b1938712ef0070a78d8b2c3583 ANDROID: KVM: arm64: Add host support for the nVHE hyp tracing

:::::: TO: Vincent Donnefort <vdonnefort@google.com>
:::::: CC: Vincent Donnefort <vdonnefort@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

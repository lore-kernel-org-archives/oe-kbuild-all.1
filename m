Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078363;
	b=5OmDt+57PBi1VZNk+Dxti5ThzLtql27AaF8EGdBrdkgqxO5XZpX6JlonXZmaDymlFxqR
	 IGRJiAx7bCSk1AVg9drRhztzIKB8DcQWt4EbDj8KIRBS5pLYhuEI00cC1Fs9sRCyncycu
	 tYghv8hvYeQRa+gEeBro/62Ocvdv6o5CfeS+Ex4wQMipKuNq/9cueRCeDskdHn/iyl2QC
	 65njZXWSbnllge1GMnJIqrIlia/Gq2mMSp2nE3G0AHQVlsoFTQBsmSNZ1csoaGXxHCSf/
	 mqLNuHCEeFvM/AQgySZEL9Q3CpDs5U9pxICCAfumu86s92AAHc+8On8Hox3/ciwZiug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078363;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dn3W5W3mx+EQQbX75mXhx+PKv8WockEGbVmhEQtpwgw=;
	b=4zQvNVvY/mBGs4e8NYpEXSV9UR4ABt29UcGitGFVWBOQLFq0lAuxnrd3UlrYJ7O/xVc1
	 MnMvudxMJAXa97h2qoSZeI3O+AO1MyDcslHuAszGP0m6Zq49E7gnjDfIfqBN1prVghI3O
	 0dIsj3g8AEcxfAQ/GSC12NKBj1LrUQoHaZRJJVjl8C3QAioV2nkaaArJHlu6Tc9VMTup1
	 cPfl+ZqQ4d21cDIsMQIu+JhJQnom0+36KqziaWhB1fExjEv2ErctCcglAyDjh7RHi2ZOs
	 PMDPcTSMAIQMmbb6oBQlSJHAMWHJ//Pl3bZNygwjOE0uHMDZG6lUsBzwx1S2uwc7Q9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsIq9gA+;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00B5606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 22:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsIq9gA+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796078363; x=1827614363;
  h=date:from:to:cc:subject:message-id;
  bh=dn3W5W3mx+EQQbX75mXhx+PKv8WockEGbVmhEQtpwgw=;
  b=WsIq9gA+3mWpeFX7DfjbYGmws4NFibIDIzYtGZWVUKLVv/BnQm0cgjkM
   yy+eq7iiweSxTIiUI6DX8/8W3lstasndJ4oxuvpcEiVS86z5/9JwP+1Aa
   36pTRL4zI27R5dElmYjlF+nbDVOFGMx2mA/sKuRqDQR080fKhbP5K939t
   geGT+1sccfxXpC4/YtKglbaqCQM8vTMWHDGsco0ew4T33AX1F8riDc6FR
   plMYtGnpwY1fWKqAfP+aR3Wkk+5yWZSeLbsBVfrEkVaoCwdFpFdVpg4cS
   JoitaId+uA5ih0zZGWQF6x5Cj2Gjhi7IalLIis+ACO2C1fC7E5pLW53ac
   w==;
X-CSE-ConnectionGUID: pHoQ1+xaQ2ivgqXsIPSSnw==
X-CSE-MsgGUID: uGxFPnZxTiG2hu3rDrXsdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4835555"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4835555"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:39:22 -0800
X-CSE-ConnectionGUID: 6B5iVmSVS3+5n7F8INDiHw==
X-CSE-MsgGUID: geis2CizQQu8GG2QSDS4HQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13293824"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 30 Nov 2026 14:39:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYA1m-000000001Ss-2Uvh;
	Mon, 30 Nov 2026 22:39:18 +0000
Date: Mon, 30 Nov 2026 23:39:11 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.15 1/1]
 arch/arm64/kvm/hyp/include/nvhe/mem_protect.h:57:41: error: initializer
 element is not constant
Message-ID: <20261130233125.cCwLD6Zp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Quentin,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   f6a86218cc5b93cded154b30dc5695780aaf8b61
commit: f4c9f74c6bf846c2a77b25a8d93509e9ea00192a [1/1] ANDROID: BACKPORT: KVM: arm64: Zero protected guest pages on teardown
config: arm64-randconfig-2002-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130233125.cCwLD6Zp-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130233125.cCwLD6Zp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130233125.cCwLD6Zp-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/arm64/kvm/hyp/nvhe/tlb.c:11:0:
>> arch/arm64/kvm/hyp/include/nvhe/mem_protect.h:57:41: error: initializer element is not constant
    static const pkvm_id pkvm_host_poison = pkvm_hyp_id + 1;
                                            ^~~~~~~~~~~
   arch/arm64/kvm/hyp/include/nvhe/mem_protect.h:57:22: warning: 'pkvm_host_poison' defined but not used [-Wunused-const-variable=]
    static const pkvm_id pkvm_host_poison = pkvm_hyp_id + 1;
                         ^~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/include/nvhe/mem_protect.h:55:22: warning: 'pkvm_host_id' defined but not used [-Wunused-const-variable=]
    static const pkvm_id pkvm_host_id = 0;
                         ^~~~~~~~~~~~
--
   In file included from arch/arm64/kvm/hyp/include/nvhe/iommu.h:8:0,
                    from arch/arm64/kvm/hyp/nvhe/mem_protect.c:19:
>> arch/arm64/kvm/hyp/include/nvhe/mem_protect.h:57:41: error: initializer element is not constant
    static const pkvm_id pkvm_host_poison = pkvm_hyp_id + 1;
                                            ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/mem_protect.c: In function '__pkvm_host_reclaim_page':
   arch/arm64/kvm/hyp/nvhe/mem_protect.c:1804:2: error: case label does not reduce to an integer constant
     case pkvm_host_id:
     ^~~~
   arch/arm64/kvm/hyp/nvhe/mem_protect.c:1807:2: error: case label does not reduce to an integer constant
     case pkvm_host_poison:
     ^~~~


vim +57 arch/arm64/kvm/hyp/include/nvhe/mem_protect.h

    53	
    54	typedef u32 pkvm_id;
    55	static const pkvm_id pkvm_host_id	= 0;
    56	static const pkvm_id pkvm_hyp_id	= (1 << 16);
  > 57	static const pkvm_id pkvm_host_poison	= pkvm_hyp_id + 1;
    58	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176028;
	b=ZmmRRXcUMdiNc6D0mosHRy3wmb6WwfbsQfb9+VCkyCCZIh5zcINUEYaByInDw79EqktH
	 OKsBnfc0im2S5VgbsmoxtVGOKXwp2FTf+e8qASxZ8qmsBfD8gpKuLYSETKXdLkKsYbzGm
	 V2dv/gspBP+7QnnZFIiyRMYPZoXqcBfhc6LGznCaRizL71itHxuf+lNr+6uDZge93ZzUh
	 pGcMKAtCmmxgxnCMbmvMmtnlayIdfzUwmoTCOf8J9FjuX/sA2nvmWjM2VxeR7+t/zPPeY
	 /s3UClRnIaz+2HN2MfJljE6/0kmqKnwpMmjr1C4iET7317l8/jiuCTojKalaFmujI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5OIE064PGCOFi5oLNSpHnSeXEvvpuFIVSyhoIfG42Q0=;
	b=TO5DgR2wu3yCm2hUYAz7EFx3I3VA4iEteh/MlhCDskmXs2WiNXVWol+0UNBL6K4A2IVe
	 cJn4LHVlw7AgSEShIRGhZiFW3UOKwS+jlzkXig/2O/ZaUxHysmPaXAS/BDnrQZRjypzb7
	 Em92u8ho+TF1rMD3bIyHGgejADAbX/ZyNynGXwZ8gTR122H5If/zNjoUn/FFch8m9gsc+
	 eXHtN6H6Lw51d3aWq8KK8xBoCUciTk8LvbhxUBNXDNyuDkZ6tNT1B3k5/myaSunpyLmLS
	 Zi5FNwGer+D/wjY6gxkEhP1kOmGBE+VAj8J7yPx132mCF58DFmOViaLNVLsb+QSxQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wr95LytN;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D30606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 05:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wr95LytN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176027; x=1829712027;
  h=date:from:to:cc:subject:message-id;
  bh=5OIE064PGCOFi5oLNSpHnSeXEvvpuFIVSyhoIfG42Q0=;
  b=Wr95LytNP5ag+kytGYDmoAX5PHEBK9QfRCQGeddi7+P/synLFMMY/DOP
   3ihrYHoqPcceviGWIBFZQk1ln/T7ITVABpZzSIMOz4K0PMieop4s8Zagv
   vhJVnYdV8yGWGqscvP2+POL4yzORr1vJVBu6Xb15v/89Cgvh+myzVRAal
   xdf6DuxExgGXVWTi/WUNJfE/Wr7knDkAR2OMnI7+7QvICiA2fKsRpgTn9
   dkL4qoyRA0HbzbhWxhKkr/ATKy4gE5aSvF4tYXpWMJp90UWZLG7XYHd8F
   sidSGtOlorp1VjWgI7xjZJePnJXLWf8/BTcwqnaUoth6O07DTp6Ai0Mpl
   g==;
X-CSE-ConnectionGUID: FXItWM4KT8KXSpKYvbsbDA==
X-CSE-MsgGUID: UOMZ4TqOSTSB4F+byoU8YA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133862"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133862"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:20:26 -0800
X-CSE-ConnectionGUID: /W87t2v0Rn2cPQzMZJfZSg==
X-CSE-MsgGUID: a+syY7W7T2arqQVq604PQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="20369949"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 24 Dec 2026 21:20:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgxj4-000000002CZ-1MkX;
	Fri, 25 Dec 2026 05:20:22 +0000
Date: Fri, 25 Dec 2026 06:20:00 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 2/2]
 arch/arm64/net/bpf_jit_comp.c:2368:6: warning: no previous prototype for
 function 'bpf_jit_supports_ptr_xchg'
Message-ID: <20261225060953.7aNAViqB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   c0a5051a72853684b8d1badb447b68bed00a3f92
commit: 44f6b01693b874ac5830b837dc04faf03b0d60e3 [2/2] bpf, arm64: Enable the inline of bpf_kptr_xchg()
config: arm64-randconfig-2004-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225060953.7aNAViqB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225060953.7aNAViqB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225060953.7aNAViqB-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/net/bpf_jit_comp.c:2368:6: warning: no previous prototype for function 'bpf_jit_supports_ptr_xchg' [-Wmissing-prototypes]
    2368 | bool bpf_jit_supports_ptr_xchg(void)
         |      ^
   arch/arm64/net/bpf_jit_comp.c:2368:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2368 | bool bpf_jit_supports_ptr_xchg(void)
         | ^
         | static 
   1 warning generated.


vim +/bpf_jit_supports_ptr_xchg +2368 arch/arm64/net/bpf_jit_comp.c

  2367	
> 2368	bool bpf_jit_supports_ptr_xchg(void)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

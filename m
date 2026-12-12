Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072949;
	b=FAYPTPL8dOEcP8Mhqd4NjLUFQGCaLOPzjw6yy4j1u17d40NJIAucNRG6a2zLKq0XJuan
	 LZrNmPi0ktW6xV4C2mZU9DdkHX8WmFlzgOINzhYj4DFAubfLEQsITmDnuLso7b/Knt0sH
	 WTONJcD/yY4CGmavkCc19wS454iHYvOoL2k3T2oTzhmMsDJogVdSH7wyFSuYwxfZh86tK
	 48xXFPfhVEEim+FH2oI+ciDYLS56V9EXZiKKufrN6EquhWmUGK3nEFae+YAayITYjGBNs
	 WANcIHl/iFvmLLB0rxjwUkKTPWYioG2NDyJX5ZNpyvKux3+pYinQ5sX56loOwTvnNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072949;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tbRU/fUY+gP44ANOW7Zpag+DQBmog0Sv6gOB/3lQeUA=;
	b=SX32nrZA+ILbxuS3K6IYeWHroR/42WwdytsZloHuybd7o8vwwU5CihS8aS4Y/gfzZPRL
	 4c0TQ+Kyk8XO1kZbOvMLxwilJbr/UeROPzbzNZUTxXrAnVbh/ZBEYbVL9gEzo2JjkTXyx
	 YTbYbR693yvtkEiAWRFMkyjQDOGZWA4Wk9ZrH/0p73WcAOxs2d9loxsfLguFuzn+D+pMm
	 et807MpFiSF2PzrbA6B71D9HkI9OrpFx9c3ThOZrYvjwXD6lOMrF6upNj7tzkaoQ/AFgH
	 ORzcIRDq0/OjzevErrdINE9Uq9J0eR1SHqYsSzRDi6nvgYZyrQSOUB2ORLeZyd8qOYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fYc6K166;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7884606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 10:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7884606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fYc6K166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072949; x=1828608949;
  h=date:from:to:cc:subject:message-id;
  bh=tbRU/fUY+gP44ANOW7Zpag+DQBmog0Sv6gOB/3lQeUA=;
  b=fYc6K166oDETNzUBvaVufZxSj/T1wufmk/17i+4W2wNeTa5uisU9/pNf
   Os8QH3uA3rhy3MM12C5CG+ikvdSm1i5KeEwzPReXDORnpHsihfnoHlWGU
   cZwJia3+OA+DftDJDv0zsMAPGngvRa2TM7AkfYOlp9/Fvcgm/wtsHE9nB
   zhqojcNAFgN/T/IrINktBPHuS908xM1wHIdeze9CZ7tXrXnfgw15vOJL4
   mL+XDc+mllMp1WYbpjgJ0iasRmX2S7Ubm2fTyRXwzJPlUH/wDTE6iRopM
   4DA1LDXQOFzPTSaAK7pYM8Dy2vvhzxrfKbIigrDleZTFBWadlLTaCstP+
   Q==;
X-CSE-ConnectionGUID: Or00bUSpTpGLCz3dWnm6lg==
X-CSE-MsgGUID: u4ILYk19RdCuknKgVwYwVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6009187"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6009187"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:55:49 -0800
X-CSE-ConnectionGUID: 6K42BGCISaS1nbUA06q65Q==
X-CSE-MsgGUID: lkvmlTMSQdCtP0xSA7mrBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15863857"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 12 Dec 2026 02:55:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcKlV-0000000029X-07Kd;
	Sat, 12 Dec 2026 10:55:45 +0000
Date: Sat, 12 Dec 2026 11:55:30 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline 117/117] warning: use of a
 disallowed method `core::ffi::CStr::as_ptr`
Message-ID: <20261212115046.QA7cNMcf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android-mainline
head:   7167ec4a7600c2750898088d4220c62bf453cbba
commit: d9af186ea59246bde4e7de4fea7c77bc14d33cfd [117/117] ANDROID: rust: add anon_inodes related APIs
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261212/20261212115046.QA7cNMcf-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212115046.QA7cNMcf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212115046.QA7cNMcf-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> warning: use of a disallowed method `core::ffi::CStr::as_ptr`
   --> rust/kernel/anon_inodes.rs:340:18
   |
   340 |             name.as_ptr().cast(),
   |                  ^^^^^^ help: kernel's `char` is always unsigned, use `as_char_ptr` instead: `kernel::prelude::CStrExt::as_char_ptr`
   |
   = help: for further information visit https://rust-lang.github.io/rust-clippy/rust-1.96.0/index.html#disallowed_methods
   = note: `-W clippy::disallowed-methods` implied by `-W clippy::all`
   = help: to override `-W clippy::all` add `#[allow(clippy::disallowed_methods)]`

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

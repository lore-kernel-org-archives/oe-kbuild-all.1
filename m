Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424977;
	b=5MzcX1VIOLsYC2D8dprGKEg3/Ws+xYM1TrEqjisfLbmysQ/HcgoCEbPIhl0gvM9yp2p8
	 FaKT1ineIDCuH1pHSRGPeEKGgneEVwWji9r0YZx/D7fl2cNcTSnqEFQcEBDFPO5paIZGh
	 U/2vbOrkB4lqELp+xUQ3HFTvPj1CYIR4HYl0fvbTLSc2uJdAdGxqpxS4XDsQMhDquZh1Q
	 k7T+LItfYNRSGMEXN6MZg3dHvfUdWYP8v/M0eknvLUABRuHPk5iCH3gIFgejs7nNJODFi
	 lbG89EZ/XNCXwU0hYTkFTgCnpTgkx8B//YnvWpIF/xrgqeqCGOFev7y9ESyvfgCLZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rXQEK7SdFzc4W4jZO2N76GXCPqROoRMK53s9CUtDfT8=;
	b=pgG+uaHCXMPIc/EUkDlJN7lvIqqiH4SeVtEVwLIZukXWKyeAAZH0FtDpJ2XsMFG+x6R4
	 +WkPCUANr0rZJcc+E2TDOu6q1g675IXHnuDhnAzD/i7Fy6+OwL22bWH+8sUgIcR3pYH/r
	 HB4gWGDIzHqZiuK+6GxNTNknRj7KQlPywVHXfCpNNd2gXEb8bNDFuAgNAzXqyQbVqTVLy
	 plsrWFiDRbt2eZy7De6We165LaqJH8z+DDeiKsaEgLycJczSJtJ0HUDp/UWT8jOS223tr
	 th1BUjS4eY/+WC5gOK7f1aTHwZLox7NAtna6RaqKBd/WZlkelhZfdVfhP2LDqahxQcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CLAdmbJW;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B5E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 12:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CLAdmbJW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797424977; x=1828960977;
  h=date:from:to:cc:subject:message-id;
  bh=rXQEK7SdFzc4W4jZO2N76GXCPqROoRMK53s9CUtDfT8=;
  b=CLAdmbJWPAlU82/GtALSOuC0JyMi12TVxNNI3VRvP7lC23fIUlKY3U/M
   390BIP7G7VV+ngdXc4JawMKr1niJMXd4w2Mz9gOceowTCKdo4vZZA6KnA
   g3eUE3ntsElqakxLUsT+m3MP0yNQRy/Lr0LAsHIykd0sNXS5+zSNBAvF+
   qolKN7Xx5iO+FkgmWlwqtwTifuvNXqWBXEpvpLm3Xrr+ZbMwO19+cU5YY
   P9Dbj80HGefZRHKPp94AV27YkfgbihjY53gMUVyP+nX0jRKpFZNctR/wr
   4IrC2DhCFtXDCTiGF74go47L2dvs3Fx7adzoSPH1br9EKVIP72Cg22Uq6
   Q==;
X-CSE-ConnectionGUID: wvFDKNgsR+e5aPMbp2wReA==
X-CSE-MsgGUID: 1otYMsd5SLqd58VgXzkyqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6384883"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6384883"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:42:56 -0800
X-CSE-ConnectionGUID: DxxoA2xpSNaHF3HpPPrj1Q==
X-CSE-MsgGUID: NxD7BOZqTLuUWsBfmnLHcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17241341"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 04:42:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdoLM-000000003kD-1WPc;
	Wed, 16 Dec 2026 12:42:52 +0000
Date: Wed, 16 Dec 2026 13:42:07 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:x86-saferet-intr-fixup-v2 10/11]
 arch/x86/entry/entry_64.S:327: Error: junk `1940' after expression
Message-ID: <20261216133311.OpMmjfcS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git x86-saferet-intr-fixup-v2
head:   84d9f93ff7cee918144ec949e5af4cba4aa3f1c0
commit: 7d8d0f324e46452fc833e8fd23ec98adae6f4c19 [10/11] x86/entry: Move __FIXUP_INTR_SAFERET fixup out of line
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261216/20261216133311.OpMmjfcS-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216133311.OpMmjfcS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216133311.OpMmjfcS-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/x86/entry/entry_64.S: Assembler messages:
>> arch/x86/entry/entry_64.S:327: Error: junk `1940' after expression
   arch/x86/entry/entry_64.S:335:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:354:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:940:    Info: macro invoked from here
>> arch/x86/entry/entry_64.S:327: Error: junk `1940' after expression
   arch/x86/entry/entry_64.S:335:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:354:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:940:    Info: macro invoked from here
>> arch/x86/entry/entry_64.S:347: Error: unrecognized symbol type ""
   arch/x86/entry/entry_64.S:354:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:940:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:327: Error: junk `2011' after expression
   arch/x86/entry/entry_64.S:335:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:354:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:1047:    Info: macro invoked from here
   arch/x86/entry/entry_64.S:327: Error: junk `2011' after expression
   arch/x86/entry/entry_64.S:335:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:354:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:1047:    Info: macro invoked from here
>> arch/x86/entry/entry_64.S:347: Error: unrecognized symbol type ""
   arch/x86/entry/entry_64.S:354:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:1047:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:327: Error: junk `2113' after expression
   arch/x86/entry/entry_64.S:335:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:364:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:1209:    Info: macro invoked from here
   arch/x86/entry/entry_64.S:327: Error: junk `2113' after expression
   arch/x86/entry/entry_64.S:335:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:364:   Info: macro invoked from here
   arch/x86/entry/entry_64.S:1209:    Info: macro invoked from here
>> arch/x86/entry/entry_64.S:347: Error: unrecognized symbol type ""
   arch/x86/entry/entry_64.S:364:  Info: macro invoked from here
   arch/x86/entry/entry_64.S:1209:   Info: macro invoked from here


vim +327 arch/x86/entry/entry_64.S

cfa82a00533f70 Thomas Gleixner 2020-02-25  318  
cfa82a00533f70 Thomas Gleixner 2020-02-25  319  /**
cfa82a00533f70 Thomas Gleixner 2020-02-25  320   * idtentry - Macro to generate entry stubs for simple IDT entries
cfa82a00533f70 Thomas Gleixner 2020-02-25  321   * @vector:		Vector number
cfa82a00533f70 Thomas Gleixner 2020-02-25  322   * @asmsym:		ASM symbol for the entry point
cfa82a00533f70 Thomas Gleixner 2020-02-25  323   * @cfunc:		C function to be called
cfa82a00533f70 Thomas Gleixner 2020-02-25  324   * @has_error_code:	Hardware pushed error code on stack
cfa82a00533f70 Thomas Gleixner 2020-02-25  325   *
cfa82a00533f70 Thomas Gleixner 2020-02-25  326   * The macro emits code to set up the kernel context for straight forward
cfa82a00533f70 Thomas Gleixner 2020-02-25 @327   * and simple IDT entries. No IST stack, no paranoid entry checks.
cfa82a00533f70 Thomas Gleixner 2020-02-25  328   */
e2dcb5f1390715 Thomas Gleixner 2020-05-21  329  .macro idtentry vector asmsym cfunc has_error_code:req
cfa82a00533f70 Thomas Gleixner 2020-02-25  330  SYM_CODE_START(\asmsym)
37064583f63eca Josh Poimboeuf  2023-02-10  331  
37064583f63eca Josh Poimboeuf  2023-02-10  332  	.if \vector == X86_TRAP_BP
37064583f63eca Josh Poimboeuf  2023-02-10  333  		/* #BP advances %rip to the next instruction */
4708ea14bef314 Josh Poimboeuf  2023-03-01  334  		UNWIND_HINT_IRET_ENTRY offset=\has_error_code*8 signal=0
37064583f63eca Josh Poimboeuf  2023-02-10  335  	.else
4708ea14bef314 Josh Poimboeuf  2023-03-01  336  		UNWIND_HINT_IRET_ENTRY offset=\has_error_code*8
37064583f63eca Josh Poimboeuf  2023-02-10  337  	.endif
37064583f63eca Josh Poimboeuf  2023-02-10  338  
8f93402b92d443 Peter Zijlstra  2022-03-08  339  	ENDBR
cfa82a00533f70 Thomas Gleixner 2020-02-25  340  	ASM_CLAC
c64cc2802a784e Lai Jiangshan   2022-04-21  341  	cld
cfa82a00533f70 Thomas Gleixner 2020-02-25  342  
cfa82a00533f70 Thomas Gleixner 2020-02-25  343  	.if \has_error_code == 0
cfa82a00533f70 Thomas Gleixner 2020-02-25  344  		pushq	$-1			/* ORIG_RAX: no syscall to restart */
cfa82a00533f70 Thomas Gleixner 2020-02-25  345  	.endif
cfa82a00533f70 Thomas Gleixner 2020-02-25  346  
cfa82a00533f70 Thomas Gleixner 2020-02-25 @347  	.if \vector == X86_TRAP_BP
cfa82a00533f70 Thomas Gleixner 2020-02-25  348  		/*
cfa82a00533f70 Thomas Gleixner 2020-02-25  349  		 * If coming from kernel space, create a 6-word gap to allow the
cfa82a00533f70 Thomas Gleixner 2020-02-25  350  		 * int3 handler to emulate a call instruction.
cfa82a00533f70 Thomas Gleixner 2020-02-25  351  		 */
cfa82a00533f70 Thomas Gleixner 2020-02-25  352  		testb	$3, CS-ORIG_RAX(%rsp)
cfa82a00533f70 Thomas Gleixner 2020-02-25  353  		jnz	.Lfrom_usermode_no_gap_\@
cfa82a00533f70 Thomas Gleixner 2020-02-25  354  		.rept	6
cfa82a00533f70 Thomas Gleixner 2020-02-25  355  		pushq	5*8(%rsp)
cfa82a00533f70 Thomas Gleixner 2020-02-25  356  		.endr
cfa82a00533f70 Thomas Gleixner 2020-02-25  357  		UNWIND_HINT_IRET_REGS offset=8
cfa82a00533f70 Thomas Gleixner 2020-02-25  358  .Lfrom_usermode_no_gap_\@:
cfa82a00533f70 Thomas Gleixner 2020-02-25  359  	.endif
cfa82a00533f70 Thomas Gleixner 2020-02-25  360  
e2dcb5f1390715 Thomas Gleixner 2020-05-21  361  	idtentry_body \cfunc \has_error_code
cfa82a00533f70 Thomas Gleixner 2020-02-25  362  

:::::: The code at line 327 was first introduced by commit
:::::: cfa82a00533f7074011a3a49fbb6ed1b1f6fa010 x86/entry: Distangle idtentry

:::::: TO: Thomas Gleixner <tglx@linutronix.de>
:::::: CC: Thomas Gleixner <tglx@linutronix.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

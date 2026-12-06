Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=XCOuT4EqGlic2RZxkrKofpbpH3B7NQBRhaTBFJFIJWeqDx6v02RHTr5BzuHnYO6uQDW2
	 ww9icwdGsXzAXzZ/odIJkomX8312oP9fR1+Iy3HdvF9wytYvFWiZO8kG6KOznR0aKor0r
	 7L1fUbmi+VFPMWTHFb7XEMP8UOJAwjHPBqIxQp/WhcMtVo1apHZr10F6a3dzTFG6u7KBS
	 N8Kkj/kVk/eCFOS/TC0nzkCvo7f14YS5roqwMBpaZpITRyx5TXLyh5uO7kOpNxdkAz5z4
	 TjuPeVsdqQhdSot0VzsGn7LK9sqHaiBj1ST0oSXw4PEBgrOaIx7Nx9YLuxf/jC7xI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=29RDIW5mAdwrqFmzg3bhYR56HolCpvQAQTS7g9Q4SZ4=;
	b=D4x/t3mAQBZXwyXlLys69mARmraOhAHm8qPDUz2usuSHv/UDv97Kw9YCwpcDj7sp5A76
	 BIgXVuCOnbFg4DWog5A3ZD6U+24NTflgdhWVMMRXlKPuvQFTNPRP1xpzMK6K1rw+nojSy
	 v0vreaTbUqLtUdhYTVQPb4molQAbRM0I9pP25+fPy36DTyNoa0mXPMqlaY6c7xwJly3mD
	 dqFv29heo9lE1QknlgIcWiUXmn1RUc0iMe+buXF7Nvc272h04m491Rcd5pv6RPAGgzQFQ
	 eW5COuJtlb5wXR/H43jMqVKWbEOLz2DQpfDepBDto4g0qVMVOFQmuelPEgSFyWqu4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MpLgR9Uq;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F99606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MpLgR9Uq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=29RDIW5mAdwrqFmzg3bhYR56HolCpvQAQTS7g9Q4SZ4=;
  b=MpLgR9Uq+7eyhxLg6QvGIOCeaLCWNTeXoCPaWfkwS3sG9Agt/HbqgmeE
   Ul45XMxBtOUORt1xWGve1Pdpa64Ip9DLvDX2iuSTkQqnA/FlgSPQIT1tb
   8rNQBwGhyNc/U0nj+Mp/vXhV3TiWF1Vj2zTCOJAyke+1gAcsVwr4m6rmD
   hX/ft1p6bqwrqw1WKiOl6hqppaXQCHS/03Gcue1KoZo7eZOmqrggxKHQp
   ozZ4obmK1x9NuHTUQMtZUb8Xj86Uufx64bF9hD8lyPX2qKn3DsWC3hycs
   lFHOfPx9WKkLtFILb6d3cpyImxR5JMGYLldDSQ5nKMi7CudZCze7j12q8
   Q==;
X-CSE-ConnectionGUID: lj+OOMyfS+mowGp6s7A5VA==
X-CSE-MsgGUID: WKtZQ/kxSIiFMSY9F4H8Nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498752"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498752"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: kRhW3KvNRWCINIst+vzXaw==
X-CSE-MsgGUID: c4u0mqLSQc220ISyFg0zpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968463"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yQ-0FuP;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:11 +0100
From: kernel test robot <lkp@intel.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bpf-next:master 11/16] arch/x86/net/bpf_jit_comp.c:2574:37:
 sparse: sparse: cast truncates bits from constant value (7fff000000 becomes
 ff000000)
Message-ID: <20261205161741.vSKIH4CN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
head:   653033585181fecef93476a030e8b6a4abad65cc
commit: 2539ded0907602f86740328a0dc998a3ca681409 [11/16] bpf, x86: Keep the state of may_goto in %r11
config: x86_64-randconfig-2302-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205161741.vSKIH4CN-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205161741.vSKIH4CN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205161741.vSKIH4CN-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/x86/net/bpf_jit_comp.c:2574:37: sparse: sparse: cast truncates bits from constant value (7fff000000 becomes ff000000)
   arch/x86/net/bpf_jit_comp.c:4908:28: sparse: sparse: Initializer entry defined twice
   arch/x86/net/bpf_jit_comp.c:4908:28: sparse:   also defined here
   arch/x86/net/bpf_jit_comp.c:5054:20: sparse: sparse: Initializer entry defined twice
   arch/x86/net/bpf_jit_comp.c:5054:20: sparse:   also defined here
   arch/x86/net/bpf_jit_comp.c:5240:28: sparse: sparse: Initializer entry defined twice
   arch/x86/net/bpf_jit_comp.c:5240:28: sparse:   also defined here
   arch/x86/net/bpf_jit_comp.c:5253:34: sparse: sparse: Initializer entry defined twice
   arch/x86/net/bpf_jit_comp.c:5253:34: sparse:   also defined here
   arch/x86/net/bpf_jit_comp.c:5288:17: sparse: sparse: Initializer entry defined twice
   arch/x86/net/bpf_jit_comp.c:5288:17: sparse:   also defined here
   arch/x86/net/bpf_jit_comp.c:5295:32: sparse: sparse: Initializer entry defined twice
   arch/x86/net/bpf_jit_comp.c:5295:32: sparse:   also defined here

vim +2574 arch/x86/net/bpf_jit_comp.c

  2553	
  2554	/* BPF_MAY_GOTO_MOV(). @reg is dst_reg of @insn, with FP mapped to R9 on a private stack. */
  2555	static void emit_may_goto_mov(u8 **pprog, int op, const struct bpf_insn *insn, u32 reg)
  2556	{
  2557		int task_off = offsetof(struct task_struct, bpf_may_goto_state);
  2558		u8 *prog = *pprog;
  2559	
  2560		if (reg == BPF_REG_AX)
  2561			reg = X86_REG_R11;
  2562		if (op != BPF_MAY_GOTO_READ && op != BPF_MAY_GOTO_INIT) {
  2563			/* mov r10, gs:[current_task] */
  2564			if (IS_ENABLED(CONFIG_SMP))
  2565				EMIT1(0x65);
  2566			EMIT4_off32(0x4C, 0x8B, 0x14, 0x25, (u32)(unsigned long)&current_task);
  2567		}
  2568		switch (op) {
  2569		case BPF_MAY_GOTO_READ:
  2570			emit_mov_reg(&prog, true, reg, X86_REG_R11);
  2571			break;
  2572		case BPF_MAY_GOTO_INIT:
  2573			emit_mov_imm64(&prog, reg, BPF_MAY_GOTO_INIT_STATE >> 32,
> 2574				       (u32)BPF_MAY_GOTO_INIT_STATE);
  2575			break;
  2576		case BPF_MAY_GOTO_FILL:
  2577			emit_ldx(&prog, BPF_DW, reg, BPF_REG_AX, task_off);
  2578			break;
  2579		case BPF_MAY_GOTO_SPILL:
  2580		case BPF_MAY_GOTO_SPILL_CALL:
  2581			emit_stx(&prog, BPF_DW, BPF_REG_AX, reg, task_off);
  2582			break;
  2583		case BPF_MAY_GOTO_SAVE:
  2584			emit_ldx(&prog, BPF_DW, BPF_REG_AX, BPF_REG_AX, task_off);
  2585			emit_stx(&prog, BPF_DW, reg, BPF_REG_AX, insn->imm);
  2586			break;
  2587		case BPF_MAY_GOTO_RESTORE:
  2588			/* push qword ptr [reg + imm]; pop qword ptr [r10 + task_off] */
  2589			EMIT2(add_1mod(0x40, reg), 0xFF);
  2590			emit_insn_suffix(&prog, reg, BPF_REG_2 /* FF /6 is push */, insn->imm);
  2591			EMIT3_off32(0x41, 0x8F, 0x82, task_off);
  2592			break;
  2593		}
  2594		*pprog = prog;
  2595	}
  2596	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

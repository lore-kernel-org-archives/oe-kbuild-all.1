Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556602;
	b=K7CxvB6hARb2pwtVdCIjUWiK01G3WrLHwEy4HXJpXoYQffYxJ3YB3v1cKOkVhoyl1iNH
	 tfkZ49aY9XB4gFQjHMPANSr9qhpOSrgAdrtZEYvv+HgQIBO4i2XiMKYtlrJfRbhAP7nTL
	 z0QJvRyxmLntPfJD4/4NPi11O0CV/7rcsihxbeF/SDfey8X5zEPJi8R4GiWSK++mwHeaf
	 wWex/Nwb8W+PbrBcrLYFar76bLvnEjYv6SME6g8l/nbChbs0WU15NPL4Dp4L33EscTj2S
	 pRcPa46Go+VZe3/VeRQyom3w25QsUnZlA+6+T4FDAW2ljmNVplWr+1nZ13rgqC3xeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=d0AXnCDzspSPDPN3eFuYvsA55G0fzWzytbFW/7T78y8=;
	b=dqKaoL1E0OHVaBs/c1q4a1M5LTICSqPpJjY46UKiIXdu+i0JCqRL7JYJ/s8ehyCk/442
	 Xo23DgLdok0wyRUk6CgdLqpUCuIqUesAJnZp+kMNBPtHyxfH9gEQ+nfuJpz1/gWGH7uzf
	 nj4hnGapv+qoyPBF62XKMCnoBqTO2drBdsdSf2XVY33nJ/PkuzRwwMfqGF91p5YO+g5Yq
	 HoZ1olUe6In7LegtssNBraEOOSx7TfKBCMNKfYmEoZJq1jxPUUesl7DH6m7M503BtlTSC
	 sA7LgFVNwhpcGmP4d48yl3syIHZHRqt+j/oO7oyQcrZ93KnmvxDK5gBIkF5koBqjHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XrqL4h/e";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63134606A324
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63134606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrqL4h/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=d0AXnCDzspSPDPN3eFuYvsA55G0fzWzytbFW/7T78y8=;
  b=XrqL4h/exoABSDCBIEtVIY+LJknuGYqsT/KKkitWnhp8BGpH+o+WzeUZ
   yda1aLbzuOQg2Oq/xy6SbtM+uVIw2iAfRcD+6uevm4a6WciNidOrF1zKm
   hiNu7FN39dhZA0e1BfjyqB3rBkPbltNOaj9U+TeBz//64KDIZS8ucwtHc
   B3PpJz2u9jVvPS9srxQma92QAHJeQ3RF/89mIhNlvhvpZvlny5ctlOQry
   eb98xz3dDoC8MpNZscsgCAUs+bUfDgwQU6vAdMIPdHwqFwBnVQesO5cTq
   jV0MGRxtOKlpK7S7t01OGC1wQ+NUnyd68fx19EXxzk2TdQtnhj1XjiRVc
   A==;
X-CSE-ConnectionGUID: TAClazPrRXuQbw9oE9DQfQ==
X-CSE-MsgGUID: BX/QqVNIQ6WZZP9SlziwXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455586"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455586"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: czcrslq5R1qqNYgVj8hzRQ==
X-CSE-MsgGUID: +SazrmkLTpSqJqQyTEwXgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693632"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yN-04lR;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:13 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 85/91]
 arch/hexagon/net/bpf_jit_comp_test.c:155:33: sparse: sparse: cast truncates
 bits from constant value (fedcba988765abcd becomes 8765abcd)
Message-ID: <20261205165602.7Ca78n4V-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   759b718a4cefd3c5659c620e673e1b19ebff9b12
commit: 60b0becdbffa96ad45225234aa8fe6cf2d7cde5c [85/91] hexagon/bpf: Support kfunc calls, private stacks and struct_ops
config: hexagon-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205165602.7Ca78n4V-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205165602.7Ca78n4V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205165602.7Ca78n4V-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/hexagon/net/bpf_jit_comp.c: note: in included file:
>> arch/hexagon/net/bpf_jit_comp_test.c:155:33: sparse: sparse: cast truncates bits from constant value (fedcba988765abcd becomes 8765abcd)
>> arch/hexagon/net/bpf_jit_comp_test.c:169:49: sparse: sparse: cast truncates bits from constant value (fedcba988765abcd becomes abcd)
   arch/hexagon/net/bpf_jit_comp_test.c:171:49: sparse: sparse: cast truncates bits from constant value (fedcba988765abcd becomes 8765abcd)
>> arch/hexagon/net/bpf_jit_comp_test.c:185:17: sparse: sparse: cast truncates bits from constant value (123456789abcdef0 becomes 9abcdef0)
>> arch/hexagon/net/bpf_jit_comp_test.c:256:17: sparse: sparse: cast truncates bits from constant value (123400000007 becomes 7)
>> arch/hexagon/net/bpf_jit_comp_test.c:277:33: sparse: sparse: cast truncates bits from constant value (12340000002a becomes 2a)

vim +155 arch/hexagon/net/bpf_jit_comp_test.c

   143	
   144	static void hex_jit_test_unaligned(struct kunit *test)
   145	{
   146		const u64 value = 0xfedcba988765abcdULL;
   147		u8 *data = kunit_kzalloc(test, 32, GFP_KERNEL);
   148		const u8 sizes[] = { BPF_H, BPF_W, BPF_DW };
   149		int i, off;
   150	
   151		KUNIT_ASSERT_NOT_NULL(test, data);
   152		for (i = 0; i < ARRAY_SIZE(sizes); i++) {
   153			for (off = -7; off <= 7; off++) {
   154				struct bpf_insn insns[] = {
 > 155					BPF_LD_IMM64(BPF_REG_2, value),
   156					BPF_STX_MEM(sizes[i], BPF_REG_1, BPF_REG_2, off),
   157					BPF_LDX_MEM(sizes[i], BPF_REG_0, BPF_REG_1, off),
   158					BPF_EXIT_INSN(),
   159				};
   160				struct bpf_prog *p = hex_jit_test_prog(test, insns, ARRAY_SIZE(insns));
   161				u64 (*fn)(const void *ctx, const struct bpf_insn *insn);
   162				u64 expected = value;
   163	
   164				KUNIT_ASSERT_NOT_NULL(test, p);
   165				KUNIT_ASSERT_PTR_EQ(test, bpf_int_jit_compile(NULL, p), p);
   166				KUNIT_ASSERT_TRUE(test, p->jited);
   167				fn = (void *)p->bpf_func;
   168				if (sizes[i] == BPF_H)
 > 169					expected = (u16)value;
   170				else if (sizes[i] == BPF_W)
   171					expected = (u32)value;
   172				KUNIT_EXPECT_EQ(test, fn(data + 8, NULL), expected);
   173			}
   174		}
   175	}
   176	
   177	static void hex_jit_test_vfree(void *data)
   178	{
   179		vfree(data);
   180	}
   181	
   182	static void hex_jit_test_probe(struct kunit *test)
   183	{
   184		struct bpf_insn insns[] = {
 > 185			BPF_LD_IMM64(BPF_REG_0, 0x123456789abcdef0ULL),
   186			BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_1, 0),
   187			BPF_EXIT_INSN(),
   188		};
   189		struct bpf_prog *p;
   190		u64 (*fn)(const void *ctx, const struct bpf_insn *insn);
   191		u8 *area = vmalloc(PAGE_SIZE);
   192		u64 ret;
   193	
   194		KUNIT_ASSERT_NOT_NULL(test, area);
   195		KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, hex_jit_test_vfree, area), 0);
   196		/* The next page is vmalloc's unmapped guard page. */
   197		area[PAGE_SIZE - 1] = 0xff;
   198		insns[2].code = BPF_LDX | BPF_PROBE_MEM | BPF_DW;
   199		p = hex_jit_test_prog(test, insns, ARRAY_SIZE(insns));
   200		KUNIT_ASSERT_NOT_NULL(test, p);
   201		p->aux->num_exentries = 1;
   202		KUNIT_ASSERT_PTR_EQ(test, bpf_int_jit_compile(NULL, p), p);
   203		KUNIT_ASSERT_TRUE(test, p->jited);
   204		bpf_prog_kallsyms_add(p);
   205		fn = (void *)p->bpf_func;
   206		ret = fn(area + PAGE_SIZE - 1, NULL);
   207		bpf_prog_kallsyms_del(p);
   208		KUNIT_EXPECT_EQ(test, ret, 0ULL);
   209	}
   210	
   211	static void hex_jit_test_subprog_arg(struct kunit *test)
   212	{
   213		struct hex_jit_test_image *im = hex_jit_test_image(test);
   214		struct bpf_prog *p = hex_jit_test_prog(test, NULL, 0);
   215		struct hexagon_jit_context ctx = { .prog = p };
   216		u64 (*fn)(u64 arg);
   217	
   218		KUNIT_ASSERT_NOT_NULL(test, p);
   219		KUNIT_ASSERT_NOT_NULL(test, im);
   220		ctx.insns = (u32 *)im->image;
   221		bpf_jit_build_prologue(&ctx, true);
   222		emit(hex_a2_tfr(HEX_REG_R16, HEX_REG_R0), &ctx);
   223		emit(hex_a2_tfr(HEX_REG_R17, HEX_REG_R1), &ctx);
   224		bpf_jit_build_epilogue(&ctx);
   225		hex_jit_test_lock_image(test, im);
   226		fn = (void *)im->image;
   227		KUNIT_EXPECT_EQ(test, fn(0x123456789abcdef0ULL), 0x123456789abcdef0ULL);
   228	}
   229	
   230	static void hex_jit_test_backwards_branch(struct kunit *test)
   231	{
   232		struct bpf_insn insns[] = {
   233			BPF_JMP_A(2),
   234			BPF_MOV64_IMM(BPF_REG_0, 1),
   235			BPF_EXIT_INSN(),
   236			BPF_MOV64_IMM(BPF_REG_0, 0),
   237			BPF_MOV64_IMM(BPF_REG_1, 3),
   238			BPF_JMP_IMM(BPF_JGT, BPF_REG_1, 2, -5),
   239			BPF_EXIT_INSN(),
   240		};
   241		struct bpf_prog *p = hex_jit_test_prog(test, insns, ARRAY_SIZE(insns));
   242		u64 (*fn)(const void *ctx, const struct bpf_insn *insn);
   243	
   244		KUNIT_ASSERT_NOT_NULL(test, p);
   245		KUNIT_ASSERT_PTR_EQ(test, bpf_int_jit_compile(NULL, p), p);
   246		KUNIT_ASSERT_TRUE(test, p->jited);
   247		fn = (void *)p->bpf_func;
   248		KUNIT_EXPECT_EQ(test, fn(NULL, NULL), 1ULL);
   249	}
   250	
   251	static void hex_jit_test_atomic(struct kunit *test)
   252	{
   253		struct bpf_insn insns[] = {
   254			BPF_ST_MEM(BPF_W, BPF_REG_FP, -8, 7),
   255			BPF_MOV64_IMM(BPF_REG_1, 42),
 > 256			BPF_LD_IMM64(BPF_REG_0, 0x123400000007ULL),
   257			BPF_ATOMIC_OP(BPF_W, BPF_CMPXCHG, BPF_REG_FP, BPF_REG_1, -8),
   258			BPF_EXIT_INSN(),
   259		};
   260		struct bpf_prog *p = hex_jit_test_prog(test, insns, ARRAY_SIZE(insns));
   261		u64 (*fn)(const void *ctx, const struct bpf_insn *insn);
   262	
   263		KUNIT_ASSERT_NOT_NULL(test, p);
   264		p->aux->stack_depth = 16;
   265		KUNIT_ASSERT_PTR_EQ(test, bpf_int_jit_compile(NULL, p), p);
   266		KUNIT_ASSERT_TRUE(test, p->jited);
   267		fn = (void *)p->bpf_func;
   268		KUNIT_EXPECT_EQ(test, fn(NULL, NULL), 7ULL);
   269		{
   270			const int ops[] = { BPF_XCHG, BPF_ADD | BPF_FETCH,
   271				BPF_AND | BPF_FETCH, BPF_OR | BPF_FETCH, BPF_XOR | BPF_FETCH };
   272			int i;
   273	
   274			for (i = 0; i < ARRAY_SIZE(ops); i++) {
   275				struct bpf_insn fetch[] = {
   276					BPF_ST_MEM(BPF_W, BPF_REG_FP, -8, 7),
 > 277					BPF_LD_IMM64(BPF_REG_1, 0x12340000002aULL),
   278					BPF_ATOMIC_OP(BPF_W, ops[i], BPF_REG_FP, BPF_REG_1, -8),
   279					BPF_MOV64_REG(BPF_REG_0, BPF_REG_1),
   280					BPF_EXIT_INSN(),
   281				};
   282	
   283				p = hex_jit_test_prog(test, fetch, ARRAY_SIZE(fetch));
   284				KUNIT_ASSERT_NOT_NULL(test, p);
   285				p->aux->stack_depth = 16;
   286				KUNIT_ASSERT_PTR_EQ(test, bpf_int_jit_compile(NULL, p), p);
   287				KUNIT_ASSERT_TRUE(test, p->jited);
   288				fn = (void *)p->bpf_func;
   289				KUNIT_EXPECT_EQ(test, fn(NULL, NULL), 7ULL);
   290			}
   291		}
   292	}
   293	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

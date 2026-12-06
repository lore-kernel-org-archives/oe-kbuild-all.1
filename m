Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585709;
	b=lVxHemkn6y/Rtxj7YIsVR/FlpcchtPaYQlNa/O6NYgtR8T2rRhH/+GJYXlzuehKNRBXg
	 1x8lAO6WCkanGMgpzisnScMq6D5updEMXRtBbC+nSRSHQH3HLG8Ykec3polq8eV6hm6gQ
	 7RPdnO4iYHF5ay4uQNyoULzm0BSsNbdCZpy6X1T0nkDuyILWS1t4LJ9LcqrWO1og7VmRr
	 Z+egG+ceEX17IRzKlCxZLeDE9u3CqmAdOuumM9aeDwfPvC1TDgLSy2n6En3QSul4ep5sg
	 OA4ahfLqI7+UFvsc8l9C+2j8Ea4U6zTryL+bkzv4OmTLmMPQFqHO/w6EbWCjymbol5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585709;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jKdwaINnrTNaSFVb43Dci1c2JklXJ643n0/N8rQE8sk=;
	b=mqYH24N0I9zOi92GDzGFtlhifGsaN2mxGXkb72vi7v+2XHpsPBrBKE4aZFYTFjccuQEr
	 s/1v5+IS7rGdBJL6KVcVZmakJavf9OyOIQZkxGT3rPCNQ6VX8XMAbbtWbyC6KBLkLswZq
	 2EdOUZYoqB0dtKmukGTES6AZvQge+P29NULnYQGMDNzbfsIYGl+Bx/R5NWPKOgNcVwijX
	 mUcVAjflQMkmzevMYJU1qGPqJeO2OAA2JFhi5BHeOcJQm2OjLSSG/HApa+2l2GmeLCJGw
	 h7JfxvZRTJfgm9JFsPMtdkq+KJDgIDGdrkKtUCixKIsKylHs+cK9369wODdJD4XOmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XfpRpoJm;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809E8606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 19:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XfpRpoJm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796585709; x=1828121709;
  h=date:from:to:cc:subject:message-id;
  bh=jKdwaINnrTNaSFVb43Dci1c2JklXJ643n0/N8rQE8sk=;
  b=XfpRpoJml5S+U1RCZRIXgkFOSRlIBqLHdqgYxHfTeDy+WGeuyYwDXxBI
   fPR1knRpxiqgP768NDw7CDizUEB5QTmCoN4QpiCeCIQAXP1iBMWWXGzMI
   NoMWlrTYuHbRFYJ5VN7GahHamFBYGifz9wn5HISlN0ZbtMkXerfGkT+y8
   3mhxxLWER/ABvO0KU1QI0e/izpK4fMxZDqlnIY1SfiP7hXsoA69I1gBsq
   3xAo+Lp2sT2JUZFFF8mETcF/XX2XT5EQdXCHmSamGbcBHwa8DE06HtKkp
   /8JSRHHYazpJxiix+ipbvdUht5EdscyvXciNd5xLJn0z8R9qeNAowurgB
   A==;
X-CSE-ConnectionGUID: rP049phSTWWI6pywm5z4WA==
X-CSE-MsgGUID: iucMQBKyT4GLda8Fenx1XQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503449"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503449"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 11:35:08 -0800
X-CSE-ConnectionGUID: Va/JB71BT2edzbli0zK1cA==
X-CSE-MsgGUID: L49iSLdSQHG/S0BA/dbjGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16302038"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 06 Dec 2026 11:35:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaI0m-00000000566-26Oj;
	Sun, 06 Dec 2026 19:35:04 +0000
Date: Sun, 06 Dec 2026 20:34:30 +0100
From: kernel test robot <lkp@intel.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bpf-next:master 12/17]
 arch/arm64/net/bpf_jit_comp.c:207:52: sparse: sparse: cast truncates bits
 from constant value (7fff000000 becomes ff000000)
Message-ID: <20261206202510.OFTOpB9R-lkp@intel.com>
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
head:   f7b94a6f83119a5f09b236234fc5be1ac9a63255
commit: b42a10318cd06d94f311f97d38f955dd41f73ecf [12/17] bpf, arm64: Keep the state of may_goto in x24
config: arm64-randconfig-r2300-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206202510.OFTOpB9R-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206202510.OFTOpB9R-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206202510.OFTOpB9R-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/arm64/net/bpf_jit_comp.c:207:52: sparse: sparse: cast truncates bits from constant value (7fff000000 becomes ff000000)
>> arch/arm64/net/bpf_jit_comp.c:160:22: sparse: sparse: cast truncates bits from constant value (ffff00ff becomes ff)
   arch/arm64/net/bpf_jit_comp.c:171:22: sparse: sparse: cast truncates bits from constant value (ffff00ff becomes ff)
   arch/arm64/net/bpf_jit_comp.c:208:23: sparse: sparse: cast truncates bits from constant value (7fff000000 becomes ff000000)
   arch/arm64/net/bpf_jit_comp.c:209:52: sparse: sparse: cast truncates bits from constant value (7fff000000 becomes ff000000)
>> arch/arm64/net/bpf_jit_comp.c:160:22: sparse: sparse: cast truncates bits from constant value (ffff00ff becomes ff)
   arch/arm64/net/bpf_jit_comp.c:171:22: sparse: sparse: cast truncates bits from constant value (ffff00ff becomes ff)
   arch/arm64/net/bpf_jit_comp.c:3012:28: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3012:28: sparse:   also defined here
   arch/arm64/net/bpf_jit_comp.c:3025:34: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3025:34: sparse:   also defined here
   arch/arm64/net/bpf_jit_comp.c:3046:22: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3046:22: sparse:   also defined here
   arch/arm64/net/bpf_jit_comp.c:3049:18: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3049:18: sparse:   also defined here
   arch/arm64/net/bpf_jit_comp.c:3058:34: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3058:34: sparse:   also defined here
   arch/arm64/net/bpf_jit_comp.c:3831:28: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3831:28: sparse:   also defined here
   arch/arm64/net/bpf_jit_comp.c:3976:17: sparse: sparse: Initializer entry defined twice
   arch/arm64/net/bpf_jit_comp.c:3976:17: sparse:   also defined here

vim +207 arch/arm64/net/bpf_jit_comp.c

710618c760c0a3 Puranjay Mohan  2025-08-01  134  
e79c67bce1a20d Daniel Borkmann 2026-11-08  135  /*
e79c67bce1a20d Daniel Borkmann 2026-11-08  136   * A 32-bit immediate, sign extended for the 64-bit variant: one movz, movn or
e79c67bce1a20d Daniel Borkmann 2026-11-08  137   * orr where one encodes it, else a movz or movn and a movk.
e79c67bce1a20d Daniel Borkmann 2026-11-08  138   */
e54bcde3d69d40 Zi Shen Lim     2014-08-26  139  static inline void emit_a64_mov_i(const int is64, const int reg,
e54bcde3d69d40 Zi Shen Lim     2014-08-26  140  				  const s32 val, struct jit_ctx *ctx)
e54bcde3d69d40 Zi Shen Lim     2014-08-26  141  {
e54bcde3d69d40 Zi Shen Lim     2014-08-26  142  	u16 hi = val >> 16;
e54bcde3d69d40 Zi Shen Lim     2014-08-26  143  	u16 lo = val & 0xffff;
e79c67bce1a20d Daniel Borkmann 2026-11-08  144  	u32 insn;
e54bcde3d69d40 Zi Shen Lim     2014-08-26  145  
e54bcde3d69d40 Zi Shen Lim     2014-08-26  146  	if (hi == 0xffff) {
e54bcde3d69d40 Zi Shen Lim     2014-08-26  147  		emit(A64_MOVN(is64, reg, (u16)~lo, 0), ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  148  		return;
e79c67bce1a20d Daniel Borkmann 2026-11-08  149  	}
e79c67bce1a20d Daniel Borkmann 2026-11-08  150  	if (!hi) {
e79c67bce1a20d Daniel Borkmann 2026-11-08  151  		emit(A64_MOVZ(is64, reg, lo, 0), ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  152  		return;
e79c67bce1a20d Daniel Borkmann 2026-11-08  153  	}
e79c67bce1a20d Daniel Borkmann 2026-11-08  154  	/* The 64-bit variant has the upper half set or clear with the sign */
e79c67bce1a20d Daniel Borkmann 2026-11-08  155  	if (!lo && (!is64 || !(hi & 0x8000))) {
e79c67bce1a20d Daniel Borkmann 2026-11-08  156  		emit(A64_MOVZ(is64, reg, hi, 16), ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  157  		return;
e79c67bce1a20d Daniel Borkmann 2026-11-08  158  	}
e79c67bce1a20d Daniel Borkmann 2026-11-08  159  	if (lo == 0xffff && (!is64 || (hi & 0x8000))) {
e54bcde3d69d40 Zi Shen Lim     2014-08-26 @160  		emit(A64_MOVN(is64, reg, (u16)~hi, 16), ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  161  		return;
e79c67bce1a20d Daniel Borkmann 2026-11-08  162  	}
e79c67bce1a20d Daniel Borkmann 2026-11-08  163  
e79c67bce1a20d Daniel Borkmann 2026-11-08  164  	insn = A64_ORR_I(is64, reg, A64_ZR, val);
e79c67bce1a20d Daniel Borkmann 2026-11-08  165  	if (insn != AARCH64_BREAK_FAULT) {
e79c67bce1a20d Daniel Borkmann 2026-11-08  166  		emit(insn, ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  167  		return;
e54bcde3d69d40 Zi Shen Lim     2014-08-26  168  	}
e79c67bce1a20d Daniel Borkmann 2026-11-08  169  
e79c67bce1a20d Daniel Borkmann 2026-11-08  170  	if (hi & 0x8000) {
e79c67bce1a20d Daniel Borkmann 2026-11-08  171  		emit(A64_MOVN(is64, reg, (u16)~hi, 16), ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  172  		emit(A64_MOVK(is64, reg, lo, 0), ctx);
e54bcde3d69d40 Zi Shen Lim     2014-08-26  173  	} else {
e54bcde3d69d40 Zi Shen Lim     2014-08-26  174  		emit(A64_MOVZ(is64, reg, lo, 0), ctx);
e54bcde3d69d40 Zi Shen Lim     2014-08-26  175  		emit(A64_MOVK(is64, reg, hi, 16), ctx);
e54bcde3d69d40 Zi Shen Lim     2014-08-26  176  	}
e54bcde3d69d40 Zi Shen Lim     2014-08-26  177  }
e54bcde3d69d40 Zi Shen Lim     2014-08-26  178  
a07460d1665c73 Yazhou Tang     2026-10-23  179  static inline void emit_a64_mul(const bool is64, const u8 dst, const u8 src,
a07460d1665c73 Yazhou Tang     2026-10-23  180  				const s16 off, struct jit_ctx *ctx)
a07460d1665c73 Yazhou Tang     2026-10-23  181  {
a07460d1665c73 Yazhou Tang     2026-10-23  182  	if (is64 && off == BPF_UHMUL)
a07460d1665c73 Yazhou Tang     2026-10-23  183  		emit(A64_UMULH(dst, dst, src), ctx);
a07460d1665c73 Yazhou Tang     2026-10-23  184  	else if (is64 && off == BPF_SHMUL)
a07460d1665c73 Yazhou Tang     2026-10-23  185  		emit(A64_SMULH(dst, dst, src), ctx);
a07460d1665c73 Yazhou Tang     2026-10-23  186  	else
a07460d1665c73 Yazhou Tang     2026-10-23  187  		emit(A64_MUL(is64, dst, dst, src), ctx);
a07460d1665c73 Yazhou Tang     2026-10-23  188  }
a07460d1665c73 Yazhou Tang     2026-10-23  189  
6d2eea6fb0791b Daniel Borkmann 2018-05-14  190  static int i64_i16_blocks(const u64 val, bool inverse)
6d2eea6fb0791b Daniel Borkmann 2018-05-14  191  {
6d2eea6fb0791b Daniel Borkmann 2018-05-14  192  	return (((val >>  0) & 0xffff) != (inverse ? 0xffff : 0x0000)) +
6d2eea6fb0791b Daniel Borkmann 2018-05-14  193  	       (((val >> 16) & 0xffff) != (inverse ? 0xffff : 0x0000)) +
6d2eea6fb0791b Daniel Borkmann 2018-05-14  194  	       (((val >> 32) & 0xffff) != (inverse ? 0xffff : 0x0000)) +
6d2eea6fb0791b Daniel Borkmann 2018-05-14  195  	       (((val >> 48) & 0xffff) != (inverse ? 0xffff : 0x0000));
6d2eea6fb0791b Daniel Borkmann 2018-05-14  196  }
6d2eea6fb0791b Daniel Borkmann 2018-05-14  197  
6d2eea6fb0791b Daniel Borkmann 2018-05-14  198  static inline void emit_a64_mov_i64(const int reg, const u64 val,
6d2eea6fb0791b Daniel Borkmann 2018-05-14  199  				    struct jit_ctx *ctx)
6d2eea6fb0791b Daniel Borkmann 2018-05-14  200  {
6d2eea6fb0791b Daniel Borkmann 2018-05-14  201  	u64 nrm_tmp = val, rev_tmp = ~val;
6d2eea6fb0791b Daniel Borkmann 2018-05-14  202  	bool inverse;
e79c67bce1a20d Daniel Borkmann 2026-11-08  203  	u32 insn;
e79c67bce1a20d Daniel Borkmann 2026-11-08  204  	int shift, blocks;
6d2eea6fb0791b Daniel Borkmann 2018-05-14  205  
6d2eea6fb0791b Daniel Borkmann 2018-05-14  206  	if (!(nrm_tmp >> 32))
6d2eea6fb0791b Daniel Borkmann 2018-05-14 @207  		return emit_a64_mov_i(0, reg, (u32)val, ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  208  	if ((s64)(s32)val == (s64)val)
e79c67bce1a20d Daniel Borkmann 2026-11-08  209  		return emit_a64_mov_i(1, reg, (s32)val, ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  210  
e79c67bce1a20d Daniel Borkmann 2026-11-08  211  	/* A bitmask immediate in a single orr */
e79c67bce1a20d Daniel Borkmann 2026-11-08  212  	insn = A64_ORR_I(1, reg, A64_ZR, val);
e79c67bce1a20d Daniel Borkmann 2026-11-08  213  	if (insn != AARCH64_BREAK_FAULT)
e79c67bce1a20d Daniel Borkmann 2026-11-08  214  		return emit(insn, ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  215  
e79c67bce1a20d Daniel Borkmann 2026-11-08  216  	/*
e79c67bce1a20d Daniel Borkmann 2026-11-08  217  	 * A 16-bit chunk occurring more than once whose replication is a
e79c67bce1a20d Daniel Borkmann 2026-11-08  218  	 * bitmask immediate comes from one orr, with a movk for each of
e79c67bce1a20d Daniel Borkmann 2026-11-08  219  	 * the other chunks, when that beats the moves of the chunks.
e79c67bce1a20d Daniel Borkmann 2026-11-08  220  	 */
e79c67bce1a20d Daniel Borkmann 2026-11-08  221  	blocks = min(i64_i16_blocks(nrm_tmp, true), i64_i16_blocks(nrm_tmp, false));
e79c67bce1a20d Daniel Borkmann 2026-11-08  222  	for (shift = 0; shift < 64; shift += 16) {
e79c67bce1a20d Daniel Borkmann 2026-11-08  223  		u16 chunk = val >> shift;
e79c67bce1a20d Daniel Borkmann 2026-11-08  224  		int i, n = 0;
e79c67bce1a20d Daniel Borkmann 2026-11-08  225  
e79c67bce1a20d Daniel Borkmann 2026-11-08  226  		for (i = 0; i < 64; i += 16)
e79c67bce1a20d Daniel Borkmann 2026-11-08  227  			n += (u16)(val >> i) == chunk;
e79c67bce1a20d Daniel Borkmann 2026-11-08  228  		if (n < 2 || 1 + 4 - n >= blocks)
e79c67bce1a20d Daniel Borkmann 2026-11-08  229  			continue;
e79c67bce1a20d Daniel Borkmann 2026-11-08  230  		insn = A64_ORR_I(1, reg, A64_ZR, chunk * 0x0001000100010001ULL);
e79c67bce1a20d Daniel Borkmann 2026-11-08  231  		if (insn == AARCH64_BREAK_FAULT)
e79c67bce1a20d Daniel Borkmann 2026-11-08  232  			continue;
e79c67bce1a20d Daniel Borkmann 2026-11-08  233  		emit(insn, ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  234  		for (i = 0; i < 64; i += 16)
e79c67bce1a20d Daniel Borkmann 2026-11-08  235  			if ((u16)(val >> i) != chunk)
e79c67bce1a20d Daniel Borkmann 2026-11-08  236  				emit(A64_MOVK(1, reg, (u16)(val >> i), i), ctx);
e79c67bce1a20d Daniel Borkmann 2026-11-08  237  		return;
e79c67bce1a20d Daniel Borkmann 2026-11-08  238  	}
6d2eea6fb0791b Daniel Borkmann 2018-05-14  239  
6d2eea6fb0791b Daniel Borkmann 2018-05-14  240  	inverse = i64_i16_blocks(nrm_tmp, true) < i64_i16_blocks(nrm_tmp, false);
6d2eea6fb0791b Daniel Borkmann 2018-05-14  241  	shift = max(round_down((inverse ? (fls64(rev_tmp) - 1) :
6d2eea6fb0791b Daniel Borkmann 2018-05-14  242  					  (fls64(nrm_tmp) - 1)), 16), 0);
6d2eea6fb0791b Daniel Borkmann 2018-05-14  243  	if (inverse)
6d2eea6fb0791b Daniel Borkmann 2018-05-14  244  		emit(A64_MOVN(1, reg, (rev_tmp >> shift) & 0xffff, shift), ctx);
6d2eea6fb0791b Daniel Borkmann 2018-05-14  245  	else
6d2eea6fb0791b Daniel Borkmann 2018-05-14  246  		emit(A64_MOVZ(1, reg, (nrm_tmp >> shift) & 0xffff, shift), ctx);
6d2eea6fb0791b Daniel Borkmann 2018-05-14  247  	shift -= 16;
6d2eea6fb0791b Daniel Borkmann 2018-05-14  248  	while (shift >= 0) {
6d2eea6fb0791b Daniel Borkmann 2018-05-14  249  		if (((nrm_tmp >> shift) & 0xffff) != (inverse ? 0xffff : 0x0000))
6d2eea6fb0791b Daniel Borkmann 2018-05-14  250  			emit(A64_MOVK(1, reg, (nrm_tmp >> shift) & 0xffff, shift), ctx);
6d2eea6fb0791b Daniel Borkmann 2018-05-14  251  		shift -= 16;
6d2eea6fb0791b Daniel Borkmann 2018-05-14  252  	}
6d2eea6fb0791b Daniel Borkmann 2018-05-14  253  }
6d2eea6fb0791b Daniel Borkmann 2018-05-14  254  

:::::: The code at line 207 was first introduced by commit
:::::: 6d2eea6fb0791bf191043a68937c9aa59c5ea678 bpf, arm64: optimize 32/64 immediate emission

:::::: TO: Daniel Borkmann <daniel@iogearbox.net>
:::::: CC: Alexei Starovoitov <ast@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

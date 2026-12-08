Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747490;
	b=X7CHt9RQT6o6in+AhW8HYv8KZ6RxDq/4AbmWHJ1iYs6h1JGkHncWmyji5UjJGdZh3u3J
	 Pm/Tyj8TeliaqzCHyBOO7N9UrSPneiMxaluD4Btb/It+WaYD8H/aLRWKJ8/l0nhg41vuw
	 O3SjxSdp3lsMIIDsnVStN/Xs5vqm3z9HMkz0W0iZwB9TvJQ4IEy+dN1CMOD3GS58zWwVp
	 D2YHhkyE9rR4k89CL9WP3VpcaKhip/6M4AK/X1gTTui07LvkLdFUXnsslnoCXZDEFpQEs
	 +9uPgeGipVH9rzhEeXLVQug70m4VvvWV/3yfX+6wiQvZOtOZehioYF0nnp9BYbMgkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=M4BUz/Qrt/tgq1y2qGxTZbqwYxJqbbxZwpuX2b/nDMI=;
	b=hH7S1quIKbw9zPl+zmTck9WHMZRWYgTITmjnMKl6v506q/vTN7vd7lG/mNhpWS5km6cr
	 ADuMvGMIyi8+LR8F84yWDGPzrNzNhAtkGL0+/tbpOkUpxcAAvfBisSIjIJqalwLk4w4o3
	 p8V5KOwMzB8shxrVc2nZczTCUUflRXy3QacpyC/5Q96bFh3avjd7R/UZQ5KS7FNsMJiSb
	 NVoRdYnpyfhn7pyFMvMhHBIkolLRGpQfSSgUXoLO1qVx1UQxwiNlctpVQxqlU5rZZ6Ofl
	 B9BLnVzN76C8CfsC75jKb13Bs2tpzLzj1JXkP9s3yRTReZqkDSg6nNaOwfjC6+sC3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="m/qUz3pg";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF71606A6AC
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 16:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF71606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m/qUz3pg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796747487; x=1828283487;
  h=date:from:to:cc:subject:message-id;
  bh=NqdpgYW+qMxf4/HAacc6ip9fwPBR2wssmF02qNUurqU=;
  b=m/qUz3pgq44LdCJktyCoOeTPC25qPu6/3j9b/wy1ENDXKzInTNcSsyOa
   0VRC5tfmokQRpHGDYbNDosRbZNsx7F8DIM2JDCUHM44biTg/5cuC5PBve
   hlUv/A4qWvO0ya2Gk25kmUugTLBYR26/mizau5eVk8utGNsgy6+YnhsNu
   UdajzXWf8kO8Z5k2SubNgRbHFmNGO+CpQMrBsqVDUcrEYX5Kc7FqWxRnC
   Ej7UxjVDSozOXLsZvYDJpteCPh9hvX+gfCByLcPFLhrDEZpDMoudIXQNR
   1tAeESpiyaZRra6HA7EFcEVqF8/3JDaaHUZrUDNke+ziRMbxO4d6eKqWZ
   A==;
X-CSE-ConnectionGUID: rfXF4bSlTluFKRWTgteXWg==
X-CSE-MsgGUID: Fk1Rs0lbQHm7OFjzK4zl5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="450604"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="450604"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:31:27 -0800
X-CSE-ConnectionGUID: wbimSZcqQG6GCJfX63iW7g==
X-CSE-MsgGUID: EtbgjWzDQZKs+XWj4NBAKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15028797"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 08:31:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xay67-0000000009v-0sme;
	Tue, 08 Dec 2026 16:31:23 +0000
Date: Tue, 08 Dec 2026 17:30:38 +0100
From: kernel test robot <lkp@intel.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Daniel Borkmann <daniel@iogearbox.net>
Subject: [cilium:pr/multi-user-xdp-v2 7/15] kernel/bpf/mprog.c:528:2:
 error: call to undeclared function 'bpf_image_ksym_init'; ISO C99 and later
 do not support implicit function declarations
Message-ID: <20261208172127.QVrEkhb1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/cilium/linux.git pr/multi-user-xdp-v2
head:   c6f354067f46f10bd63021450c3ddbea267fbaed
commit: 6abea6e91562b11724cdb071d60e454f04233a48 [7/15] bpf: generate direct-call images for mprog chains
config: hexagon-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208172127.QVrEkhb1-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project b9b8ea93d1f01285c8f56e5ea0f8cf9fe60df900)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208172127.QVrEkhb1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208172127.QVrEkhb1-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/bpf/mprog.c:528:2: error: call to undeclared function 'bpf_image_ksym_init'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     528 |         bpf_image_ksym_init(image->bpf_func, image->jited_len,
         |         ^
>> kernel/bpf/mprog.c:530:2: error: call to undeclared function 'bpf_image_ksym_add'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     530 |         bpf_image_ksym_add(&image->aux->ksym);
         |         ^
>> kernel/bpf/mprog.c:544:3: error: call to undeclared function 'bpf_image_ksym_del'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     544 |                 bpf_image_ksym_del(&image->aux->ksym);
         |                 ^
   3 errors generated.


vim +/bpf_image_ksym_init +528 kernel/bpf/mprog.c

   478	
   479	struct bpf_prog *bpf_mprog_compile(struct bpf_prog *const *progs, u32 count,
   480					   const struct bpf_mprog_jit_opts *opts)
   481	{
   482		u32 i, len, per_prog = opts->on_next ? 4 : 3;
   483		struct bpf_prog *image;
   484		struct bpf_insn *insn;
   485		int err;
   486	
   487		if (!IS_ENABLED(CONFIG_BPF_JIT) || !bpf_jit_supports_prog_calls() ||
   488		    !ebpf_jit_enabled() || !count || count > BPF_MPROG_MAX)
   489			return NULL;
   490		if (opts->on_next && !bpf_mprog_resolved_call(opts->on_next))
   491			return NULL;
   492		for (i = 0; i < count; i++) {
   493			if (!progs[i]->jited ||
   494			    !bpf_mprog_resolved_call(progs[i]->bpf_func))
   495				return NULL;
   496		}
   497	
   498		len = count * per_prog + 3;
   499		image = bpf_prog_alloc_no_stats(bpf_prog_size(len), 0);
   500		if (!image)
   501			return NULL;
   502	
   503		atomic64_set(&image->aux->refcnt, 1);
   504		image->type = progs[0]->type;
   505		image->jit_required = true;
   506		insn = image->insnsi;
   507		*insn++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
   508		for (i = 0; i < count; i++) {
   509			*insn++ = BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
   510			*insn++ = BPF_EMIT_CALL(progs[i]->bpf_func);
   511			*insn = BPF_JMP32_IMM(BPF_JNE, BPF_REG_0, opts->next,
   512					      len - 2 - (insn - image->insnsi));
   513			insn++;
   514			if (opts->on_next)
   515				*insn++ = BPF_EMIT_CALL(opts->on_next);
   516		}
   517		*insn++ = BPF_MOV32_IMM(BPF_REG_0, opts->end);
   518		*insn++ = BPF_EXIT_INSN();
   519		image->len = len;
   520	
   521		image = bpf_prog_select_runtime(image, &err);
   522		if (err) {
   523			bpf_prog_free(image);
   524			return NULL;
   525		}
   526	
   527		strscpy(image->aux->ksym.name, "bpf_mprog");
 > 528		bpf_image_ksym_init(image->bpf_func, image->jited_len,
   529				    &image->aux->ksym);
 > 530		bpf_image_ksym_add(&image->aux->ksym);
   531		return image;
   532	}
   533	
   534	static void bpf_mprog_image_free_rcu(struct rcu_head *rcu)
   535	{
   536		struct bpf_prog_aux *aux = container_of(rcu, struct bpf_prog_aux, rcu);
   537	
   538		bpf_prog_free(aux->prog);
   539	}
   540	
   541	void bpf_mprog_image_free(struct bpf_prog *image)
   542	{
   543		if (IS_ENABLED(CONFIG_BPF_JIT))
 > 544			bpf_image_ksym_del(&image->aux->ksym);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

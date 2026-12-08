Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743104;
	b=U6iTjLsN0h+onbCForxyfnITpnsPqPoqhhcG6fEqaVGEE9Ygxk+U4LiyZtrkQxYK8FlF
	 tyzmOe2O1LqhDcZSCyp+mDKczIKpSnNVSUboB08b7vO2h36XNyWMWueiXN/73HufVBcqO
	 Byj8AbrWfU39boonAC9RCqgammwXKsxEmveFDNNfCYdimvSw1CZa8AXf4LoT6KMVrwpZc
	 OnKN1n2CRvhAbjhwRPuDkjm4a+eoRh2Oqg0zRhbSMWujutqSyFLclMjteg0XqzddlHuY0
	 QkPOaRGD0Nl4msVa57lJwKl19Zp1UBYny7M2/yKHXmkLzRj0q7wvNKBLOdWKcv5BmVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Mv++/akao+Tpn2f4mituYV87smwgZvYUKvHInttnsLI=;
	b=fprUjF2Hp7/uoXoDhZ7tt5/AR5vWxMpzDmZ2sKEuGJaLAAV7sUo5nMvju45QuP+n9tFl
	 ciAjPLUki7HHJ8dwOhPgRJxgBxLcI8CxGXJbgB50SBOCQqMDY8ZyqTGC6BfrphPXCb5xK
	 +G5G9zdNzykWLRmrd+nKMe9OPM7Plet8oDnTppBlOatBb7RUdHOxfvP5vUEFbM7Gk6Clw
	 MK7kXxm1BcYZ5H6m1VR98Mxbb6YvwjNGJL3J7sENz4OHfpDbhpWP/oATYUGluFQ00J4J3
	 zQ+nOOrohZ4IMFPLwo+f1cuEdY1EJuc0GYLKCbKmztZvE6OyFjBDujGP5fJhk5jA8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jvg7aYK0;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A23B606A32F
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 15:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A23B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jvg7aYK0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796743104; x=1828279104;
  h=date:from:to:cc:subject:message-id;
  bh=Mv++/akao+Tpn2f4mituYV87smwgZvYUKvHInttnsLI=;
  b=jvg7aYK0vWJzdvX3ZAKjNrsLZvtUry+U+ZMQ4ow/PMTWKQLuc4vY44bJ
   gCK5Cux1MGR6eIlvNIi7UqxD0CK7t+8aymWdGKSC3lKHOjkeq7tbOaF+C
   BtoiwAaqwOpjqZkEqb4zQMsIN9knwT66JRshEvawHq6Jgx/7wGz/kf2ZF
   0/RvOmBSdxYZ9eDMVNUgbnfpzlaIf3t3juINzVBZ4jxcvsZMWedKyrk1g
   539kjt4eSy8J7lUA0UcFW8pX4oUzXpu53uADvVsDIqtS/ZFbaTurmqxCO
   Mwi815JedTV0juWLj4tj55NU6f36vHcwh5DaISZdxyVo7vkC+B9TkS2YC
   g==;
X-CSE-ConnectionGUID: AWYNsVBYSmmkoY7ck4WsPw==
X-CSE-MsgGUID: 8BHomBwdTCGI8GsJggNvSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5614131"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5614131"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:18:24 -0800
X-CSE-ConnectionGUID: fnkLB7DwQLOkKR/y4GXEFg==
X-CSE-MsgGUID: mMe3YEbeScmDmiI220Q4vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14896394"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 08 Dec 2026 07:18:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xawxP-0000000006N-0oR2;
	Tue, 08 Dec 2026 15:18:19 +0000
Date: Tue, 08 Dec 2026 16:18:09 +0100
From: kernel test robot <lkp@intel.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Daniel Borkmann <daniel@iogearbox.net>
Subject: [cilium:pr/multi-user-xdp-v2 7/15] kernel/bpf/mprog.c:528:2:
 error: implicit declaration of function 'bpf_image_ksym_init'
Message-ID: <20261208161231.GN0jYaWY-lkp@intel.com>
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
config: arc-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208161231.GN0jYaWY-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208161231.GN0jYaWY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208161231.GN0jYaWY-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/bpf/mprog.c: In function 'bpf_mprog_compile':
>> kernel/bpf/mprog.c:528:2: error: implicit declaration of function 'bpf_image_ksym_init' [-Werror=implicit-function-declaration]
     528 |  bpf_image_ksym_init(image->bpf_func, image->jited_len,
         |  ^~~~~~~~~~~~~~~~~~~
>> kernel/bpf/mprog.c:530:2: error: implicit declaration of function 'bpf_image_ksym_add' [-Werror=implicit-function-declaration]
     530 |  bpf_image_ksym_add(&image->aux->ksym);
         |  ^~~~~~~~~~~~~~~~~~
   kernel/bpf/mprog.c: In function 'bpf_mprog_image_free':
>> kernel/bpf/mprog.c:544:3: error: implicit declaration of function 'bpf_image_ksym_del' [-Werror=implicit-function-declaration]
     544 |   bpf_image_ksym_del(&image->aux->ksym);
         |   ^~~~~~~~~~~~~~~~~~
   cc1: some warnings being treated as errors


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

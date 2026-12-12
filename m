Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062398;
	b=RvOdTW9n9B6HcrnDelcnWkjPPse9zpp/aJrExJfkFbkhtk72ZcOMoQEpJHhjMrnNHEEv
	 O/KUD+zgjMtL6R8M5PvNSqKfqO7AYohuxLd88ie5lTz3mDYN7EOExuXp+EpV1czD0J0Wz
	 JaHRhq5xHG8qymywMtlv85vnHP/Q1aI5CtV4SIpm2i2Sux8UNL3Cbu04W46LLWG7qFmxm
	 1mcYqzK6zsMcHg9zaalb0sprEPWjrQ2yhkLLfyYWQFnoC2QKgTO7jKWP2qsRgI5AoAI6q
	 aDoHoutaVaPUpsxNAwxbjkucm6uDmGe7epjc9oajQpL2vM79kFleCJ9i9Rx7elQtS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Tx385VVoCHKUis0LJseeZ0Kxislw7ttdHmxNSMr3RBM=;
	b=0XXLi/l/xzQcOoMD0KuXainucGuYXom+gJNE5G8RStGZYg2JewI5L03NFiSozgpcUcbV
	 F1WK71eWXkeN+EytJqc6CP87mioqMXLDz12KkQXreegMmQh/yIztpAtvcdIIeJtaVYP7r
	 VMegMbhqAXdQ3sPIhcWZnx5MoH3OahsCeIwcst9QNPMKdQAST/jGBNRYhPfDt9+NcRhe6
	 L1B4Rg5EftORSDQtl/NLdnRKx4Em6G0ycnlxuOA1Ab2TAQsH4FL/GMuiOsaJ+emwnVXL5
	 n4e7lmQLAHkcrGHaZFf3a7ueNY37AH1ceSnaa0iwbjPWEFWMaTElx+5vevVmwoE27RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMpdTl3p;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A8E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 07:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMpdTl3p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797062397; x=1828598397;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Tx385VVoCHKUis0LJseeZ0Kxislw7ttdHmxNSMr3RBM=;
  b=nMpdTl3pwGBFkXoGIt4KO+CNeZaDpSKwP0BSnDAwG4cXPSWRsDRmHOPy
   CKBbDhM3skYqaIccDy19tEmYdLnskHKw8Qy4nH7biMryqzdFTcWQFvYPm
   pHlimHPuOiz6GCH5Y7hNllKB9B7l9gkNDYBw3I7/3M0Uu2mY3Gza9mQuy
   SMBymjSZ7WdaQPeduJRjSZU5tuRF71Ah8l1V+Kd0JVSdXz0Yx14bY2l8Q
   CkNwQMcOzDxpi7h5AQnBXvPFbW544RpBQ6ts996f8uvdYR8V84SsFsAYo
   B+FA9r1rZYMqpA0eO9HZvn0yZ5HeO7m6a9fh+Uf+zgf883ZrbOn9SSChe
   w==;
X-CSE-ConnectionGUID: wsmqtfHtTEabRSJvxBuimQ==
X-CSE-MsgGUID: +RjKZ6iMSIedPn4WINkiCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005313"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6005313"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 23:59:56 -0800
X-CSE-ConnectionGUID: FwhTCtzsQuS7dNsj5qPOew==
X-CSE-MsgGUID: FaMExKWvSnyTLF1EF9aUwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16261217"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 23:59:50 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcI1D-00000000CLP-27nm;
	Sat, 12 Dec 2026 07:59:47 +0000
Date: Sat, 12 Dec 2026 15:59:23 +0800
From: kernel test robot <lkp@intel.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Message-ID: <20261212154706.5pmg9CWT-lkp@intel.com>
References: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>

Hi Viktor,

kernel test robot noticed the following build errors:

[auto build test ERROR on bpf-next/master]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-unprivileged-classic-BPF-programs/20261211-154253
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before classic progs on nohz_full CPUs
config: alpha-defconfig (https://download.01.org/0day-ci/archive/20261212/20261212154706.5pmg9CWT-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212154706.5pmg9CWT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212154706.5pmg9CWT-lkp@intel.com/

All errors (new ones prefixed by >>):

   alpha-linux-ld: net/core/dev.o: in function `__bpf_prog_run':
>> include/linux/filter.h:971:(.text+0x12f68): undefined reference to `bpf_flush_pred_local'
>> alpha-linux-ld: include/linux/filter.h:971:(.text+0x12f6c): undefined reference to `bpf_flush_pred_local'
   alpha-linux-ld: kernel/seccomp.o: in function `__bpf_prog_run':
   include/linux/filter.h:971:(.text+0x18ec): undefined reference to `bpf_flush_pred_local'
   alpha-linux-ld: include/linux/filter.h:971:(.text+0x18f0): undefined reference to `bpf_flush_pred_local'
   alpha-linux-ld: include/linux/filter.h:971:(.text+0x194c): undefined reference to `bpf_flush_pred_local'
   alpha-linux-ld: kernel/seccomp.o:include/linux/filter.h:971: more undefined references to `bpf_flush_pred_local' follow


vim +971 include/linux/filter.h

   963	
   964	static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
   965						  const void *ctx,
   966						  bpf_dispatcher_fn dfunc)
   967	{
   968		u32 ret;
   969	
   970		cant_migrate();
 > 971		bpf_flush_pred_local(prog);
   972		if (static_branch_unlikely(&bpf_stats_enabled_key)) {
   973			struct bpf_prog_stats *stats;
   974			u64 duration, start = sched_clock();
   975			unsigned long flags;
   976	
   977			ret = dfunc(ctx, prog->insnsi, prog->bpf_func);
   978	
   979			duration = sched_clock() - start;
   980			if (likely(prog->stats)) {
   981				stats = this_cpu_ptr(prog->stats);
   982				flags = u64_stats_update_begin_irqsave(&stats->syncp);
   983				u64_stats_inc(&stats->cnt);
   984				u64_stats_add(&stats->nsecs, duration);
   985				u64_stats_update_end_irqrestore(&stats->syncp, flags);
   986			}
   987		} else {
   988			ret = dfunc(ctx, prog->insnsi, prog->bpf_func);
   989		}
   990		return ret;
   991	}
   992	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

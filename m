Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219508;
	b=l16Y9GL8rmGDHkF8tpc8zQWJlqUrImF+MMEWyde+inpYt1me7BjWL14d72ksSCNWPf7X
	 e1i4uxnMuGhDhpv56AellLCHVKUuCNiCPBab3kMaFeu8DAHaAQM5egzuy3L2QCwm9tf4b
	 F+I7nL9nyOSx4VxLLq/gx0mQcSCo1TKRnt0TyItFQcUygzbeqaaf9wGsbm+faW/544UUq
	 LiXjEDTOvq+Pu5UbN7KaShC9If4vQLEm731683eh5q7cAM6FhpxXRtK6phPkIrbuK/ONF
	 SHvImJJRxN0HuAuS7EH5Rp3lNXCIp2Bxm7QD8de9UV1ttPaj6pVunnAy7hViq81oRLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219508;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OlSN+bn+j8DexH6OTYHi7S58H7icR+sTwt5of3NvmpA=;
	b=WjXx8HvHNojDhon7pRfBUiQdqCw0ulhsFa99A+JiZAyGKAUlUdJh/YQJSo6CUw9aKycR
	 8f7+GUVweqqqzvU8v6S7LtVEILJj+Ta0DUBb1PCA0iInCVzVcptE1KxMmD8ipT0Av/o5j
	 r+PtM0qDzKG/8zuQwVAOGa+DspErCZ/xDNxVHZUx3y+BjNmiXBZSyLL0L0srvKg+MePWW
	 P2fxzv7xoHvmjRhpYXsA/klW7NmlvA75GfKogFO1jv9xAdyVj0EvN8nilL+vmFVZazHYJ
	 ZmIQkvyoLrDAleXheCRfMSSamqOJbORvA0biitUZ62jKUiC22IaTK7f+ZjQeJrK3V7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN6GRbVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7C3606A33B
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 13:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN6GRbVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D25F1F0089B;
	Wed,  2 Dec 2026 13:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219508;
	bh=OlSN+bn+j8DexH6OTYHi7S58H7icR+sTwt5of3NvmpA=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=PN6GRbVg8KtWREyED48bbcLDmK1X3/lEAWRt9JeJ0jSnjRpGWyFjf0IOiAnrbEcha
	 aeqdGDaq1uNWLRXQaTZKvEwHNNkQ4PJyWpQWWKg0sBvwdu06jyKb10r4EwaNowNCMh
	 2T7IzP3bhf6vZv961cLV/rMzQLEgc87EcSsZ+0luMYwHfDeyC+gjwPjO/RIvIrj2Dk
	 S93SXLtI7QpnIPbHNxhAethSxWIM+ZJ8WD5ghc2dmc09LYhs2xXLDl/pdJoPGDSSlh
	 uX9xczzkFkUOqs4+vkJWbA0DBq0urLIvlCqC5KUwkNr3gm/bQadnQpMiOhfRz/DwkA
	 nETHV36Q5dOoA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 123AECE0B0B; Wed,  2 Dec 2026 05:51:48 -0800 (PST)
Date: Wed, 2 Dec 2026 05:51:48 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [paulmckrcu:dev 22/23] kernel/smp.c:51:33: warning:
 'trigger_backtrace' defined but not used
Message-ID: <a6a23aab-c253-4723-b8d4-a47ccea708bc@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202054435.WxZDwx4v-lkp@intel.com>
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
In-Reply-To: <20261202054435.WxZDwx4v-lkp@intel.com>

On Wed, Dec 02, 2026 at 05:45:28AM +0100, kernel test robot wrote:
> tree:   https://github.com/paulmckrcu/linux dev
> head:   0a3255f7d3b85740b4db8284f8166ebaad51ab4f
> commit: db5b678e69180946315fed0f2c5d59e176fffb23 [22/23] smp: Avoid redundant stack traces
> config: arc-randconfig-r2111-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202054435.WxZDwx4v-lkp@intel.com/config)
> compiler: arc-linux-gcc (GCC) 8.5.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202054435.WxZDwx4v-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261202054435.WxZDwx4v-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
>    In file included from include/asm-generic/percpu.h:9,
>                     from ./arch/arc/include/generated/asm/percpu.h:1,
>                     from include/linux/irqflags.h:19,
>                     from arch/arc/include/asm/smp.h:104,
>                     from arch/arc/include/asm/cmpxchg.h:14,
>                     from arch/arc/include/asm/atomic.h:13,
>                     from include/linux/atomic.h:7,
>                     from include/linux/llist.h:51,
>                     from include/linux/smp_types.h:5,
>                     from include/linux/irq_work_types.h:5,
>                     from include/linux/irq_work.h:5,
>                     from kernel/smp.c:10:
> >> kernel/smp.c:51:33: warning: 'trigger_backtrace' defined but not used [-Wunused-variable]
>     static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
>                                     ^~~~~~~~~~~~~~~~~
>    include/linux/percpu-defs.h:98:37: note: in definition of macro 'DEFINE_PER_CPU_SECTION'
>      __PCPU_ATTRS(sec) __typeof__(type) name
>                                         ^~~~
>    kernel/smp.c:51:8: note: in expansion of macro 'DEFINE_PER_CPU'
>     static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
>            ^~~~~~~~~~~~~~

Thank you!

I am moving trigger_backtrace under the CONFIG_CSD_LOCK_WAIT_DEBUG #ifdef.

I will likely have to move it back out in a later commit, but there is
always the need for bisectability.

							Thanx, Paul

> vim +/trigger_backtrace +51 kernel/smp.c
> 
>     50	
>   > 51	static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
>     52	
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

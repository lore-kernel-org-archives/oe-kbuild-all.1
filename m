Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219421;
	b=uLU6TXEJ6bzINPaayeKzy3hdUhTfcBaGRJh73BtOk4QykU7qyGQqZt8gybe7XqU7yEzF
	 WEnKo0KC/Q/QKF+IdSBrLTK7ddiaaQKOESfGt2IZza92e4aD38CDRcp8Spf93hlwJ2Q4M
	 YZBg2ExNDbhH76yydmQtRhoZRd2mlEnVLo20WfHxGvwFTjWoKbZ4a0zpU6ch8ykFA6LVj
	 itlVG/qkHbADx40G+vFbmLfTn18aiYj9r6wETxHMwrDa16x3MWc3a818dU+u5/Nj4B9/K
	 4nx42H+y7rg+Qa/+ZsKoWjlLkDEbUjkMB7+GBXeA6dcc3Mow5YqAJikMtHyFIcRHQeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219421;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Nx7hruL8YGstUOLOUVNMBJmj0xNT3/OcCqJy8Dd7TD8=;
	b=BHUOqSGU8OTbiXo0BrQG7rHj2ZfCPAcVrgJQQmNCNizhYka4X9wZ+lxEjofzAJj3fDri
	 X4B4en8BAfRPqWvauZ92vsa92CwSdvQ0BUj2sEZa/353Vls72c8VVmWMFG588i/nrwN00
	 jz2gIbFMnj0PeDrr5jQz7+cjNJXhFmsCpzb/kokG3D2dTjRUrXYDhEkXu8SsXzDyeglpe
	 fwdNm/Yfa2erHHX2hveyg/RAlJhZank1khY0y0wirSGItxkgfTvKZsUecI3O1F8q6ZshI
	 cG+m4CcEJO8g4nyM1IJhC3oQPA4OaGDY80C+VYPwZH7sU6ptFJ+jBk+wvD+gVvEcmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnPhMlPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA5B606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 13:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnPhMlPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA5E1F0089A;
	Wed,  2 Dec 2026 13:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219420;
	bh=Nx7hruL8YGstUOLOUVNMBJmj0xNT3/OcCqJy8Dd7TD8=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=UnPhMlPmpqL2zp9RbemFJKrbwn1fWx0pkR3noNvkOXFVWucv1F2xwki8kB4PYc85F
	 2EqrT8RaAHNPW/t+G1HdCoYMu8aUOGfjIYo/L1WNaGaNKLIEW9iO8cDSwBXEx2Hcvn
	 KRoaTo1vonlsyGSgKUndPnE8fXnw5MdYIlD4nduz2/dLyN+/mA62r3HHETYTBA6i2M
	 WF+JmFv/KL8XQIMhSjEfU8ig232pMCXU8IoECp/ptQXSyOWUgswR9bhDiVtFzbNO3g
	 +xYwMmSBj3wQZz9E73DM07G7CzrpoAvvqyo+BgQAEwjmntG2kgze9f1Kfy9lRbK2e2
	 Y3rVW6zu2W9BA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 6ED97CE0B0B; Wed,  2 Dec 2026 05:50:20 -0800 (PST)
Date: Wed, 2 Dec 2026 05:50:20 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [paulmckrcu:dev 23/23] kernel/rcu/tree.c:2188:32: warning:
 variable 'dummy' set but not used
Message-ID: <4882ed15-b7ca-4162-b8ba-a53c0686b915@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202064444.zp7qKDod-lkp@intel.com>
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
In-Reply-To: <20261202064444.zp7qKDod-lkp@intel.com>

On Wed, Dec 02, 2026 at 06:47:17AM +0100, kernel test robot wrote:
> tree:   https://github.com/paulmckrcu/linux dev
> head:   0a3255f7d3b85740b4db8284f8166ebaad51ab4f
> commit: 0a3255f7d3b85740b4db8284f8166ebaad51ab4f [23/23] rcu: Provide tracing hook for periodic maximum GP duration sampling
> config: hexagon-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202064444.zp7qKDod-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202064444.zp7qKDod-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261202064444.zp7qKDod-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> kernel/rcu/tree.c:2188:32: warning: variable 'dummy' set but not used [-Wunused-but-set-variable]
>     2188 |         static volatile unsigned long dummy;
>          |                                       ^
>    1 warning generated.

It is volatile, so it *is* being used, courtesy of the side-effect nature
of volatile.  I suppose that I could work around this by making "dummy"
a global variable?

							Thanx, Paul

> vim +/dummy +2188 kernel/rcu/tree.c
> 
>   2180	
>   2181	// Tracepoint for per-interval RCU grace-period maxima.  The units
>   2182	// of gp_max are in jiffies, and its value gives the duration of
>   2183	// the longest grace period to complete during the just-ended time
>   2184	// interval.  The duration of the sampling periods is controlled by the
>   2185	// rcutree.rcu_normal_max_gp_interval kernel boot parameter.
>   2186	void rcu_normal_max_gp_interval_tp(unsigned long gp_max)
>   2187	{
> > 2188		static volatile unsigned long dummy;
>   2189	
>   2190		dummy = gp_max;
>   2191	}
>   2192	
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

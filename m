Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393843;
	b=lep26lYiHtW6SwtspZmOgwkFCSeVVUSY63u0J8MywZGn809aFDdc1PDg+Nwue73bYClT
	 3T6h0WswePOWurjkd/8ErREwIU6iGyGuI0eTcEPXtwCMYu9uWcTwteVxerBws6pBNhNgD
	 tgJY1iUGHyVHI5y8pCgRGV4ulmWC6IG4uLhZUggT41BZTPRLZuJRiREBi/PElG406D8H/
	 8uTez+YU/+8c8vTaksMN4wI3IimAaehoxSyz/hkM0S1mRZMBRKB7DflVPttcIvh2mYI4Y
	 xjlX5BBRVOFSo7S/+Ll7Kyqe0ph7SHzwnkZyEY6VTROYhTja2P+sHPeps1Mv/WQse2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zub+JFGYutpGFkxqU+8NQOY6oFGnSVOrevOLnW/9qx8=;
	b=weq5ulHOS0kVdKgq0sEul5RlQIoghe7IfXsqDED3VuZOxd1IVTFoookhy6Jxb4NaVi4w
	 6RdpoNIynvTIGagge1yvhbOKgPM1U7n8zPFuttQdYVX6vbiVk44oERK7FnHgmfp3kOK9z
	 CyDAuFlKY6HYyMgAfxsVOHAKKRGuxxnxOwVCYHdBjyF/f19Aj+uDiCThNqpBgiMnLsO5o
	 lWhcM9aa/dK5Wjx0/OOGWczwZH7aZMQ2gvjWO7v3WfB5FOwj5Gnbb5IBRF/RR69SjBoct
	 MOkQEana4cCLgTMsJ5HpU/htUeN95X+y8l1CMh/02uDRonus+ie1MEe9vQ/s+JYS43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VILzQMPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9EF606A31A;
	Sun, 27 Dec 2026 17:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VILzQMPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA3D1F000D9;
	Sun, 27 Dec 2026 17:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798393843;
	bh=Zub+JFGYutpGFkxqU+8NQOY6oFGnSVOrevOLnW/9qx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VILzQMPfjvJ+apfhhnlYu9Uy2fi1lM8xboKfrH/oX3Q/07TJFSBfPh6QEvkyYYjB8
	 +cYokJx7FdxoiwDjgOqAJ2nl0LkfXDi5RJ+/EbLofHFAcXUCuvW20f2R3US8WyGVHZ
	 tasc8FelX/AnVR6syeTwCpPQP8hV3RSQgEI3uoxnAcjCQlQjPMDHeMqwtYZeXKwevB
	 zZoyrtkFBOQn90x9gDCsHJEEx2dG9hMINIPG1m84Wg2SvJitvmelcOLxchSmRLmZ7b
	 xB57CFu4YQC5BZdeHoTcqdWw/02r9ENfotQRRdq+4SHJ9MrMNumQzuJXULj1McnYhz
	 XF3Q2ZUazpOHw==
From: SJ Park <sj@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild-all@lists.linux.dev,
	damon@lists.linux.dev
Subject: Re: [sj:damon-hack 228/241] mm/damon/core.c:51 damon_rand() warn: always true condition '(span <= (~0)) => (0-u32max <= u32max)'
Date: Sun, 27 Dec 2026 09:50:35 -0800
Message-ID: <20261227175035.156738-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227095235.I1TMYylU-lkp@intel.com>
References: 
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 27 Dec 2026 09:58:31 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
> head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
> commit: b8b36dd6276488dd526bc28ff998e32fb2eebd58 [228/241] mm/damon: set damon_rand() not static inline
> config: csky-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227095235.I1TMYylU-lkp@intel.com/config)
> compiler: csky-linux-gcc (GCC) 13.5.0
> smatch: v0.5.0-9187-g5189e3fb
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261227095235.I1TMYylU-lkp@intel.com/
> 
> smatch warnings:
> mm/damon/core.c:51 damon_rand() warn: always true condition '(span <= (~0)) => (0-u32max <= u32max)'

Thank you for reporting this.

> 
> vim +51 mm/damon/core.c
> 
>     43	
>     44	/* Get a random number in [@l, @r) using @ctx's lockless PRNG. */
>     45	unsigned long damon_rand(struct damon_ctx *ctx,
>     46			unsigned long l, unsigned long r)
>     47	{
>     48		unsigned long span = r - l;
>     49		u64 rnd;
>     50	
>   > 51		if (span <= U32_MAX) {

Apparently the warning is for 32bit systems, while this code is for 64bit
systems.  I will keep this as is for now, and try to find a way to make the
warning disappears in future.


Thanks,
SJ

[...]

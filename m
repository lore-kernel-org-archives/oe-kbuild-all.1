Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393685;
	b=0MV0NpLqSUTqRbl5JsyXAZvJYoIp0w+ySNIkXr2RC3kGudcTzNS5S7GGBxTi8HPjDapz
	 7j8rB/zmTEWRY0dN1Jl8nvBgk+CP8e43EVQei1lm5g4N0bCzYuoqDhF8rofPhY3GE5nQH
	 6D/N6loRyo8U7Stoc+wi7kqyLpgi0WXfnVJwxkNc3mwjG3kuDxYhsf9idsWJUJ4ahJu2h
	 Q/rwDf2QQXhtAkkD5jH8KczJwR2To3jZFkIL3Gpdku9px87XmUxhBx/slQ7tDsuTVC6vT
	 mCNMFECY23ZL/FFK/f5oB5tsCOCkPhMtVC5gDY6LrRuJlIycOKiAZdSFGpYMpibkgmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TOQsIykpsf+iVJq4l5NNNRKsryym6nPQalMtdouRm6g=;
	b=j8ihUpPsufefDvrGtbaEGxv1FKklgZImn5kk6uyF+ME0oHuWgW8dXhDSAa7dBATBMXel
	 xkEAniuSx4e+Q5dAWTWOikr6tfHfOgtsW/MRmC5uwBfw+ao4dUi6fKkNg7U+4m6YvNONZ
	 +a+ZXJarG7LV1xNq6rS1/yEJ9U8Zx9UdozLS7UJE8pSWZ2zJ6YpecPKjWvb0vUiZi77LK
	 wa6ruFeVNTpk6P5IqkK4CirOjClrt30GTcbaq4CvGiJeyUcQ0KBT7/c6kmK1Wznx50+Gg
	 7Tm3SUVY3zpfdCKgRn7dm7efyUduniv+6HApOkn2gDJl6oUp+ygadqmAYige/jfam+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe3J4u8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2933D606A31A;
	Sun, 27 Dec 2026 17:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe3J4u8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C0E1F000D9;
	Sun, 27 Dec 2026 17:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798393685;
	bh=TOQsIykpsf+iVJq4l5NNNRKsryym6nPQalMtdouRm6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oe3J4u8bnn3q/iIHqOQygVSIWlZwv9MGOWoDBgJ1AYcmjB/HHkhR07XLUjVI0Xs1p
	 zpyO9WZBqq+CUzCP0FCE4/r7vCumcvOZ/m7LWGcz8cPyWpv03yXBo30ndv4ow82NT/
	 OEiEjgA0LEHLL6+lkqx+p1pu8THs/NTC/EKz/k8TmxFB/S2ONM0syhsoUQPd6GJsUs
	 javE+x0G+PviUphnRS7dZHi1eFs40dnjX5ezr7JfjTPCCedu/FS8HtGJspiSmlrk3D
	 o2IGQAUS0lTSKqnrU5kVJ82i3w/XVoxI8VDqBkdBKbfQVMpRGSZeLk1yzJul0g5/s/
	 ha2RxdkJrCCZQ==
From: SJ Park <sj@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild-all@lists.linux.dev,
	damon@lists.linux.dev
Subject: Re: [sj:damon-hack 226/241] Warning: mm/damon/core.c:870 function parameter 'c' not described in 'damon_schemes'
Date: Sun, 27 Dec 2026 09:47:56 -0800
Message-ID: <20261227174757.156580-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227092659.T9QB2KrQ-lkp@intel.com>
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

On Sun, 27 Dec 2026 09:27:38 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
> head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
> commit: 44125a32e7fbb0a5c12ed2a3898abbe3254f238a [226/241] mm/damon/api: introduce damon_schemes()
> config: csky-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227092659.T9QB2KrQ-lkp@intel.com/config)
> compiler: csky-linux-gcc (GCC) 13.5.0
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227092659.T9QB2KrQ-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261227092659.T9QB2KrQ-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> Warning: mm/damon/core.c:870 function parameter 'c' not described in 'damon_schemes'
> >> Warning: mm/damon/core.c:870 Excess function parameter 'ctx' description in 'damon_schemes'

Thank you for reporting.  I fixed it on the tree.


Thanks,
SJ

[...]

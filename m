Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181039;
	b=2xM5UfU6iUQH8wjvMBLr0kIw1jlqjRUmGEGC4+AVKHcnPupXbME4U6Kr0j66AaGW5LZy
	 qm4w/UAAWmNaw6GNM6V+mk3E9toy9zFrCMrVLwAQ7AHc/7IzP3M1YjVfdEfL5STjAqBoL
	 SgZMR4/PkQi6azAt8HNJ4WjMqVgAfREb95F81iJApukzb7EdCMViLIxe3pWrXTzzzmyJZ
	 fmfoI0VB5P6S6SH57jxXpWlyiE92EdNnb87XYZxFh0h1ooGVJKGf7uEaJqqF89dwj/q1g
	 t10VLDpwFVJcn8Yep25ITxsIV0Ccs+h0a2Hh7896xrEtjCNHmdjjv5SzGzxNKV8ogTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mZYXaARxCU55EMKzGzlxhfH0gT9SBtg8U0ZInMOzRRI=;
	b=JIv8loS6QoMYAveJLzWzKKwGRMsSF3l4amW5q8PqGUHNRFo6++8Bs82/vbg1JOwJ/jj3
	 nmSfbFoZ/XK2PDRPFWnp5kXWjD2I1emjhIyK/OXsKQlRxO1SmptUmEzFvWYVkHpClLcMJ
	 PfcwY8kpnoagcrbIZ4T3nPspz7QsYHiFSboeo07TJcrpviJP1V+x8TpsKLcmL9DDi33DV
	 3lHLbIa1XSO1Qxb2xQCa2OJrubjhh7Ox2XmyGeWjjuatvB3Eeqfe6fcIPRtv66l2whNsh
	 B9vVSNYSHpNhZELKF0NUQoFwUl65/dDI5fg5fOGI7l+TJQYK/oR+GmiE0JJwA27fWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3ffQIZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52928606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 16:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3ffQIZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118301F00936;
	Sun, 13 Dec 2026 16:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181039;
	bh=mZYXaARxCU55EMKzGzlxhfH0gT9SBtg8U0ZInMOzRRI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z3ffQIZP4SPouMnrLZM1ULDLXRLY3hbJl96Bt1IZKUdIK6gDeAamz4hoAZKCW3FfF
	 1k4QCiZrtrpvUiUl8C1dCa44KxfSQ6j8jQUx/yzUDVa5sRsJpCHHWrhqtQbk4I9ttZ
	 6lRYeU6kqd6pAUn0fZXxtn8fd3nBqhTIIwYf8tdbwbHzNPJVqiNMqnm6WTykoBUzSx
	 sPgfaIsf7o5co2xs1dsvSFn9I4/Fo7QcOIrh8ZCTKzt6KT+SEFvYxMJiAGCBUdOkVu
	 PS4IRmd32jgF7Qn7Nsip8A27Jpe0hfZTQkcL9qgNWCCAVlPfIRv/+dTgCMwy/jpDvk
	 9Y2XlWF1pUTVA==
Date: Sun, 13 Dec 2026 16:57:14 +0000
From: Will Deacon <will@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Mark Brown <broonie@kernel.org>
Subject: Re: [arm64:for-next/selftests 11/13]
 usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list
 before '__DECLARE_FLEX_ARRAY'
Message-ID: <ax7OavhJHYRLnq82@willie-the-truck>
References: <20261213164226.arke3T0x-lkp@intel.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213164226.arke3T0x-lkp@intel.com>

On Sun, Dec 13, 2026 at 04:43:44PM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-next/selftests
> head:   8883e24372eccbdea6487b0737f3d4e4ee7800e0
> commit: e2c22fcab26af2070c95f7ae2899b47b052c4c54 [11/13] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
> config: arm64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/config)
> compiler: aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213164226.arke3T0x-lkp@intel.com/
> 
> Note: the arm64/for-next/selftests HEAD 8883e24372eccbdea6487b0737f3d4e4ee7800e0 builds fine.
>       It only hurts bisectability.

I really can't see how the two patches stacked on top of this would fix
the build error:

8883e24372ec kselftest/arm64: Add test for atomic futex uaccess with POE
16d28465c36a selftests: breakpoints: Ignore breakpoint_test_arm64

Iván, Mark, please can you take a look?

Will

> All errors (new ones prefixed by >>):
> 
>    In file included from gcs-uring-worker.c:20:
> >> usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
>      865 |         __DECLARE_FLEX_ARRAY(struct io_uring_restriction, restrictions);
>          |         ^~~~~~~~~~~~~~~~~~~~
>    usr/include/linux/io_uring.h:906:17: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
>      906 |                 __DECLARE_FLEX_ARRAY(struct io_uring_buf, bufs);
>          |                 ^~~~~~~~~~~~~~~~~~~~
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

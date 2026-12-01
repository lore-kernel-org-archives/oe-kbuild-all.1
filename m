Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159934;
	b=hEXfHYmyLQiRlunRRVZtvrRP+r4RkS1lzrGOBdcDniJ0BO1SUSrsptTx1O766apGcpDD
	 KFE09z+D8+5V9MKsppxrCz6y5gIb7mwckpWF4uTOU/V/EJum/sKRS0hiUdpy1n5OUgd4A
	 2Y3x+27MpQd2OaLlbZ+bi6TYDWF/8Z81tF9ZU5AEulSs2eGTusommnSAxRCzegcKK14ri
	 v5ay76VTS5PyXH22mMpoLusn0jWGn/ic+lxSDg/QAZ4Td763ES/2lvth/krepI1aPPkT9
	 /QpyIXY5tbUGeeSFnVY+1/v11Lu7pDD/3v1qfhLelysAv2WCSvgYlO+yFHGkEco6NwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159934;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IgDwdknXfK3UuBufYCa5jQTGAaSIk0Y32geAXX6pDck=;
	b=KdrAD0sJL9v7+geClLdZCzMY4lJHdS1g3E5LDFVVOONQPA12rhD5EAwmrsHLCT8CoqGH
	 o6wuRny21JVovN8HEiZPbotRJqEGDobrOeVFYCKG4ZtfKC87kkSsWwAguRYLobDHOAsBB
	 pzNyh3qEuVz4hBTNcWW+NqGjpnds6jCWRRauFvS3OHRDCpz9YrVBD4SjoWsAWF0GhCJaL
	 PXXqvdQ/YFYjcqzemOFxDnPKERYqyB/FCmI+AFsRlLQMADjdj3SrMhtcVQ/RnbxzEfZhe
	 5H/XYBxwfdeSXKjuo8Oh2w3ZGyfYiUGnPc77TPUWG585kDji120E35I2Hs2X4Bj8KXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFFIapA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A3F606A320
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 21:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFFIapA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3171F00898;
	Tue,  1 Dec 2026 21:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159934;
	bh=IgDwdknXfK3UuBufYCa5jQTGAaSIk0Y32geAXX6pDck=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=mFFIapA8UHNUtGy1rJmPKZqhGd6j/XgSGaz77EuB3y+MiL+Y1vHhl6vg5Jaw785Wy
	 jwJfmczm0qByWtkcnZI6q8MdNqdLnLgaJ4gjTfpF9nOxGtpTwUnCOIdz20iVFa/W+k
	 tSxtJsnQzywn/G5T2lXCxfdb/fgjhgbe3EjeEiGAYCM2zqiN8u8MnMXHULzTXB+ZIv
	 5u9XvTk8V0bprZyLa7RjtxYAHUYwqj4bjqzaW7Oc/UAkNLyEbxN3YtjU68QNptA/ro
	 rt1oCrVowKrV4B8lthngCAOluqhx/VB+U6GrkZmiTNeRVwlERjExjEmRthtM1M18VL
	 n4w1C4AVoj1EQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id E4797CE0D08; Tue,  1 Dec 2026 13:18:53 -0800 (PST)
Date: Tue, 1 Dec 2026 13:18:53 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [paulmckrcu:non-rcu/next 11/37] WARNING: modpost: vmlinux:
 section mismatch in reference: hazptr_torture_do_pending_init+0xa4 (section:
 .text.unlikely) -> initcall_level_names (section: .init.data)
Message-ID: <53695582-3a16-4f46-aba3-62e2e4743f77@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261122161756.d8rKLd3s-lkp@intel.com>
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
In-Reply-To: <20261122161756.d8rKLd3s-lkp@intel.com>

On Sun, Nov 22, 2026 at 04:20:45PM +0100, kernel test robot wrote:
> tree:   https://github.com/paulmckrcu/linux non-rcu/next
> head:   393d8a50f7aca1cc5c0ed9d6d7d874dce0572ee8
> commit: 8e1c104e58cce1bedbac083d7163d27d1b1c8ff1 [11/37] hazptrtorture: Defer release of hazard pointers
> config: xtensa-randconfig-r2306-20261122 (https://download.01.org/0day-ci/archive/20261122/20261122161756.d8rKLd3s-lkp@intel.com/config)
> compiler: xtensa-linux-gcc (GCC) 10.5.0
> sparse: v0.6.5-rc1-21-g84ec0658
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261122/20261122161756.d8rKLd3s-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261122161756.d8rKLd3s-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>, old ones prefixed by <<):
> 
> >> WARNING: modpost: vmlinux: section mismatch in reference: hazptr_torture_do_pending_init+0xa4 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

I am having some trouble seeing any kind of direct connection between
initcall_level_names and hazptr_torture_do_pending_init().  Now,
it is true that hazptr_torture_init() is marked __init, and invokes
hazptr_torture_do_pending_init(), which is not, but that should be
just fine.

Or is this just telling me that hazptr_torture_do_pending_init() could
be marked __init, which is true?  If so, does the patch below help?

							Thanx, Paul

------------------------------------------------------------------------

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index e001ee9e750a5..31c80b6bfa05a 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -591,7 +591,7 @@ static int hazptr_torture_do_pending(void *arg)
 /*
  * Spawn hazptr_torture_do_pending() if there is something for it to do.
  */
-static int hazptr_torture_do_pending_init(void)
+static int __init hazptr_torture_do_pending_init(void)
 {
 	if (kthread_do_pending_ms == -1)
 		kthread_do_pending_ms = (cur_ops->onstack_ctx || defer_modulus == 0) ? 0 : 3;

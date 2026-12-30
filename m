Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625187;
	b=fb7thM4LH0iGnnbiv9ySJ3AcEifzf6HHM0OzVBeFcry7P2rVu4V8lVkmSjllOT9AAWzn
	 Nz5hml+fPWX0LvIfwcxVRZQ8GY+SJFX6pYlJxv8rknhDWdRFQWeSx+qtqObqgZ6tdh1hU
	 PrO230sG5tYCADbly4gL82mL3y55ewkXpeZUVMLiu/W0tbNHfeBsi/5I3nVWD+bWFv94v
	 27oLnhT1ptX2wi/zQqbSsQRubR2pVEKKzg9OHMvCQoR1dm4P3Gy0SWlm/zVDoliQ+UgtA
	 PjEPsnYTU53k0bKo43rIQDqhYd/FP76hEP8D4SgTyMybkIcqwN21/ZqkpQSdAVZ1c9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625187;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=QmKAZfGQXUVWx2tVX6s7cX6PrfV6ANz09Zr+V69HcO0=;
	b=im8yPLmNbhLt5YRWrYjreVErLPoE9RoLWB7iyk7yiwn4GveGDn3kcfFOG5CUa9fZdP/5
	 6n4dyeSpQOQ3F9buTHVLV3Q64BqBciOMKlNf2WtKpFLow+XT7kzvTm/zWhHtnYhbTXQ7s
	 jg+QlaMBKFBTHtqKJZr1qnYVOdQm0jKX8lRF0Y8cShkaG6Si3SeFe+1wl0B+Q1ze0Y5Wn
	 0AawIwC2/PbgzqGjqw0/laIi9h/NMc95s5d2cNziw8hTZ5Yw0yOawmH/Ua8iBOfAX0kh0
	 jbpQLQEnAb1QB11r+He7RmonPqrteOzMe03Kl6WwNEXvpBEWTWJmlof30lfOPJZNKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=JDpr71Nu;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46428606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 10:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46428606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=JDpr71Nu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=QmKAZfGQXUVWx2tVX6s7cX6PrfV6ANz09Zr+V69HcO0=;
  b=JDpr71NuwX2grYh5zOvqGCMm8ZD0oduJOOENcTZ4dO+ut8E5u890BNpu
   YMeKl2PnjGNEcshl3hKLl4TkHSo5oV8/Fn9CYN/7ln6kHe2G1mdbRwS3s
   i/j4x9/Il9uDtrWO4O7cS8Ix5MSTeJOhPaymTrIjZThHzjCJypTBvZ1i5
   Y=;
X-CSE-ConnectionGUID: 3rbGQZRYQoGL3zXBQG8TcQ==
X-CSE-MsgGUID: gyoSdpavQgOyHcCAb6FPdw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,136,1794870000"; 
   d="scan'208";a="312256671"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:06:23 +0100
Date: Wed, 30 Dec 2026 11:06:23 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Thomas_Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
 kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock
 is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
 (fwd)
In-Reply-To: <20261230094220-63bde7d6-ae10-4016-91c3-9f8a3ca3128b@linutronix.de>
Message-ID: <33864d0-1625-daa4-1126-e0bb876654ed@inria.fr>
References: <629565ff-f38f-4ee6-6f45-672b3519ba30@inria.fr> <20261230094220-63bde7d6-ae10-4016-91c3-9f8a3ca3128b@linutronix.de>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1545662034-1798625183=:4147"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1545662034-1798625183=:4147
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8BIT



On Wed, 30 Dec 2026, Thomas Weiﬂschuh wrote:

> On Mon, Dec 28, 2026 at 05:34:23PM +0100, Julia Lawall wrote:
> > Using __must_hold allows clang to check callers.
>
> Thanks.
>
> In my opinion it would make sense to limit this warning to subsystems
> which are already using context analysis (annotations).
> If the annotations are not checked, they might be wrong or incomplete
> and require fixes down the line.

You can feel free to ignore the warnings if you don't find it appropriate.
It is only raised for functions that already contain a lockdep assertion,
so it just pushes the existing assertion from the top of the function to
the prototype where it can be checked.

julia


>
>
> Thomas
>
> > ---------- Forwarded message ----------
> > Date: Mon, 28 Dec 2026 17:26:58 +0100
> > From: kernel test robot <lkp@intel.com>
> > To: oe-kbuild@lists.linux.dev
> > Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> > Subject: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
> >     kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock
> >     is held but lacks __must_hold(&tk_core.lock) or
> >     __must_hold_shared(&tk_core.lock)
> >
> > BCC: lkp@intel.com
> > CC: oe-kbuild-all@lists.linux.dev
> > TO: "Thomas Weiﬂschuh" <thomas.weissschuh@linutronix.de>
> >
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/timekeeping-tz-update
> > head:   988002a84c0d63512b59f5e4c7fdac60c8fe8eee
> > commit: 0554825219191f0690ef3cbe8bac7f6d20326c1e [3/8] time: Synchronize the settimeofday() timezone update
> > :::::: branch date: 10 hours ago
> > :::::: commit date: 10 hours ago
> > config: sparc-randconfig-r2108-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228172228.VdzzTpMf-lkp@intel.com/config)
> > compiler: sparc-linux-gcc (GCC) 16.2.0
> >
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> > | Closes: https://lore.kernel.org/r/20261228172228.VdzzTpMf-lkp@intel.com/
> >
> > cocci warnings: (new ones prefixed by >>)
> > >> kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
> > >> kernel/time/timekeeping.c:1943:1-20: timekeeping_warp_clock() asserts &tk_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
> >    kernel/time/timekeeping.c:763:1-20: tk_update_leap_state_all() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
> >    kernel/time/timekeeping.c:842:1-20: timekeeping_restore_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
> >    kernel/time/timekeeping.c:850:1-20: timekeeping_update_from_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
>
> (...)
>
--8323329-1545662034-1798625183=:4147--

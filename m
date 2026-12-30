Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620703;
	b=Z2BkZfLjeUheK+2Fxgqn4xgcW2bN4A1j6GMejrzxfbVTkOJV9lxr0myoPSlekL4WyQfB
	 XYginLHWQwMV0CIvvRAaTzPS5I/vjaZgpvaPAbVjEaBbvmmP+sRHyWo27EcRR7B2j+mnU
	 FMmMUtMcXhNIP6yQRVKBAF0h+flxp8ZdQG6tVHAZbCFBbOE+eLnjQX2KULsQDTudJ4POg
	 OxHHpgUopFKelBs4/uwKfebLX3vV3Mob58F+rF+Kfx+53eIpglz/PhcqQftiSg5urrAZr
	 qwkmeCsELXJiugAXBU/Oa6YS4qkw72xfjLbI0HIUdI/AFWt1h/yAvtVf04VZyGG+0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620703;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0uy5ZMTSfGjmspJ5CCnjWgGEto3RjeACLk62KdJ4nIQ=;
	b=pMMGr9GFs7RIKHtD54XP0QEnjXMJ4n5Y75yddW0XByaJTAzI8CVTOjTfDEIVY8UXvjoK
	 QAxPSI0m9Jt3AIWpPp23KudtTi8Ks15/ZWllN1IsuWEgctJLkTq4jsXWvLm6ZF8M962Mn
	 YptrjclWqHrT0eL9R5mp29vhWiDXS+OeOVCJi+kyPZBOqtCPVEp8wg3zth/oCl1ndsBhJ
	 7SCcKbqgh1WWEqEH8myv/D5RU2q11O9fHDNgwlQhlMdToxIt9GTtHBPQqx7JjHCb/D1j/
	 dwVB+Dr9XgY9gCb/9yKAjJZWr1G+nTXiI2+ANpGs6B0zyMzwxP8Dc6ytBTtJJcFNU+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3HHHnFxf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="4yJ38/sN";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79186606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 08:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79186606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3HHHnFxf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4yJ38/sN
Date: Wed, 30 Dec 2026 09:51:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798620700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0uy5ZMTSfGjmspJ5CCnjWgGEto3RjeACLk62KdJ4nIQ=;
	b=3HHHnFxfXUmxhEg34r9es0sZy+Z8dXA50EzaE7dibwaj6e85hcqhsLqOwmHVcXSd9SKs5B
	WYw7DvsJ0eczUCHIADkYIl1xdRQzInRs27Vd9m1CiuFYhbJKNyXa0IAes5AjRC/qDoJdRS
	Rp3jqqxYUvTP7uj9PbJPyyOtEy59qjBD7FQ6fxk7vPCZGJBFfb9u0OhWudvPoVKTzAwiXp
	7r2H+0CwWLN9UZKABxveN8vKv8FHk0knIq2ajyHnpw+AcHfY4u3y3X2YpWLnVUyFJL9mlQ
	vqTFvH2F+lWx6AA16MTy0E45JCsl9mgZB1koVh+hi4uUXImPyLlMQqQILn3rTQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798620700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0uy5ZMTSfGjmspJ5CCnjWgGEto3RjeACLk62KdJ4nIQ=;
	b=4yJ38/sNnF5wMQj7qwULv9FJT2oJrxYJ+zr82YrzEvR8XgTquGbKUVfMmns4nN8/BcYBgQ
	3VnoYLkzvNa3P2Bw==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
 kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock
 is held but lacks __must_hold(&tk_core.lock) or
 __must_hold_shared(&tk_core.lock) (fwd)
Message-ID: <20261230094220-63bde7d6-ae10-4016-91c3-9f8a3ca3128b@linutronix.de>
References: <629565ff-f38f-4ee6-6f45-672b3519ba30@inria.fr>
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
In-Reply-To: <629565ff-f38f-4ee6-6f45-672b3519ba30@inria.fr>

On Mon, Dec 28, 2026 at 05:34:23PM +0100, Julia Lawall wrote:
> Using __must_hold allows clang to check callers.

Thanks.

In my opinion it would make sense to limit this warning to subsystems
which are already using context analysis (annotations).
If the annotations are not checked, they might be wrong or incomplete
and require fixes down the line.


Thomas

> ---------- Forwarded message ----------
> Date: Mon, 28 Dec 2026 17:26:58 +0100
> From: kernel test robot <lkp@intel.com>
> To: oe-kbuild@lists.linux.dev
> Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> Subject: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
>     kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock
>     is held but lacks __must_hold(&tk_core.lock) or
>     __must_hold_shared(&tk_core.lock)
> 
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> TO: "Thomas Weiﬂschuh" <thomas.weissschuh@linutronix.de>
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/timekeeping-tz-update
> head:   988002a84c0d63512b59f5e4c7fdac60c8fe8eee
> commit: 0554825219191f0690ef3cbe8bac7f6d20326c1e [3/8] time: Synchronize the settimeofday() timezone update
> :::::: branch date: 10 hours ago
> :::::: commit date: 10 hours ago
> config: sparc-randconfig-r2108-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228172228.VdzzTpMf-lkp@intel.com/config)
> compiler: sparc-linux-gcc (GCC) 16.2.0
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> | Closes: https://lore.kernel.org/r/20261228172228.VdzzTpMf-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
> >> kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
> >> kernel/time/timekeeping.c:1943:1-20: timekeeping_warp_clock() asserts &tk_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
>    kernel/time/timekeeping.c:763:1-20: tk_update_leap_state_all() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
>    kernel/time/timekeeping.c:842:1-20: timekeeping_restore_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
>    kernel/time/timekeeping.c:850:1-20: timekeeping_update_from_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)

(...)

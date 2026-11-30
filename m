Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048476;
	b=cVXZnjMb69udujvsPTSJciSofygfr25PaLcW0/FSgcgHzgs6K1TQ/57W71Ndx6zceiRD
	 UGf7rQF3sqYGp/1lqsQXiWuZZxVj/hZKSVgK/QKvUjg8ej1ls//b+IMhxIVoSsUc3eLW5
	 Wsfoffa0HCu2FHCo/VEmpWcNOI1bnfwk0m+Je3Yz9f9x5AiigBKbqJdtHO+7vnSYt21nS
	 c/ldavQK7Dn2nQlNbnf4diLNvPeufLeUVxg25rEmo/yqJEU2x1vNcIFSGS05NC6Kw/sM7
	 OC+nwPCYBnSRLRavL4Ifi0kgCu4Adr3pNJguKpG73VAA7uSXb5nRs9KBkXDipgt5DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Infomaniak-Routing;
	bh=yZYJurqoFQdkCTAC80RQqXiXfO6u4Mbzgb/G3z+v0vA=;
	b=YfroMgRQ5ZlmNmpZB1L1f5D9xIwbR6NItnuGwwJ/EDA9n4nr4SJENlKaMUtW/WPJ6NpM
	 mvdVQAjJVI9+2nw4ko90gxQIE2ujgL1iSrHOxLmsAZl9iTpfloIQZPr9ZwezeIuAgTuhE
	 niXj0sNa8wBReFFl6yjakcgsH1hsgkBgb0V3LuxnLKwqS5b1ExLsCm01LI77CEbzZdUsc
	 plP0pIp/e6f2mNiq1f3AHXhhHK3Q1wDgsimn3leB1XDr/1KjeEaTua2+gfWAlcIbW3hd7
	 zkYqSwVoakdfdFtXmBVkNRt1sRE2r3y1yM2j0DS91b6dB/s+RH0I7rQJpXAZqMFh7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=RUuEyyI9;
	arc=none smtp.remote-ip=83.166.143.172
Received: from smtp-8fac.mail.infomaniak.ch (smtp-8fac.mail.infomaniak.ch [83.166.143.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E602606A32D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 14:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E602606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=RUuEyyI9
Received: from smtp-3-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246b])
	by smtp-3-3000 (Postfix) with ESMTPS id 4jdR5Y4hBTzC2s;
	Mon, 30 Nov 2026 15:21:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796048465;
	bh=yZYJurqoFQdkCTAC80RQqXiXfO6u4Mbzgb/G3z+v0vA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RUuEyyI9qBDm2I8NSLJiOCJs4nWALKg13kaN9Q4/bqeIckLPsMS3pKRayX/dCnoGe
	 if6twc5N9uc3GiTeRsnipf9tWShGRQRm6LV/w1nNceLlOPOm0iXq+76g/wXeGxqmJS
	 n+//dhU/8P3EnC1Ohw+azNACdyc1bifFszWxSxAs=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jdR5X22Hjzwg0;
	Mon, 30 Nov 2026 15:21:04 +0100 (CET)
Date: Mon, 30 Nov 2026 15:21:03 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Oleg Nesterov <oleg@redhat.com>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>
Subject: Re: [mic:next 1/1] security/landlock/tsync.c:492:9: sparse: sparse:
 incorrect type in argument 1 (different address spaces)
Message-ID: <20261130.upohYoh1beho@digikod.net>
References: <20261123155122.GQ2URc4f-lkp@intel.com>
 <awRnF6f4t3PYJIHi@redhat.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <awRnF6f4t3PYJIHi@redhat.com>
X-Infomaniak-Routing: alpha

On Mon, Nov 23, 2026 at 05:17:27PM +0100, Oleg Nesterov wrote:
> On 11/23, kernel test robot wrote:
> >
> > sparse warnings: (new ones prefixed by >>)
> > >> security/landlock/tsync.c:492:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *_T @@     got struct spinlock [noderef] __rcu * @@
> 
> do we still care about the sparse warnings?

It's indeed a false positive, but I'll send a v2 to mute this warning.

> 
> As for this one, we have a lot of ->sighand users which do not use rcu_dereference(),
> so I think we don't care.
> 
> Oleg.
> 

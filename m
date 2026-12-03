Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292311;
	b=WmsyT2pNiWA6PtW9gswBkh5TEZtwy9+MzDVeEonKUMk+HRmq/7jdZr5VhcGcnb+L+Xkx
	 jF6kr10nxzhnqRvWbakAEmgx3hdQ3eQu9rXLxcDuVgaf4MfqCgLPaPgSBUzCVCqXPH23J
	 zZcDidRbcepCSGfrd69cs2F8/oyVZcGXUcJTv2Ei9w5a0zcZnM56I7BD9KydGK5NiMkGe
	 //mKPRh+Gdw7uxxhDMmBVPIRxiJTSbw+XYQWIYm8nlYSDmzBptr4vw9GSULlOQ2sqdxcK
	 lzNntfVGkyxpvKrzcXos4uky5PTQj37uUS4D6dOMewlHXNlV1wPMMjb9L55MPsKdEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292311;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uUPm8LsU5oriLiXF2WH74mwEUcPvJH3ZoDRrje5puJE=;
	b=uNSaD3d2LSd3G6NAGPC/QaF0XTw8GzO5Jm/Xi7iaQ7Xl9O3lXWqsk0WnHTH+ka7K3gmo
	 PhfsgEOXxV83G90qxuC906LkAkVcq+0GpOcBMZS+hJE8gZLJVambdE5DcnD1OENJHiloW
	 LBIRcXDD7iLXuCUUFyCW1V3nXGnkzhB/HUyMsVoEp4y7nVBcxajQKVOyp8+ZoKH8VW2BC
	 pQQbz7+7C06aLT3iWk2xfwmABU8VQesWUUfWNAwEN1a+tEPw7EuikbmfvDA7LseJa/Hmz
	 8lfFvIngFzieSsCuJ4VJwpOdCajZmRlpDM0YEn1K0VwsFWasUgTyrWiFB2JYhPBI6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW9KPo6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 38825606A32D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 10:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW9KPo6h
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5CC4D1F00893;
	Thu,  3 Dec 2026 10:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292310;
	bh=uUPm8LsU5oriLiXF2WH74mwEUcPvJH3ZoDRrje5puJE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fW9KPo6hyRQ7Uql9oc7sN4yeQtkAvGRMqy9vNSKxsa0HxK9ui7Ev0Q/7ZBzT60cwG
	 32VoiMRri7l/vtc9Rv8ChZnUAojv53rYJGYgyxenHe52pn1C+uZsVPUQ+NLOOKtipE
	 BrgZBeizepwR0Ebb7V/6c+G5CetfTLXoWJLl3FdVFDZ5cxLWstFoFsriFaL511Fqto
	 Z8UnYwfUYJNYObysHdk+oLFtnbHtKuVw7tIzfgtLAmzoIstNNQe8+WBwArLpJs1aj7
	 jC+PKT6pqS1eY5f6rkHrzVBwhK/m5PhI7N0X3xeVdj5kQCkbdPPXrJRKNEWeSmlX3/
	 XgdbUi47DOODg==
Date: Thu, 3 Dec 2026 11:04:25 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
Cc: oe-kbuild-all@lists.linux.dev, kernel test robot <lkp@intel.com>
Subject: Re: [nsc-kbuild:kbuild-next-unstable 12/18]
 include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.h: No
 such file or directory
Message-ID: <axE-qTXkPIYtaaZ4@levanger>
References: <20261203150145.0zsgspfg-lkp@intel.com>
 <axEgJjNnGJtL5FKU@monoceros>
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
In-Reply-To: <axEgJjNnGJtL5FKU@monoceros>

On Thu, Dec 03, 2026 at 08:55:45AM +0100, Uwe Kleine-König (The Capable Hub) wrote:
> Hey Nicolas,
> 
> On Thu, Dec 03, 2026 at 03:06:03PM +0800, kernel test robot wrote:
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/nsc/kbuild.git kbuild-next-unstable
> > head:   73d83cea1b6a47fb34128393b074d9a703c4b17f
> > commit: cdfdbc11552b99dbc5c45c55f62a76527ffcc73d [12/18] Move struct cpu_feature to <linux/cpufeature.h>
> > config: mips-allyesconfig (https://download.01.org/0day-ci/archive/20261203/20261203150145.0zsgspfg-lkp@intel.com/config)
> > compiler: mips-linux-gcc (GCC) 16.2.0
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203150145.0zsgspfg-lkp@intel.com/reproduce)
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261203150145.0zsgspfg-lkp@intel.com/
> > 
> > All errors (new ones prefixed by >>):
> > 
> >    In file included from include/linux/mmzone.h:20,
> >                     from include/linux/gfp.h:7,
> >                     from include/linux/xarray.h:16,
> >                     from include/linux/list_lru.h:14,
> >                     from include/linux/fs/super_types.h:7,
> >                     from include/linux/fs/super.h:5,
> >                     from include/linux/fs.h:5,
> >                     from arch/mips/include/asm/elf.h:12,
> >                     from arch/mips/include/asm/cpufeature.h:11,
> >                     from include/linux/cpufeature.h:30,
> >                     from scripts/mod/devicetable-offsets.c:3:
> > >> include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.h: No such file or directory
> >        6 | #include <generated/bounds.h>
> >          |          ^~~~~~~~~~~~~~~~~~~~
> >    compilation terminated.
> >    make[3]: *** [scripts/Makefile.build:185: scripts/mod/devicetable-offsets.s] Error 1
> >    make[3]: Target 'scripts/mod/' not remade because of errors.
> >    make[2]: *** [Makefile:1416: prepare0] Error 2
> >    make[2]: Target 'prepare' not remade because of errors.
> >    make[1]: *** [Makefile:248: __sub-make] Error 2
> >    make[1]: Target 'prepare' not remade because of errors.
> >    make: *** [Makefile:248: __sub-make] Error 2
> >    make: Target 'prepare' not remade because of errors.
> 
> I didn't look closely but I thought this was fixed by reordering the
> needed fixes before my patch. Is there still something to do?

No, I am sorry.  kernel test robot built my private branch [1].  I
wasn't aware that it builds any kind of branches it finds on
git.kernel.org _and_ missed to update it synchronously to the official
kbuild tree branch.

So, no, there is nothing to do.  Please ignore the report, I'll remove
or update the branch.

Kind regards,
Nicolas


[1]: https://git.kernel.org/pub/scm/linux/kernel/git/nsc/kbuild.git kbuild-next-unstable

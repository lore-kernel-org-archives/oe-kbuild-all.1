Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284550;
	b=cSptP/mLv/l9YQfcoYLPI7jmcAKyEmjfIWrreDoY7mYPUiKdJZbKevetz5mAY89WtrtD
	 Du2zaZrJbsEKrEcbOFZyMJZEOQSW7t1FRAXWli/o0e22iWOzazH6TaP2vFS26+9fBT9tl
	 UR+5VrxUfASkaIT941jMbSw66bteak8aOTSW35uXOUe6LSN94IsuKJ2i9LMq6uB/azhNd
	 iMI4nVCKIRGwTrhF/Tf/qlxSdCJiOuYvib+jpgc/BDe14IUQ+1gqceXuj2YjOhaE8kC07
	 0oWSBynUYSCR36bYwpvYoewy94outAQvqLmqJO4a1uu5mFAD7eu4S/y5yrH+/hesDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=46uZ9eqhfFtHViztGsjg33fYDD5LIF15AbEgfHdglvA=;
	b=VPkXUV0VpiuJPdcXDXWhbGSP2HjiknYgB1UJAxR7ho2N37XVvJCItHljVHoIf0sNhWeC
	 heCpuCNCdoyi40X8usJKVOmR+M+sUuDjHOsOINJUxBwfBItatkqZ+vlaWOlfi4zAHhZAC
	 kCvDbEYwz1DgiyCNCIGcWyGCDB2z1YSVzZI/gL65XeNr1m4s8gyaUcXfeuftA9u3y3K1u
	 f0RbZF0/HCdtf4jq/JspwbceRWz/wWTcxZgw7eMIL2LyiPhhL4tgVQACLNPRZHqox8Ieo
	 TGK7P4aNgLsf5xDQADYfjXoCEezsmZ/P++TaQqZY4vdKxO6lXL/CktCk5E51lGEtYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j4lRH2Yr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DD6606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86DD6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j4lRH2Yr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so142953985e9.3
        for <oe-kbuild-all@lists.linux.dev>; Wed, 02 Dec 2026 23:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796284548; x=1796889348; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46uZ9eqhfFtHViztGsjg33fYDD5LIF15AbEgfHdglvA=;
        b=j4lRH2YrQA1JSP4x1hSQmldJHlrAro8JuAxOKpXkqQQ6u47K7PJeBGGX1K0Kf1XMg3
         zfuM+gv47erR9IC2pvciNk0gbhW+aDSU3glCFzFbUaRNxKReB9hq9m8KgkqQ314cTSn1
         0HF//hCnFHY9Uztv20iQh//KtP3JVCRggYltPkPNR4+UA2ziB/4ykHPfbBjwsN9je0cF
         yj8csyfxLUVTTUnA6B4kzaSCufmGJlqkEJcmZCbRXlpkaZtskNMaR/UUJ67y34heQN8a
         36etZgf4BadsOhox00gTx4axnEpzYQ5wMPzhs0KSfL+MOPto1cCZxHsiOgM81UmuLFuA
         n04w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284548; x=1796889348;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46uZ9eqhfFtHViztGsjg33fYDD5LIF15AbEgfHdglvA=;
        b=IX6dxeApS1Uj1D/07CA2klY9AM0R5DsP/NwoHTBIXREsxjF+ZVgWXAZRT6+K9bKED7
         bYNi3Lu7BPS64ZpQU6ebacpJpr3UYl6Q5EwnM67dH6ffqnTIuMfGcoYmQ5yTz0jpM//1
         o4BLGT403DyJGTNSfw5JNvHYcPaC1adWrQ4h6DkLdEseGFfL/zKmBdpH4uj2ESBjOPgn
         gaJ0LxcJlcuCse+dCWwGA6wW8mmQBw/6rmTC0OmXy3rpa3Nry9clklFKkmtba0HIEq1Z
         3bV6lWai0eGpbTjOAMbQDsB3V93uJbDWFAsqr0EgHUB/aoovGRcgWHeQd35DPCO5EaB4
         52tQ==
X-Gm-Message-State: APuU4Z+Lcj5hgFexGnrkHoZ4vPcdERqySOu39IR5YkvroeAqSNLI0xTo
	5fiJwLNP62rrfVYQXLbJ+Q2pPLcEeyecG43nm8Von5r4LueN3/g7t/l3WcPqRRhaeu6wpU2/k4N
	umY5x8ZY=
X-Gm-Gg: AZFdTZdoJuKSiTMGQkL4gxMFLVMIa3rqwDPVPbBGmLKXiIwA6fHaLoYvA678/rE95L+
	D/zyEuyyQPih6ZL6XJIwe7BylbhRAWCmFkox0LNxAXuVDKKf5N9Gt2LleixeRhyKVYJHG4osr0s
	mPDV2zJH71OPEgo+hHfkIE3ukGhVsS/1z4zzGUcJyjXnYnmrt3yuCRHeWTUHgu3KqIvjVqRxOqq
	JL1olVkwo+j0XWEma+bhgkJfeO2/6mRWO8v+kgzqCNA5eD1RZstImpibtikbSbZ78B4QwsQxorL
	cY60mswvCVS2DqUh+a7AvJkN8H7aQ5TX8wyp5rWK7LEBB3u5CjCzXgBNtBj48o7yMIS5C2uhrUb
	K+gIXTNaN5wdJKAhXGfHzrStDfoKlonnwoij4L/V5yeymD0P7mLgoAZLpzMMFDiEELByNh1efJ5
	bidkfTw2ilc4pjFeIc9+p9LQsj1n6JUZ8QUPt17KEfKiXT3ch20LT9B15gjcVtqy5ZTgDGI8HvO
	lp8mGZ3FXKs9DjRX3MkCURNN/b0xZAV6tijv1K2V0CUVIWr54NFHw4msSdJRtM2HcdM+19QX2N+
	QnYWdg7dFFjKs8fnfGyV4l5utqPUj2bN9AfFOVfv3pwHPqRYdi3CZDk=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr65137215e9.22.1796284547895;
        Wed, 02 Dec 2026 23:55:47 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00daf7fsm56266795e9.13.2026.12.02.23.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:55:47 -0800 (PST)
Date: Thu, 3 Dec 2026 08:55:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: Nicolas Schier <nsc@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, kernel test robot <lkp@intel.com>
Subject: Re: [nsc-kbuild:kbuild-next-unstable 12/18]
 include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.h: No
 such file or directory
Message-ID: <axEgJjNnGJtL5FKU@monoceros>
References: <20261203150145.0zsgspfg-lkp@intel.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="reckrzqlocerhaub"
Content-Disposition: inline
In-Reply-To: <20261203150145.0zsgspfg-lkp@intel.com>


--reckrzqlocerhaub
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [nsc-kbuild:kbuild-next-unstable 12/18]
 include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.h: No
 such file or directory
MIME-Version: 1.0

Hey Nicolas,

On Thu, Dec 03, 2026 at 03:06:03PM +0800, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/nsc/kbuild.git kb=
uild-next-unstable
> head:   73d83cea1b6a47fb34128393b074d9a703c4b17f
> commit: cdfdbc11552b99dbc5c45c55f62a76527ffcc73d [12/18] Move struct cpu_=
feature to <linux/cpufeature.h>
> config: mips-allyesconfig (https://download.01.org/0day-ci/archive/202612=
03/20261203150145.0zsgspfg-lkp@intel.com/config)
> compiler: mips-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261203/20261203150145.0zsgspfg-lkp@intel.com/reproduce)
>=20
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203150145.0zsgspfg-l=
kp@intel.com/
>=20
> All errors (new ones prefixed by >>):
>=20
>    In file included from include/linux/mmzone.h:20,
>                     from include/linux/gfp.h:7,
>                     from include/linux/xarray.h:16,
>                     from include/linux/list_lru.h:14,
>                     from include/linux/fs/super_types.h:7,
>                     from include/linux/fs/super.h:5,
>                     from include/linux/fs.h:5,
>                     from arch/mips/include/asm/elf.h:12,
>                     from arch/mips/include/asm/cpufeature.h:11,
>                     from include/linux/cpufeature.h:30,
>                     from scripts/mod/devicetable-offsets.c:3:
> >> include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.=
h: No such file or directory
>        6 | #include <generated/bounds.h>
>          |          ^~~~~~~~~~~~~~~~~~~~
>    compilation terminated.
>    make[3]: *** [scripts/Makefile.build:185: scripts/mod/devicetable-offs=
ets.s] Error 1
>    make[3]: Target 'scripts/mod/' not remade because of errors.
>    make[2]: *** [Makefile:1416: prepare0] Error 2
>    make[2]: Target 'prepare' not remade because of errors.
>    make[1]: *** [Makefile:248: __sub-make] Error 2
>    make[1]: Target 'prepare' not remade because of errors.
>    make: *** [Makefile:248: __sub-make] Error 2
>    make: Target 'prepare' not remade because of errors.

I didn't look closely but I thought this was fixed by reordering the
needed fixes before my patch. Is there still something to do?

Best regards
Uwe

--reckrzqlocerhaub
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRIH4ACgkQj4D7WH0S
/k7J8Qf7BXcxZg+kiCJWjg06jjRlAIN/AICn3TPBl6DlVlQoZCm2oPqmKsJrrn1G
BQWzIT+DYdDdKJA3orzFIOyqMLZb26qSxihpIU+OxLCkuEo+ZLcFaxXt1y7o9ehJ
JworczGNli9IItcoDtV3EFaUggDDgjmR4+1yUS/7sPBypgdwfQcvWWZDjWwHAHPd
bGJ5bbK1wIgudorKRymchGp27jleWU21TEw2k58nR497ajkBR2NFfCmnX48EVyu6
mHZz0D6R8wfL3Elkp5GKS201k/9K5jsebe0lowUy4FItICTyvVJ039I7ZFBwEdpu
eY6czt1tWywuIxPNnJoyTihulvSdNA==
=kUN1
-----END PGP SIGNATURE-----

--reckrzqlocerhaub--

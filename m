Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833794;
	b=M9m3gwrlOEu5AKJbQyobJ1wzDS414NiNr+LTvtBmEisrm+MJiuR4R+ByvI0OnSPb6wqs
	 gUA35B2cq6jwbte0HVTcjRTDzofd9juYz7Q20ugnWeXI+Fc44f1800RMZmO4a9FDqfQcd
	 H6Yo4iRzyjNKUtd6o+E0gHNYJkEC+pg+tLaBHON7bFi+VNZyd21lm8eVAvplql+Oz8/yK
	 HZXg8+rVrzlXXhN4Kq5BXiXomvx123C6mwjCumiNRatkpOa0rn2YQHuF7PWaSuymq86r2
	 WiDftdMj0DqGce0VtYrilZlUW6sRkAfaHaWy6bX7/wynf/BzyZhllUxqqHgRjj3Fv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=6HcPIAdLIeEVSU8+Hw6O02+J1Em5IH24I1zE8FLT72Y=;
	b=Qr9ZuF4YRx+GJl5en+fh7JwTfP0m7MH9mxBu4+7ZCwcK5EqNk8PAB+vV0KOZW3Ly4A0v
	 IZnBN7eFzUHL/hjctQZOgT6ysTzfHMkMlVv80aQgiyMVykAmlcmRLTEvMF5MXiew6fye+
	 2HFCZeSm8aKS7GUEEgb4R9oEjM5K2G6Y1QRutr3/IcY1ER+61J9lstwkRsGbAdU3ua5Be
	 Zc9GB9FZJIU0R1V3cuvA4CnzJnvpEakO459E/dOTxCCYxEaJsQSOtGrZQ0WhswIvcqSSR
	 Oi5ddOu2OJ4isOEjLRvgNvC2pb8eyhmgHQg08ayjTeVMUO42+qZn0uOfoBsBhAwPXdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUXcciKy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50218606A688
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 20:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50218606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUXcciKy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so3189851f8f.0
        for <oe-kbuild-all@lists.linux.dev>; Fri, 01 Jan 2027 12:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798833793; x=1799438593; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HcPIAdLIeEVSU8+Hw6O02+J1Em5IH24I1zE8FLT72Y=;
        b=nUXcciKyn/lWmKUMrpo0LD/1DEGBAHbCymycxTgxey+Uq3B4Icuvzrtd69foHbhGen
         xf9qbsCjSs6fUJ0wBXmLHkwFLdEOudrIyS+4lfsszYL7rWEkDByBUiITABmCh+K6aZYj
         XgI55fGflWXoM5X8/lr8u/GD7tpClpgXw50XtcN4PLLqwjInAymZec6lHWeaR6NV2vfH
         nTulgq7NL0dM14UCgaADOfYYUcNp9Bq945XbOFIItYzzK5dKW2Ri8bLGodv6QayfE+SM
         1Hl+JTECf1/0hrqIrzTuk1GJPUEPmgcsAZI6gax/L6Cg3kJ1AE1QOKySfzeeiYDCnSFD
         HaBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833793; x=1799438593;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6HcPIAdLIeEVSU8+Hw6O02+J1Em5IH24I1zE8FLT72Y=;
        b=Yx3fvnuKz7zmtxipumFn4TVosxarTD67giqP4/CrPAVFE1JbG6ff4YjcnSDxVhaneA
         UMedTQlxLppJ3Q8/Mpb4yuy3qnh1dZuUskL0qx2MdeHofokVDqPPgiADexJMZKXXdJSI
         YkFDpw6h+uNjtZ4Dqgn07kektX1CuyGYvsIMF0YNngRqpxHC/5sVykp2LWrsAal8Yh0i
         w8jVB4StL09Wm4uMGvI2HvLDa6RNp0q4M1hNJPH8aNu1KTZX9/XObJuoidmyqTprpmHt
         3bYlwmKQqN5S15iIIn4b48STVBEoMblyJ/zuDpsX++NF0CEtoWjNFGfz6Pm7HL6RvKS3
         wP2A==
X-Gm-Message-State: AB4q+uEsaEaBrAJw6XCOO4CH3dcR8GPkHxdpIw0e8XYe6t0hmFVccRGO
	ZnNPd0IyrGI4+BPkIPuzacTM6slMPkY7442E1iABZg7ll6tO0Sqncg7T
X-Gm-Gg: AZFdTZelCy2KdhRG5W/VzTX56DmJQI/z7F32ohNrXGkV85LkZ80lEgh75MNEIhc9MsV
	sV5h82QsFrgAsZl2eWxW+FL+AVcMWjhqdhnLa7xJ7nVhzesIsjpO4NbvYftU18S0k8fjOCm/RMa
	v8fNd+1iUwbBfakTKMAuZjY0ghHN5TN3UJ7Zyu0bQhcoBTgB1WZZkULqU2D59u2zRVcuwWpYrOK
	ifZvE0JLTNv2RaMmgV8JhfiGqFizU/6ChbsrlqPA1UBscai4c4BhPCsZGbRyLeZ073/q+rPk1Mk
	HK8Hj/sxj0Z8ldabn7iT8WZ3usY7mkvz6eBtdJrV9+EwOjoMSQMvAWsLbR9k2TgFMomeV0geuWP
	eQEmXUo97c232oGBE5d6Gocyp+0sCVVi6Pf19QUUVU57gff35SWpk6ZUQ8PbyQXZWFZrj34lJBf
	xIR4DgX6adBA9aLGTP0wE2Uutq957KSjLaCck9Tfw3G08iNT9KK43yWmwggU7Xmz6dJ+xklt7UX
	ALrXuQn2a6624cY6t2Lmum4Lfgb9StoGfGg+ydz/HoN/b6uaSDQ/W801AgjtXzMUu+j74kxSgu7
	fvDuSBsPIhbtghNkPGAgRmGzsOgYZ+B3HP96/ynaAqxAJvqKhOzJ6FBRdQAUeA==
X-Received: by 2002:a5d:6f09:0:b0:4f1:3775:15f5 with SMTP id ffacd0b85a97d-4f137751901mr49210894f8f.47.1798833792469;
        Fri, 01 Jan 2027 12:03:12 -0800 (PST)
Received: from strix.localnet ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm83385503f8f.9.2027.01.01.12.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:11 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: oe-kbuild-all@lists.linux.dev
Subject:
 Re: [stefandoesinger-zx297520:dlink 113/150]
 drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops: .read()
 and .write() have stream semantic;
 safe to change nonseekable_open -> stream_open. (fwd)
Date: Fri, 01 Jan 2027 23:02:39 +0300
Message-ID: <OTmDGbIPRXetE_V-gIFcbA@gmail.com>
In-Reply-To: <d6fb4b9-f683-5782-f0b7-cb653bcccff1@inria.fr>
References: <d6fb4b9-f683-5782-f0b7-cb653bcccff1@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartCA3lcjasTmaPo9z-R8MZqw";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartCA3lcjasTmaPo9z-R8MZqw
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: oe-kbuild-all@lists.linux.dev
Date: Fri, 01 Jan 2027 23:02:39 +0300
Message-ID: <OTmDGbIPRXetE_V-gIFcbA@gmail.com>
In-Reply-To: <d6fb4b9-f683-5782-f0b7-cb653bcccff1@inria.fr>
References: <d6fb4b9-f683-5782-f0b7-cb653bcccff1@inria.fr>
MIME-Version: 1.0

Hi Julia,

I thought these E-mails are only sent to me. The branch in question is my=20
tinkering branch, most of what is in there is far far away from upstream-ab=
le.

Is there a way I can opt in/out of of the automated review of some of those=
=20
branches, or is the better way to have a separate git repository?

Stefan

Am Mittwoch, 30. Dezember 2026, 13:32:55 Ostafrikanische Zeit schrieb Julia=
=20
Lawall:
> Forwarding in case it's useful.  I don't know the issues involved.
>=20
> julia
>=20
> ---------- Forwarded message ----------
> Date: Wed, 30 Dec 2026 11:22:00 +0100
> From: kernel test robot <lkp@intel.com>
> To: oe-kbuild@lists.linux.dev
> Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> Subject: [stefandoesinger-zx297520:dlink 113/150]
>     drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops:
>     .read() and .write() have stream semantic; safe to change
> nonseekable_open -> stream_open.
>=20
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> TO: "Stefan D=C3=B6singer" <stefandoesinger@gmail.com>
>=20
> tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
> head:   425b4e73e8e091251c49e475d54264206744e624
> commit: f88db17ce93d59c3ab61440192fc27a9657f5edf [113/150] start usim dri=
ver
> :::::: branch date: 2 hours ago
> :::::: commit date: 17 hours ago
>=20
> config: csky-randconfig-r2104-20261230
> (https://download.01.org/0day-ci/archive/20261230/20261230111850.h2NiYQZw=
=2Dl
> kp@intel.com/config) compiler: csky-linux-gcc (GCC) 16.2.0
>=20
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion
> of the same patch/commit), kindly add following tags
>=20
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> | Closes: https://lore.kernel.org/r/20261230111850.h2NiYQZw-lkp@intel.com/
>=20
> cocci warnings: (new ones prefixed by >>)
>=20
> >> drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops:
> >> .read() and .write() have stream semantic; safe to change
> >> nonseekable_open -> stream_open.
> vim +394 drivers/misc/cardreader/infineon_usim.c
>=20
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  384
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  385  static int usim_ope=
n(struct
> inode *inode, struct file *file) f88db17ce93d59c Stefan D=C3=B6singer 202=
6-08-30
>  386  {
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  387  	struct miscdevice =
*miscdev
> =3D file->private_data; f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  =
388=20
> 	struct usim_drv *usim; f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30 =
=20
389
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  390  	usim =3D
> container_of(miscdev, struct usim_drv, miscdev); f88db17ce93d59c Stefan
> D=C3=B6singer 2026-08-30  391  	file->private_data =3D usim; f88db17ce93d=
59c
> Stefan D=C3=B6singer 2026-08-30  392  	dev_dbg(usim->dev, "Hello usim=20
open\n");
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  393
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30 @394  	return
> nonseekable_open(inode, file); f88db17ce93d59c Stefan D=C3=B6singer 2026-=
08-30=20
> 395  }
> f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  396
>=20
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki


--nextPartCA3lcjasTmaPo9z-R8MZqw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAms4Bl8bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiQqAP/id3q+JoW45MFw+8yO5L
Ku7AZLD96jRKSu3n/eYrvGeUBHC4n/Wa6egVgVuqjafw5G2vispCBqN+C8WNtRQV
xqEV3GYU96ddHXN0kSQj30Wc1LwZ8QBgjoegrGt378snrydfxfd/FFdmuAAhJnzI
9adwsJVByVW82V22I0d2km3axaCCvl3lvxG40G1QGd3S9uamBRL66HWwb7GCr970
YHd2dHymrg0KcxVISoDQ2BnF7EM9d0kH3bf4H6SxscK2HFN54dcQLWb3nfvsCAC6
14Z6nIHggXvXY3QoDZHAh0PJUtpcEBcJ1NEml8VtITwvKkFQjNYjoezUoyiCtg7z
9zyu2Z/TjxYMkmzJYdl+xfonkI7/SMbphcXTrUI0CrcwBTLMCYcJkRAmtzNPH4oh
TY97JkDuygyv9Q9MRDMftC0F5FDmKIizoDVkregUK+DCgyR+DWp5+VnCJaDUtdQ9
PYgZac/eoAXxWhjjvAaPYYNpOlmkIrKzO/64PnDQsyPDQ8HuI1mpt/akbfAQ/rlw
rUBF++zToZG50FDq81jOwVWzzN8WV/L5BCWEcI99UR6Cszu8/NcraDJp8J1Cf/3D
Llqeq3AI8HNwNOI+CacJ3AQH0wkpXz7+Qp4FqMyVCMxZxXhZvCWxaySH4+X+9f27
vr2tDd7rPpJ48BAgXnqimmKs
=gLqA
-----END PGP SIGNATURE-----

--nextPartCA3lcjasTmaPo9z-R8MZqw--




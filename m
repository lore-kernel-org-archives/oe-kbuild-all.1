Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593567;
	b=inwAtzWnFsHPtFu0+lY2RvpJ3ME/a8Z04EqExgUe3kgr6nlZ9eApv7QmTKZxn/63PqQ7
	 ISIDFtMEyCR/bLU1Th9AbOXt0TTH82RjMZYH0sAQEE4uCk/EJLxPTTgC8J7Vtfk7wpsjP
	 g5EDKgYEGcCHupqZDLbhs9l2fUfda4yOdAvZfab9n5vQcptJPIK9CftV1ym0ZTOdaFOG5
	 yKyESTVbwaAtkmH3HToYnHHUN2af7fETJgfzWqjBUfIAWNWN2nVBc6nPD7k4d7LQpRRSL
	 An8roI2TvxsohcXykcY23hR0CXby6wJl0dQz4eWT9DoTJqwUNkKxo0y+7rJASH19bvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
	b=jaUDMdYQpfC1t/ZqZ8CNVXnGwPzMaqMem27+YK+nul84obLgSgREpM4aL3C0x70x9j/Z
	 h7EJ8goylCCVzxxhg+IF6JA7fJAn++G02x5S90j95Ps2wBtEoMfkWJ0mdY1MfP5z12MyU
	 GAcaCt9V0Ip9Evo0UTcPj1TqQD1ZTHF/CzoIAWbXYdsJsxLuNBxAeRp4ZB0NhAuVSsGEg
	 +w/V3ps0NkGjotCVzunUb97v1v0BnM+OzGVvNp4d3yl/YItmMOqiy6vtIk5xR6/yGbDmO
	 VDiSqxFxCrSku/Wnjce7CP86VHFv7iyKAd3HBIzrbUHy+7zsFgikKTrs9DnX0INr1eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNeZwnqw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B900606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 21:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B900606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNeZwnqw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4515469eec.0
        for <oe-kbuild-all@lists.linux.dev>; Sun, 06 Dec 2026 13:46:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796593566; cv=none;
        d=google.com; s=arc-20260327;
        b=ao6pMllm0H9oxavIOyZLu29jnoJKZNb3DzWaDJei9aeBYqbvZc7q3/ijfxIOvXSwvD
         8DZNKQ4Etygkrk1xrgX1Cu4zoIUPwWCsg5BPWAFo1FPsG0gb90o+3Rs/Qy3xnCEh1Aa/
         2iN4VBF2BmHhzdBGoUImfIiNUoRqlZiCqvqAfYt9p8deyb2CKhVewXBk5vWJ+XKpQYan
         DzP1zYfWu3agoVVLPnKeMORe5+q88GEDWhNJxehunxxcvVcDcC1UfXGEM1OTfuUP48rv
         QAWbq9XammTixCrC7rx+bxAzBXxSkldRhJZFWiWupujy6MvQEEPF5gd+znpJXJ/EDCQv
         VXHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
        fh=A1Tl8fr8v+7exlvwDbgJ4uPjKIp2AKRXBKB8SbKqC5c=;
        b=e4IEp/FuvlUCCqSH9MJ2M7pQPU6ngZWCGlgDLSkYH09iKA+PmadV8Z4xXKX8GcTfa/
         WutMm9ZoyYz4c7PU2fxft12hX2+JoqYrSluNF13z7Kmr/iWEZBfs9H8Uxdb1Fmh3GZ6y
         DEkf3H4Af1R6up1z+/AxPQ5FECM7PtIS9KNDur//UnE5Uo34WwzTfZ6PErxVvtmbtaZY
         YBWfacAFQt8mxfiOHJ69OuQBsXRRnyDf2KTjwACeOL+35XTDnmWNGH+UeRN6y7eQ97Vo
         jcb0NLOVfhQAj8cv7HbU8Lk4ckHlbwoZ2qLZvjBTo5imT4sjjHNMW/JH3d1p058PIi+I
         1PQg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593566; x=1797198366; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
        b=CNeZwnqwx4epRKbK1LlVSIeWeCDJk4Mt0CcAhXouyM0qcyUrazKsf/mGydFDrdIoCB
         QT6ow2RYVoTlZ6tXjEYy6uqCgIWb30nCxKcjDoVSxsC/4wxHeas3TZQl3rlq1VCGrc4r
         zVV4pRQyxTKOS+B0F+jvkThtAcvyk6clUg6tcMqRuHu50bEjJlk1o3NdIIV9+u2TXmav
         6yii7tAGjiQ3KI+oCX2Yg9xwWUx6L8TO17ugMbCCWZgUbyXotg4bJhuZv2OskZ/JoHOx
         Rs6Qbzs78Bacmt8Uav6TEZOMbTR51Z+EBYxUoUCyP9xvmXHwrk273DX1otle/yU0ftkf
         nDpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593566; x=1797198366;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
        b=aEQ8gCIdxA1sQtXc5/dkKifShIiojZIAp3VgWvKacRYAw+CGeuHcwWmj409zOO1XwZ
         qrpDTRwywjad77NMBg2CslbRbFlDknVBCfxdzqjeHcv3HdX/fVh15LouKjPKeIYTcOlN
         pfulm6eUVDLBN0kOotub0CDxPlL8qHU8p/wFNcCLtV00mszw+TNbnCIq/Yu1k6S6S9n8
         0zP8HNcdPNHdpbvZ9XrjW2Z/C+dSgJGjZzvCxMLLPwMNJ7AtzYuAnjFsA1RFcACKd/eG
         FVVyh8JwND9cML3s2AhNk85fj6UTFecOc2O7Hmxd3f7m27PLhOjPeKWLwc8fAcyPgAQ2
         315w==
X-Gm-Message-State: APuU4Z+OVBWISWmjMxhPD+ZLKYgsmw4kJ/TDDjrfhTVXtXqVrmRcnXZo
	YP6wTvO3O5T18w8T31g+UBqLvqZ3z4IBb5flsLnjUwInMq+p1o+ECz8Bu9W5HoMWvQktHx6Y0V3
	IqjLX3MAn67vOUJ1v6PsFUHIFl0LMXlU=
X-Gm-Gg: AZFdTZci7n/BE0d2LNDehH9AgZ/gvtFSdfYQ/jJyK5+jBiSEMqZdOu5aWcclbK5pUfJ
	W++NK6eJgdZOiLr8aJ9NQjdwA7YSj1xGrxncnk7YGegEXf0JgRBIdIyfCjIIcLmalO1zKOQYCn7
	PAc7DVfsFYPuxEhVXwqabncOBNlumEg/8unlVWzrcUXh8lEX5sdlWREZUj4gRUZgFwGcQsRR9XU
	FSrygHFreiAt5Dgcm8SfYOujVUbyObJ6UID5ut/Wn2Hbaw7v2jDo8nVQiUvMtQJDBgD0BjFSl2v
	N1tRS3y6PDvoauAGnxYpqi3ctEoueVCjqPv63ehFA8MZvUUnPz+Xm/uK9RzYO/HsREkXsLIUtaU
	KzSG6WJ6MJvEJUvHTAVl4c1xQJIeM3bZGLK/R3A7bCp6K2m1bg7XUmDFDiiYmiSyTT+k4TirVCk
	4wLjLJgHGB3kNiXxj+A3zLtKf4DgRp
X-Received: by 2002:a05:7022:ea4e:b0:1a9:cad6:5b58 with SMTP id
 a92af1059eb24-1b5d7270c99mr7801054c88.39.1796593566005; Sun, 06 Dec 2026
 13:46:06 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203113106.n3lyAHPh-lkp@intel.com>
In-Reply-To: <20261203113106.n3lyAHPh-lkp@intel.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Sun, 6 Dec 2026 22:45:54 +0100
X-Gm-Features: Aa3M54qfmRpV1y_XtBU9sf9iMzGgBCHr1-7PVLecMjjgkCjnslT52IIB5BcgmDU
Message-ID: <CAGudoHFLsd-4KaJReBSUo3xObNnn7Gps_WiaC7SUVGMxNteO6Q@mail.gmail.com>
Subject: Re: kernel/time/namespace.c:481:10: sparse: sparse: Initializer entry
 defined twice
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:33=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> commit: c0aac5975bafc86f6817b14e9f71dcb5064a9183 ns: pad refcount
> date:   12 months ago
> config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/ar=
chive/20261203/20261203113106.n3lyAHPh-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261203/20261203113106.n3lyAHPh-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: c0aac5975baf ("ns: pad refcount")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203113106.n3lyAHPh-l=
kp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> kernel/time/namespace.c:481:10: sparse: sparse: Initializer entry defi=
ned twice
>    kernel/time/namespace.c:483:10: sparse:   also defined here
>
> vim +481 kernel/time/namespace.c
>
> 769071ac9f20b6 Andrei Vagin      2019-11-12  479
> 769071ac9f20b6 Andrei Vagin      2019-11-12  480  struct time_namespace i=
nit_time_ns =3D {
> c2bbd2db521b01 Christian Brauner 2025-11-10 @481        .ns             =
=3D NS_COMMON_INIT(init_time_ns),
> 769071ac9f20b6 Andrei Vagin      2019-11-12  482        .user_ns        =
=3D &init_user_ns,
> afaa7b5ac7c874 Dmitry Safonov    2019-11-12  483        .frozen_offsets =
=3D true,
> 769071ac9f20b6 Andrei Vagin      2019-11-12  484  };
> b36c823b9a4be5 Christian Brauner 2025-09-12  485
>
> :::::: The code at line 481 was first introduced by commit
> :::::: c2bbd2db521b018c59fb0ff8e1cdfa8ee907ba88 ns: drop custom reference=
 count initialization for initial namespaces
>
> :::::: TO: Christian Brauner <brauner@kernel.org>
> :::::: CC: Christian Brauner <brauner@kernel.org>
>

This is definitely not mine -- my patch merely shifted things around.

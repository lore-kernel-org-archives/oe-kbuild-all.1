Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581407;
	b=t3aWMFxkr+SxvjIJ3FUg3k1GfDPb6BroFkYFRqHOtDZb/Sa5VK7j3l9yXbHJ0IVJ+dVB
	 ehVubaeruEa0RIs5QLw1v/ERXxi2CikY9assSDvGAZbxFVL/VTKODgvmDFXIayFNX3iP5
	 Mogo2EjhuwmJtvKzUZWa0oCo/He1iOsLFswNiRGOJHgAXOHt1I8S8QwaOojPlVNLjzW5q
	 a5BG+oVk8x7eh5iShjnkVb+Uchv5utskhdibAypSuoLk2T8shBB4PCYe1g5pd45hE42Xr
	 UKr2m0cmy406zKL3vMv1FYKq+sAo62/cMaowC9rN1n4AlGoEZxAhGSY9CdtlnNJsasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581407;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2t4fZejDXS3fM2Z4Q3oF17Ni5m9a5MyJ8CS7qTS+H4k=;
	b=o8SU8Taywer1dkByLAqnUjq9hFzkiiGpwNeFC9Qj2efeygpt845Csfnt90YnXla9Hj7w
	 DK7NBTp9GHRoPiQwhDz9rmEkKJ6jEqrcpZciXp//uLJvIlaFdwjrTxIj8aNf0Avt97W1W
	 RFpAUDcFLv8C0ThK/06uqhMA6gLc8q4GwDFJTHr6qks7f4is/twJtBtW3dxS9sTtIGs2y
	 iowMenstCfNlYLISNdKLLb5OhiF6fMxuDf8Aa0mEDrI0Qo/M5F/7OL1IJGVu/bVev8WCh
	 mRECxz1cnH++SHXXyP/K/HPrQ3VA2Kj1HrOf5jg75tXhR3QthRkUBJPmABfGcNPrriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byi+2g9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346FB606A332
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 08:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byi+2g9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAFCC1F00AED
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 08:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581406;
	bh=2t4fZejDXS3fM2Z4Q3oF17Ni5m9a5MyJ8CS7qTS+H4k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=byi+2g9tLT6SLEye2m0Gbg1aOk7+5B1tvK9S03tLRZ6jdCkeMyorHg/ddk9vvatvJ
	 vM+cLJzc8L1Bt8Vob7z3+mwENIbdSZ/pvTwopOmOEXsOQKlVOldhWfswtnXOvDA8ZA
	 OtzZlg5QS1z/yWPzRoC7/A1r2kD1Jl1Ptx8Iply7UvgDzboQSckCwK3JRvf43Me4R0
	 4m3i3cIgbaIQFWRsZRsIu2wF0zjH+tEQh55y1vteWQgKYkrtQTWTxd+0xXJ2JMgixm
	 uTsDtheZT88BmgnJVwvbhETdu7WYp6rboH5XVw9cSqURl3C7RC4tdEc+mXgzDeLC6B
	 Ec/S60rqwRfhw==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1894850a12.1
        for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 00:10:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEschc/QQNjwZ5zn2ZQFQLbauMFvSpWPXUbF1KvpRwZ3d/AJMaU+7InMuIgrygNAkaSdm+SixTnsR3udH+2@lists.linux.dev
X-Gm-Message-State: AB4q+uEBfn35pSya2eylPwHS6M6VgYVNxIZIbFeYMWcZgTxvDmTmkYP4
	FJ8Jb/+LpGt2pZXKtkf6Vq2A3F4O+VbcUCsqqlie+B0PBkiqMJHmnHx7vM386j6G79r8Uv/UI5h
	epdFkG3Incni8FJ+/ViU35eTCNDr4qUI=
X-Received: by 2002:a05:6402:42ca:b0:6b1:c7d9:b631 with SMTP id
 4fb4d7f45d1cf-6cb35d413d1mr2496438a12.23.1797581405434; Fri, 18 Dec 2026
 00:10:05 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218085258.jNEbDpik-lkp@intel.com>
In-Reply-To: <20261218085258.jNEbDpik-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 17:09:52 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Hk=nzMBx9pHJ7RG3kgc8rupabnJsENwZuQ599j+OWEQ@mail.gmail.com>
X-Gm-Features: Aa3M54pEzzvN_ujddHp_QhzDK-IilWZUiirrQTsY1Qy7Yp7cIuX2_b4EtFviIBw
Message-ID: <CAKYAXd_Hk=nzMBx9pHJ7RG3kgc8rupabnJsENwZuQ599j+OWEQ@mail.gmail.com>
Subject: Re: fs/ntfs/attrib.c:5314:8-15: WARNING: ERR_CAST can be used with bmp_vi
To: kernel test robot <lkp@intel.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:57=E2=80=AFPM kernel test robot <lkp@intel.com> w=
rote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
> commit: 56cc42a7b3878ad1450d04713beabeb3e7447b14 ntfs: return errors from=
 ntfs_attr_readall
> date:   4 months ago
> config: sparc64-randconfig-r2111-20261217 (https://download.01.org/0day-c=
i/archive/20261218/20261218085258.jNEbDpik-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 0=
38a67bd2ec183fbab25d528267965ae7f74ce5c)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 56cc42a7b387 ("ntfs: return errors from ntfs_attr_readall")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261218085258.jNEbDpik-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> fs/ntfs/attrib.c:5314:8-15: WARNING: ERR_CAST can be used with bmp_vi
I will fix it:)
Thanks for the report!

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597481;
	b=M8UNvtQBuYEATN9LLenzkVFbj77+jWYPT3I374NssQVvrEJ0EkeFBy3/dXj9qru1Kv/W
	 e4ohsRwvi3i3LPAHxM82FuYEtxb7VCJTrzEC7tSYqR3fdb58ig3BSBVP0RpADzbuJUoE6
	 n/Hb3Jp3Lr+pUkkh0pteY31TwYs+4nCkUUHQ3QM5ZCQBKVtYKMtfFTOsJyduJk0TJs8Wn
	 lNX7MkjUvs/frMVUNYBW1CZa9XnvB0f+Q6fldV2sl9ZPRcQ+L7vCJN0yV4EdEoQOGGR4v
	 4kFV4vLNXz20AMUe/F266b5/s+WeogRxWj3LDPZ1zgvIdbKJB8q06gz+rhMK7UM7OBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597481;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PTzRqxd2aS2QRv6vzp186byiLBXAFzX4rm4VHgHyLgQ=;
	b=ykYa8YYsD3eliiwenuSpfSr4bPUiTqHmtivDqQ9xpnsTlTmWT71OLOil5JVo7pQSI9mw
	 VoqBz3gBrXF4yf/wzZC4peR9dualq4IvBLdGfmVINLGCd+FMd7jX2vRwdHzcnfPmwvgf+
	 7TGBzGoqVVy79tghU2kGijxwHVCw9IGxvNIi31iZ67e0zaRc3d7VZV+n7xGeLodpYxS2g
	 y3/D3VQm6Mm0/iBLwzTrkITN7s1wWhn2rcaIumNCvHqjUhadCnKICp+THZ76w+UONBYDu
	 Xx4aRKCopYRdkQUKZgk2Eoy3PwhILIDWcGyHvFnXl8K35iFwrceDPs9LLFVk3gvk22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aqn/ihs5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2602606A322
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 22:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqn/ihs5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9251F00A07
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 22:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597481;
	bh=PTzRqxd2aS2QRv6vzp186byiLBXAFzX4rm4VHgHyLgQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aqn/ihs5wPe3Gr1K2N1aSKZNUkAqwtojS5ZpWeE7fusbduUL68fETqwNn1p8d3opO
	 lqYi0tObkVxcMRazDhGmMrDXsrl08OPY3uqbj5CZpeEeKqoF85c9/TsUx5QFM1zMeG
	 W4PYbWyjk2NYjfOk8KTyg98tzvu0NIfDPLv3aHwlhom/v/DHfjiaMgXfh4bhnvllkM
	 4cY1/TYZqFdStjPm+i0PR0LNVaJV3s+FpFR9aStUmD/UMhQQw1gNzFqjqkOCrC74gK
	 yZWcWe2DpwPYa5uNwKmzmAkQCrOrV9eR/VQ9MSpy2PyRyZQsizz8bUu9Lu5PnmYSZh
	 vYkFMlTq8YWog==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3422046a12.3
        for <oe-kbuild-all@lists.linux.dev>; Sun, 06 Dec 2026 14:51:21 -0800 (PST)
X-Gm-Message-State: AB4q+uHaXCAWqA4jpg6Zw4eOjwB84zfTg4pvop/BIA4mv2ugnspuhAhq
	/8kjq7YDka1pyXsh4qSXLHeJtGbRY40KOHjF8aqUm7s9aduJWfNi2L/DpqFYcDh5Us7owgw09xI
	t3yPHCIMcOlmtcom+iGAIeYV9eaKOxFg=
X-Received: by 2002:aa7:d7ca:0:b0:6bc:df72:a660 with SMTP id
 4fb4d7f45d1cf-6bcdf72be28mr2142738a12.25.1796597480143; Sun, 06 Dec 2026
 14:51:20 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204200749.M5KLEwCb-lkp@intel.com>
In-Reply-To: <20261204200749.M5KLEwCb-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 07:51:05 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-mm9Ryv+ZSP1uPrABdFXL=VWzLu=J-6_CBa+pfrTDZtw@mail.gmail.com>
X-Gm-Features: Aa3M54ri8tXSlhIPf7gG5y_0_RfNVCWwSrk9ZrFYVAlIy2zWeSbajPmRi9Sp8is
Message-ID: <CAKYAXd-mm9Ryv+ZSP1uPrABdFXL=VWzLu=J-6_CBa+pfrTDZtw@mail.gmail.com>
Subject: Re: fs/ntfs/attrib.c:2875:29: sparse: sparse: cast truncates bits
 from constant value (ffff00ff becomes ff)
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Amir Goldstein <amir73il@gmail.com>, Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:29=E2=80=AFPM kernel test robot <lkp@intel.com> wr=
ote:
>
> Hi Namjae,
>
> First bad commit (maybe !=3D root cause):
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1
> commit: 47503f989736d6c4c9f8bfca1c28d267473ccd4b ntfs: add Kconfig and Ma=
kefile
> date:   10 months ago
> config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/=
archive/20261204/20261204200749.M5KLEwCb-lkp@intel.com/config)
> compiler: sparc-linux-gcc (GCC) 14.4.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261204/20261204200749.M5KLEwCb-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 47503f989736 ("ntfs: add Kconfig and Makefile")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261204200749.M5KLEwCb-l=
kp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> fs/ntfs/attrib.c:2875:29: sparse: sparse: cast truncates bits from con=
stant value (ffff00ff becomes ff)
I will fix it.
Thanks for the report!

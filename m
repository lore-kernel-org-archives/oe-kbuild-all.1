Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597496;
	b=voHvZZVRtoStL3fCWfZA/7R/PftslvYAspRt7soDMTPxaEANeE61LSqPTiJl+FGV/SI1
	 8gndsqfGJSI16hHUdkD/j5i2yOlyyYWERGiw/RPGPjSNuolsXbJ8Sgl4yZzyLVrP45yBt
	 lTsAkheupDJlnRw7zGq+lQz9kRNNSlr0o740L+hy/NbQ6wkKMHpltuhsUpB2KU/v1Y94N
	 b3+L3tsqxYeQARbNnM7zy3fPFnisenLMV2fwVnXAyX61Nv2wcQh7ToUmL0l1aaf/lrHTk
	 blTGx5GoiSWAOJ0kGQQJuYSylBAihtd2tdQbz/HzyPdTOccMvsGnTh6MFJ2fAdLPJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597496;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=43MGJ30VN0kfuExxmNbbwcCMRE6DDlYHAQR/nxkCiBY=;
	b=zNK6Yzf0mZYKAoUt7ZU2/kWGUsHKkYn19sAn8sZozoNuAt3Fqlrzj5dMltDQSAmHDt2b
	 CRhBTKcwUvo4y7nfCQxhwI938+2O4ag7COxRus661H9+T3daEMGhmDKNnkO5sHVZZkam+
	 Yjd8cuoQtAjLAhEJDVKR+dUo90qKlxtwQ8Xicikaw8R+ySbFMea2ge25GvrUa8pNpF5P/
	 5NLXF8WsquQ4hW7p7rtHpdU+LWQskXwGlm9VOPxcQKSd8n9XtF7FOFI2rbiDF3lRjSjjG
	 vGvCKal5yRvc8nGGQlOxNqf4hZkkFZDyH+ooulroi2xCb+7sRurCfa6yjcpDIWpDEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSzzp4mV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44942606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 22:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSzzp4mV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D132E1F0092B
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 22:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597495;
	bh=43MGJ30VN0kfuExxmNbbwcCMRE6DDlYHAQR/nxkCiBY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DSzzp4mV/DaoHK1lUyOgZYAKva0rZnaFcOgp3FOBCqkuiFJ9h0bV7Ga04G+d3gyNO
	 nVehIFVbOOLnz2U90d7Z5FAqbIq+88IgT3g1ZqfoHHOOyjc/H2Y5ZGPkm/F5FvmiDo
	 fjt7N947vA/826aT0kZmZbe9Y6ft1Ea+ntT8axaSFw4C+PlIBdPRK16jEW8X2bd7iN
	 jp4Zo032+G5xLCpyNHWUssrrJA1MkakB3oIAn+hEkWCMxgwcJEGUxzvkMnzunmtO/s
	 z7yCkzaXefntg34JMJSnLXSwWYrVvFci/UxP0YsYxYNyvNxRYJJjzeRniYM6Tl3Pnd
	 wuCfmBzY06DUg==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55410acdb0so149520666b.1
        for <oe-kbuild-all@lists.linux.dev>; Sun, 06 Dec 2026 14:51:35 -0800 (PST)
X-Gm-Message-State: APuU4Z8saWoLUvJub6BQyEA4Ii6NpsOaj1RPt3+txs7j196ddagoUgEI
	zkK/J7N0WrAQEb9QJkGPoN6mPUILk5NHHx9cKbWsejGlMzbGlI2gxKxHrvcTWsGrM+Gmfjn/ygL
	JwvT9g/7sjL7kChVX7HU3I3atJ/LTzjk=
X-Received: by 2002:a17:907:9618:b0:c52:5552:4fc0 with SMTP id
 a640c23a62f3a-c526223e763mr517637266b.28.1796597494562; Sun, 06 Dec 2026
 14:51:34 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142120.HZZ7Krp9-lkp@intel.com>
In-Reply-To: <20261205142120.HZZ7Krp9-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 07:51:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-mschmbQG1=MYyYfCDNjVp1hmO9YHUsP3PimkAPzrLgw@mail.gmail.com>
X-Gm-Features: Aa3M54oEKcAlcaSNfJNPRK13DtZNS7UDGlyNUkUJRriO9Y58HVlaCjeHdfxmJso
Message-ID: <CAKYAXd-mschmbQG1=MYyYfCDNjVp1hmO9YHUsP3PimkAPzrLgw@mail.gmail.com>
Subject: Re: fs/ntfs/ea.c:683:31: sparse: sparse: cast truncates bits from
 constant value (ffff7fff becomes 7fff)
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:30=E2=80=AFPM kernel test robot <lkp@intel.com> wr=
ote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
> commit: 48996054b7069c4107956d685810535ce90486b4 ntfs: add named stream i=
octls support
> date:   7 weeks ago
> config: hexagon-randconfig-r2305-20261203 (https://download.01.org/0day-c=
i/archive/20261205/20261205142120.HZZ7Krp9-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c=
81a35549c5c976f799dc394e6eaf41da1ff2f64)
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261205/20261205142120.HZZ7Krp9-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261205142120.HZZ7Krp9-l=
kp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> fs/ntfs/ea.c:683:31: sparse: sparse: cast truncates bits from constant=
 value (ffff7fff becomes 7fff)
I will fix it.
Thanks for the report!

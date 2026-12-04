Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416427;
	b=XXBRo14G58KewqvEnCkLH9yCBGR9TJYv6fNn6HaGupyqnaqFaH2FHFsvrUqlFRP+Vr4G
	 Nq1kXy6Fawn9oo7boZVGJj0DiSDgCoVu0LPBkwgdZ4EVK8xfz6xoPF0r3XifFTmOzOarQ
	 RowrWtlaFmiHgs5kShdXrCRQI1WfoH/oQcjKq2wTfP8tWx+aquaHr57bFd3yAPB5Q/4zP
	 O3t4kG6agfhaLDXzZzqyloBmMy2NuDJk3d4sR5nJ+4YPwmtlZ6vX4Qai0SrQyav6dupUi
	 oFZrEZjrsv7FBQLy1AUTYSNzK5urkZChkgXx/fWXhN4vlptbu1wqCcPS0elM5pvw7Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cHXdkE0xpnrjUBB/iy/+5zDWv7D40KEw0AvvLkBGaws=;
	b=Lo6DKieYspsEmqdmNNPQX1DZ3AbUoOy8mfm+aihHftJp7/Z2nwZKPDCM0KhFOnNgAwir
	 tYN5xq9nPApaIHlmXMbNOKoRlb+f+LnPd9Fkg50J0Ngk3h0PzJGChnSz2TruoFiAKYh7z
	 DdmxFPCptKq63jQGIuknf1STGHdAfJ7E85Ty/fLMTwEmCpgzR3WUuSkIbNulS7qzhPFru
	 /BoaGUK3S1tzov5GyKBEHYB6zsVWc+Cjh48yCfp4nStKf2b43pn8F0nUSW5qSj8NB2xqA
	 gJ+ksXW5jR/Gc9jjSlSvy6IY2/UOvKifuHfyVQd488FcsjEkI6tXJVb+BXhPaYCrteg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxkENOm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10D4606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 20:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxkENOm0
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ace304021eso13798321fa.2
        for <oe-kbuild-all@lists.linux.dev>; Fri, 04 Dec 2026 12:33:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796416425; cv=none;
        d=google.com; s=arc-20260327;
        b=qP5J17fHMnfZE4dUDy435Kb5hTQ9fU5EG+fB6GEpq8z14Ar4KTkwQ69chN7wroYHhi
         hLiplV6lF6Tku5oENNbkeNJK7wH8CP8oabMKk8oqTVlXvv0f1AbVDhP6kSp20wSkyJGI
         hkG3ZkFAZ2mkMs9huiwBDHqOW3Oqp1v4F7+YliqPq7CqO4JnZf3bQEe7V/h6lZdWQ7ig
         gH+Z3lHqa3MqTN+5yxp2Un18y8U1JAwbGClO57XceaS/qTcZRuxjcPDz5VMKAPNNFBM7
         5uZ5jyLtGLzGY8AN9hH01X70VtI/T4RyEJZk5aB86FUCqXEEhslAyXfT7+vkZyKb0Fzo
         12kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cHXdkE0xpnrjUBB/iy/+5zDWv7D40KEw0AvvLkBGaws=;
        fh=iEsuBRayxyG6qBoUZsQSjuIuRShg22PFCz+C/hl78CI=;
        b=Lc6ktaWuPC3bQUInT51dNuX6ukuuQS9/eh+nJDMcAbRsku2YoW7/itxIJBgSq8LjYe
         4ZuZu+6dVsXC6GMQ7Kj1ewNjS6W7oWDvgoBx9SZ9j3eSYkUgPTK+b5QQ0EuVUzXrSGls
         2tesg5r+tXC+icKa+GP5CXsfwoQRnL4OeA4fNNEABrKfbn6OIvZgyoxYxYdOpKYq3UAN
         IglcVy0S9Rr/BpnvqBI8d7JI5dT54qGkv5ACNihDP6CRAmyiFqiBtlHTXjINrttSf4KC
         /0I7j803U3vs66kaHwbDNc8RIX47rZFdq7YQFXkgbXJj3B0fAolpzECF3TIoVP0+sN4Q
         qKiA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416425; x=1797021225; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHXdkE0xpnrjUBB/iy/+5zDWv7D40KEw0AvvLkBGaws=;
        b=PxkENOm02a7ocmd+qIAb2j74KvnjKzCSXpntlwNUNAx4fa7qkwHLKxFXmkI+5UhQRA
         cTLW72tjS8x1Lkf0Qo2rctHDllIuGXK8QNjYwRUd/GPaoi4MoeZrqfBV2bJLMo/Y4CBa
         huqwrI3xw2bdQHl33rjPr8W8HcJ3bjm0Pr8e768iXeA7IlCqMJengKnyukGL6nnSlcSC
         R56dl6u77xSybgcF4SC4f94aLfDLyHqrQ0vnyWooRb06m1XCH9+mWjCxfXC59vMuIhRN
         fDb5daxjoHzSUpKjN9mWKF6f/kfb/hMZNIyYCSkwLlDC0ECt6G2cAcx0ufgnedmk7Pje
         yk3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416425; x=1797021225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHXdkE0xpnrjUBB/iy/+5zDWv7D40KEw0AvvLkBGaws=;
        b=aqP18ubjGNGxr5HpkAqET+GnV9Q4vCc65mJM1poRX9MLF/GnY2x988xba9/b90crRx
         wPSlnDsZwXqs1ijbBrL8S2DgLp2rPKYfMqfsMFsLjGXR/4P7hwBzXScUjawzng/WuQkf
         4MfrAOgiDuFqnMo+YaDfO/nWmSQg5AGpfMJg3mFVxeBHq7c/OLXiTm+H1+pafYPlLvQG
         q99MkIyIof5pQ3tW2P9/IF4qfDUZQ+MIEruw2ML9UvxVtPSqU/CvlsjsKQukWZ7ln6yx
         1ZnMcCj/aVK+Pp0HBt6yXnVgMFHS7WkNAQ1+IBnnKiIM4ZnYFgiABUs1s4S93RA8WqUv
         +btw==
X-Forwarded-Encrypted: i=1; AL+hErG+slcocRBKNtcMmTarvPx1jloMnKdMSZkruxnADcCF7Csfn1EkWfyCI+QK++ZeGmW8bMVc7bTq1J0WPq1D@lists.linux.dev
X-Gm-Message-State: APuU4Z+UEPbVhua4l4uscKCi8pva1cX9kqohsPvuerVZQcntiofzInW3
	Je0P3MAiQbCsGupYXEeBKoQMfP9RsidtApAuY9KPG8eb4ZLnEa+qKV0r7o9q0x6c0YNOKvIeeyh
	NymsAukq7z4SrnF2IWs9m1qeJQsgk9wU=
X-Gm-Gg: AZFdTZe2k3kOS6426dCzUfQDFflnUjKiUCg2TL50Z9PcH0n5IBnxxwrtYk7ljO71Ynp
	xJWf3GnBahs4O8aVsy5JvsCv1P4FscEb5u5dVL8gPEx9UJHW1VLWkIU2ET9AQ3viYTpgI5wzssH
	hl+5uiEm4XoR62LBECNsGZ+Qxw40XqU1+2rpOKrO+Tg/NCaYcBLl2MAH4LY74jczOuNC0ucpL3M
	RxzoxOyM1U+Y/KeaRmt5qM3wm5w970PV2MHiSSCtI5e4B0nHcvszKYXMBbYwERGGIj0x+T77xSz
	H/GUJPBfzd0OxW6+WNVhDNdvB9qkLY2tMG9WpS0lxagqXwuslUSxOKN9lLz1RgXJlT3/+5dDZsg
	IA1iCQyP/MhA/a2K1b+dv+eBqYBqmOgZxRV45Nq/kUM/ShJm0/F+8XvRiowjQD/7vEY+mmXBODt
	PDH2n4hOUe+2CsrcP4
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c3861cd7eamr850772e87.61.1796416424689; Fri, 04 Dec 2026
 12:33:44 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203232919.g1yXOQod-lkp@intel.com> <87mrql9f3z.fsf@BLaptop.bootlin.com>
In-Reply-To: <87mrql9f3z.fsf@BLaptop.bootlin.com>
From: George Valkov <gvalkov@gmail.com>
Date: Fri, 4 Dec 2026 22:33:31 +0200
X-Gm-Features: Aa3M54rfeIi2TpPvekDo-I4K_i_m1p0635KQVaGOpmCWq3glg_YDDMnsaSwQAKM
Message-ID: <CADOrJmaodcBgAE5FDv_=6wo20ewFBci2+xmRAhiX+98eV3m_8A@mail.gmail.com>
Subject: Re: [linux-next:master 10775/14229] arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb:
 sdhci@d8000 (marvell,armada-380-sdhci): Unevaluated properties are not
 allowed ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v',
 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Gregory!
I was indeed puzzled by the warnings in the last 3 mails from the
kernel test robot, because it referred to both new and old properties.
Thank you for the patch! I had no idea what to do, due to my very basic
experience with device-tree. I added your patch and ran a test build of
linux-6.18.64 as part of OpenWrt main, here is the complete log:
https://httpstorm.com/openwrt/test/2026-12-04_linux/linux-6.18.64-compile-0=
1.txt

Each hunk reported the following message,
which was resolved by refreshing the patch:
(Stripping trailing CRs from patch; use --binary to disable.)

After installing the new firmware, the path used by radio2 changed,
and I had to update my wireless configuration, option path:
- platform/soc/soc:internal-regs/f10d8000.sdhci/mmc_host/mmc0/mmc0:0001/mmc=
0:0001:1
+ platform/soc/soc:internal-regs/f10d8000.mmc/mmc_host/mmc0/mmc0:0001/mmc0:=
0001:1

Then radio2 works and honours the new flag marvell,invalid-reg-hint-in-rom

By the way, I discovered an unrelated compatibility bug in mwifiex.
Is it ok if I mail the details to the maintainers in a new thread,
or can you please point me to a better place to report it?
An IoT device fails in N mode, works in legacy or with mwlwifi N mode.

Greetings! And let me know if there's anything I can help with.

Georgi


On Fri, 4 Dec 2026 at 18:37, Gregory CLEMENT
<gregory.clement@bootlin.com> wrote:
>
> Hello,
>
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next=
.git master
> > head:   799dd936553182df5770dde7f38d94c8337df75a
> > commit: 76546bd86e9500705a0121dc7c38894917af6970 [10775/14229] ARM: dts=
: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
> > config: arm-allnoconfig (https://download.01.org/0day-ci/archive/202612=
03/20261203232919.g1yXOQod-lkp@intel.com/config)
> > compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 60=
09708b4367171ccdbf4b5905cb6a803753fe18)
> > dtschema: 2026.10.dev9+g7453fd0b0
> > reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/arc=
hive/20261203/20261203232919.g1yXOQod-lkp@intel.com/reproduce)
> >
> > If you fix the issue in a separate patch/commit (i.e. not just a new ve=
rsion of
> > the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261203232919.g1yXOQod=
-lkp@intel.com/
> >
> > dtcheck warnings: (new ones prefixed by >>)
> >       from schema $id: http://devicetree.org/schemas/phy/marvell,armada=
-380-comphy.yaml
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/mbus-controller@20000: failed to match any schema with compatible: [=
'marvell,mbus-controller']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/cpurst@20800: failed to match any schema with compatible: ['marvell,=
armada-370-cpu-reset']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/mpcore-soc-ctrl@20d20: failed to match any schema with compatible: [=
'marvell,armada-380-mpcore-soc-ctrl']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/coherency-fabric@21010: failed to match any schema with compatible: =
['marvell,armada-380-coherency-fabric']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/pmsu@22000: failed to match any schema with compatible: ['marvell,ar=
mada-380-pmsu']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/sata@a8000: failed to match any schema with compatible: ['marvell,ar=
mada-380-ahci']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/sata@e0000: failed to match any schema with compatible: ['marvell,ar=
mada-380-ahci']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 =
(marvell,armada-380-sdhci): $nodename:0: 'sdhci@d8000' does not match '^mmc=
(@.*)?$'
> >       from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
> >>> arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
> (marvell,armada-380-sdhci): Unevaluated properties are not allowed
> ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v',
> 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
>
> Actually this issue is not related to this patch but it just triggered
> an existing issue. So I propose to add the following patch to the
> mvebu/fixes branch.
>
>
>
>
>
> >       from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/interna=
l-regs/audio-controller@e8000: failed to match any schema with compatible: =
['marvell,armada-380-audio']
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f0000 (=
marvell,armada-380-xhci): reg: [[983040, 16384], [999424, 16384]] is too lo=
ng
> >       from schema $id: http://devicetree.org/schemas/usb/generic-xhci.y=
aml
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f8000 (=
marvell,armada-380-xhci): reg: [[1015808, 16384], [1032192, 16384]] is too =
long
> >       from schema $id: http://devicetree.org/schemas/usb/generic-xhci.y=
aml
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram0 (mm=
io-sram): $nodename:0: 'sa-sram0' does not match '^sram(@.*)?'
> >       from schema $id: http://devicetree.org/schemas/sram/sram.yaml
> >    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram1 (mm=
io-sram): $nodename:0: 'sa-sram1' does not match '^sram(@.*)?'
> >       from schema $id: http://devicetree.org/schemas/sram/sram.yaml
> >
> > --
> > 0-DAY CI Kernel Test Service
> > https://github.com/intel/lkp-tests/wiki
>
> --
> Gr=C3=A9gory CLEMENT, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com

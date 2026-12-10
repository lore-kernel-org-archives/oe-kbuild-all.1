Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900971;
	b=eyMDS3yL8xQfmB7vG1idJIIKJX0trhbhOeYCJ5Fm6Rnwm9w2O1rgBmrGwhMDWOv3SFFW
	 b03Ca3Uzd4pjwmvOnkhVh+9xPPqNtEsfqFlAyI4Y95ad8GVauEuwROaO1ElrHGj1oFssk
	 d7NeXWq3hCu5uDZ+vNmkYnb5zSXT8tVSXGESMGrX3wyXfaf3pWqRM/I1b4NqN7iBy0AzU
	 1FJxS0GJTxULCKegNFeOTpf0L1HmWxOq37hwLjJrXrL11ZEkBrt1vLG9SJVARy0cgTqvu
	 7UzJ5UNSJM8tPQwUgerJwh6gmNHaAPJt5OpNnFFbakb/GqMM7sB72TlyFYNCLi/T+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eMoj5gnEZ18H3co1+TTgxIU/4LoaHlANE6SjRl2mIec=;
	b=B+E6xj5t6AG8AcBeXLr9friU8kOyu4bTlBNKtvrxcorEW8QarWBx87Gb2Sfzccf+M7nw
	 IfPZ2k65vAC+scPT7gFch6LcegMUU+M2XQkgVDGeBGj9rRH22HvU2iwRE+HFDYjG51hT1
	 O3lsE0ge26Tv3u1ggGQBr0kexJucKggTnMzqVCcWXdlWqNQqtJK08zzp+s+GH6G25faNS
	 Bz+OB6ybykb/yvWOTmGd844jaQk41Evg7c7rdsT35rd3x8QyAm2RU9Sjd+LFL6GKqDOPp
	 43ZWqP0MWPt2Lj7pqO/sDr/FaRijIaIpPZrAnZe2hRbdYzTnWhHNOlaNy4PdLGVYeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qzj3ut7G;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E5C606A325
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 11:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E5C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qzj3ut7G
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso2328955e9.0
        for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 03:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796900970; x=1797505770; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMoj5gnEZ18H3co1+TTgxIU/4LoaHlANE6SjRl2mIec=;
        b=qzj3ut7G6UYr35Jm0w4HlsqMmjPKoN9BmrJq/itnnlXxvRsHwo62gXCXtkLp7V/ZbQ
         MQ8Pyssx+01Pd8ZoectCM9m8BWMmnCp5efCjtX1cSdDiTORMAHX95d7VYphlGR2gQppE
         Lg424++qCdKW8V3qmm1srRzXQJzYhgjcVhZ8si0dNaR8iIKpTqjzCrNx1c9cPGI7fKgw
         /G0GT8VOE3q1hfbDlxf1GRgDLwGv3xzc9k8X61u8Ff5zypsuQkmXLtUNPFu5/IY3M33v
         r3YRQZFXrW+rrd8dUbjI5bwlcDzfAQsXfBs+Xbc6VQQJtDCTkn9xL+3f7wPwfs/+BEhE
         fGUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900970; x=1797505770;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMoj5gnEZ18H3co1+TTgxIU/4LoaHlANE6SjRl2mIec=;
        b=cEb/HcvmbQnG1waZI+Oq2HXMvVUMgrxuQRtPR3ktAhavF2q7eJgaOidewJBM+L3shw
         /D45R14TmvFK7Kp7I3QtCNaDUo4SmTvjbrh1wRbDyL/Tc6VeJ3QqaVgc1Pqee5euohhQ
         vwAJ8TmvKrL0recG/zD/FzbYnfUEF5IPG6HS1RU7aBKd4OCjVV8aZ/VFL0RptZ0P5xKh
         f27euHv9GHJUxDwm98/YQiCrHgJ5cRuFQ8+55OS7tTEp1mv4IgmhQ39WUUWZRUOeR7lI
         RT969KoF3amnl8b5K8sx2mXfgppyRayRXiCEgdOgGb0A+vspde4lf5aD103tYNUTGaGt
         A47A==
X-Gm-Message-State: APuU4Z+YdpqrtXNM6jiV79eweLeC0zJnpJN6R3k9DtcN0nDGnwrpjymz
	9QVKPOTc2Gheh7W1aNLNxjh9vODQCP9koj/z3k3FsdPRwWmUS6AgSaZBU5aBy3Icrtg=
X-Gm-Gg: AZFdTZdfvQkIrO8EFf/FSlDTtm8SQmh2Mcc40Gh60IjpFn732i7pFJ9I/QpZ1gi5l5B
	zdIUUc7x7sFt5qmf0l30OcqNceBGPlvWGrlo9iKcm80hfMN75cC7LMI4gPdIDqLmwz3hZRwF34X
	WrwHs1AFOmZR3yefP4zXD5bp4Eeuw/qnQVXProjj9faQ46+6l7V2ChAkZLIfK/qNw7jIVn/eCqS
	M8Xds17RzSDE7xCUV8ET7HlvHIIqg9nAgdFLqFn9/uvw3BtltqIeZRwyAdUXF0MZg1DBrRimJYr
	LVsi/BdEGpbco0YmUjrwJuSP7wb35Bzx/PK4rVIjFwdd7LevgS/ErFYX4YaUHydE54rh+Gq+tOA
	MP8DqBZZTSdAjG37CATGL2rc8LylyNdeHlBIK3KQq6tL/oCgCVJvVhzCiBQOum4yQPKxfH/Ov7w
	pBtYgO2QtEvNTnFsdA3D8QdshTAnwsr0vlgVjq8R7H9Lvl8o3Q0gC49nxcc2JfmNQ0pR6I1Sdo/
	poyO7yS6MqRQquyhY4xbZ+SmEOvGVNKAaNObkekHITLGYCdRVg+oLgqxMQFTB9/WL4/1dP+9hrT
	mQnhN1V12uDeLAnjCNqJGx0mjywea7VLWLAjFAFZvZPqU9B2i+mGgmP+sKwRQzzdDTOVUc6qhRy
	+VJNmdy4=
X-Received: by 2002:a05:600c:4e8a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc0ed48385mr105928475e9.24.1796900969780;
        Thu, 10 Dec 2026 03:09:29 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:2035:fdf2:2dfd:8af0? ([2a0a:ef40:ee3:3401:2035:fdf2:2dfd:8af0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a905444sm30638365e9.0.2026.12.10.03.09.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:09:29 -0800 (PST)
Message-ID: <1703bd93-392b-4783-8875-f1d926477b8c@linaro.org>
Date: Thu, 10 Dec 2026 11:09:28 +0000
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [linux-next:master 12632/19187]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
To: kernel test robot <lkp@intel.com>, Andreas Kemnade
 <andreas@kemnade.info>, "Kevin Hilman (TI)" <khilman@baylibre.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Ettore Chimenti <ettore.chimenti@linaro.org>
References: <20261210005407.eYs2NCZJ-lkp@intel.com>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261210005407.eYs2NCZJ-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 23:57, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> head:   15908e5a31434d8e401f705a065ad534c8a6b22a
> commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [12632/19187] ARM: dts: omap: dm816x: refactor and align MMC node
> config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210005407.eYs2NCZJ-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> dtschema: 2026.10.dev9+g7453fd0b0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210005407.eYs2NCZJ-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261210005407.eYs2NCZJ-lkp@intel.com/
> 
> dtcheck warnings: (new ones prefixed by >>)
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/ethernet@4a120000: failed to match any schema with compatible: ['ti,dm816-emac']
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-reg-offset: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
>     	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-mod-reg-offset: b'\x00\x00\t\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
>     	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-offset: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
>     	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-size: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
>     	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/spi@48030000/flash@0: failed to match any schema with compatible: ['w25x32']
>>> arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0: failed to match any schema with compatible: ['ti,omap4-hsmmc']
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48020000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
>     	['ti,am3352-uart', 'ti,omap3-uart'] is too long
>     	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
>     	'ti,am654-uart' was expected
>     	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml
>     arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48022000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
>     	['ti,am3352-uart', 'ti,omap3-uart'] is too long
>     	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
>     	'ti,am654-uart' was expected
>     	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml
This report is referencing a compatible that was previously in use in 
the tree but the commit in question made changes to the DT which has 
triggered this warning.
There is a binding in the tree for this compatible in 
Documentation/devicetree/bindings/mmc/ti-omap-hsmmc.txt

What needs to happen here? Can this be marked a false positive somehow? 
Does the binding need to be converted to yaml? Something else?

Andrew

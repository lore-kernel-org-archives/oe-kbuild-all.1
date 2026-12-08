Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723847;
	b=xJ4I4hrMkBjJEIkGMBqHtda73o7NLXE6lt25FPL+Pzy8wJmK5Aso0BOuq5K1s6f+gOby
	 sQT/HTilqAx2KsgLFOBmox/XNFNjAQA7C8qTvpFW1ikegU6xxxpQ7krUc+xgqB2MV+umX
	 9+M4nOXf2VK3D7kGLlDfjcmJQKdh84AwF+kWXxFVrxRZi0wh21E2dT2ZY6Z7xvar/L+dQ
	 eCWcK7D5KAoM4q5IlX8x1NJuDXu2v3vhd4sm4gtukAYyYYsnsb07gxzZy0vw6Pp0LX2Ov
	 gxYSjU+mNG1UOMBIe8psjgQX8RQZ0gkaEOlkKf5d+25ODMpN8HQMtKoc0XFIv+lr8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723847;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tHSjbtj1WeUZpJ8zDhmoIm29NlmUB3LntixX5f1OllU=;
	b=rHZyEM4MA7xUsGbXnVNV2zccHIyUlqIu6k34TtteWEAPl6E9VaPgdtoTf0ZEHHovxmr6
	 isRlXzfllvn4lmJEbuYSaWJlF7WLctodY8l0uLA2fQKcbGgtLc0rucVJF73szc//gavlS
	 yu4ThWN8A5AQ1+7ymwj56OOmuebEwFqxJJ10nmOuAn0l2JaaIwp3Ot0mQHpk1uwLidE+O
	 CLcjVoOJbkUwvKaJgcsXRICfTwCYCh27OlwRd9uKlIevhbC2X2Kepjo2MHq7gznkPA6QR
	 vgjRohHmp3P15M37HwJEPLpILRAxcatIa5B5im+kEtpD23kKsw7Kohd0KJV7c70z1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13F4606A686
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 09:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13F4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f04aa0b54fso255385e0c.3
        for <oe-kbuild-all@lists.linux.dev>; Tue, 08 Dec 2026 01:57:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723846; x=1797328646;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tHSjbtj1WeUZpJ8zDhmoIm29NlmUB3LntixX5f1OllU=;
        b=rMxdbF1uyFnSvq86H6CYaqUVxPCgf1WM3h14nW3C+orApteQ11gO+a1o7ywi2O78l0
         ROSYxWF8XQ839/ExsqOfuKUXGIMY56QoxIcj62zMUebSnaBfCW//RD9HudKb5QYCjpUF
         C693Bf72TfbPxchmkS3+LkbNh4M82cfGxxZjhnGMDmR+MhyShXGZRCA6paUxYUvCML/d
         uHGwwXlquY2/Qi7loVdHIA10He6HA+2Dz7OF5RV4UqV6FCYg2R1EdZx1mvvGpmW/dm5A
         o9G4d7DPXbRjS6gZ4Gay9PHUPW2AubZD/cw4f9KKmFIXkWvUpvv4D833HpET9u+b7W13
         OWzw==
X-Forwarded-Encrypted: i=1; AL+hErG8gn8hhNZm0bGbcxH9CBoXMhQHNKFklV+TTBY4YSq4vrQ1nuFRoXCoFFSNFWxELEpCewKLoF/yrDUQElf8@lists.linux.dev
X-Gm-Message-State: AB4q+uGiYXQChp+IYopykOfwG7PmhLCx4NpCxEXUiok5quD3cAgvb8SH
	jpaWn1bXiemCzV4TS3N/fTuBGMu23pD55XCepz5/D8iaVYp2/XFuDRBcUamuK1Ox
X-Gm-Gg: AZFdTZdexcKdz8qg2xaWtOrJohdcM1MAABNFZeMPe/hXOMEaadqSQEg6bL0zsif/eKy
	4yMglmQybHROKa73ZOoeTI1nlgsLSxHqre+yPWtDR/jf9MrCaR95DgFoqiGs498QXt0HE5hRKyd
	/d7AYQPkMaUkyRgQ/rKEcF2OJCKX/n1ZzMjO6j1deLFH9Ub0vQ7UMRDzxCxzeI0u7PzaCDJp7do
	Tbq5dSCgaPxdBJmqXRLmVu6JAz0EYa6lcmXQuXUH1cz6pfOQIN2L3UwM05oO5KPCiiXiVDcRRvq
	KIsUrIk6SHdHeoVMfJ0ZrPD/MMG8P/jWn3LLgbCdVnCoEUurYGow5BE0d/B/JkbZvNg8vkkzXft
	E5DkVtbbPmdTAxop4aO9kdtTzW9echNiHTTrCBHIJMx2/86gJa/U323wbEQEUnJSO7lfxFbeYFn
	iir7TLkCJ3iYircCbeExYDzb91hjDAJufiJL030+v8a92A10f4OOE6gNDBfm0g1c3/E5nBfPwEv
	PMGN+ufwFKLQjCriSD9cy+I685opGVd6vMyfvLTa2uthRinhLgeAX1sQvMesYsgchsYbYe8e1WU
	lG4hqENfR2mVoJeVq44lnSwHI057jnhtEX7hWIevyMgXVdP2DaZVCl1h+tqj753G307YCw==
X-Received: by 2002:a05:6122:553:b0:5f0:4b06:4c5e with SMTP id 71dfb90a1353d-5f04b064e34mr1115880e0c.0.1796723845802;
        Tue, 08 Dec 2026 01:57:25 -0800 (PST)
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com. [209.85.221.180])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d50987dsm7834882e0c.15.2026.12.08.01.57.25
        for <oe-kbuild-all@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:57:25 -0800 (PST)
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f045ac38ebso540511e0c.1
        for <oe-kbuild-all@lists.linux.dev>; Tue, 08 Dec 2026 01:57:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpJyzjCtURfBM2WC3WiWq5BcsGbwIEmvZU6Acc/9R79twaaVC9hbsCTwcCUFdnYIcV2JEkKwYJoQonpz5A@lists.linux.dev
X-Received: by 2002:a05:6122:1d4f:b0:5ec:4653:2431 with SMTP id
 71dfb90a1353d-5f01d0dcc72mr12915086e0c.15.1796723845271; Tue, 08 Dec 2026
 01:57:25 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203094248.DcCJc6HG-lkp@intel.com>
In-Reply-To: <20261203094248.DcCJc6HG-lkp@intel.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 8 Dec 2026 10:57:14 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
X-Gm-Features: Aa3M54rxSNxFWHie2ullaON0bKrsQSffD2M0cav6m4cqTDF8I50b6w2WmEnaEe0
Message-ID: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
Subject: Re: sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer
 entry defined twice
To: kernel test robot <lkp@intel.com>
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Takashi Iwai <tiwai@suse.de>, Chris Li <sparse@chrisli.org>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

CC sparse

On Thu, 3 Dec 2026 at 09:47, kernel test robot <lkp@intel.com> wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> commit: 191a27faf53edf9e9101901e402bfee49c44073c ASoC: cs35l56: Create debugfs files for factory calibration
> date:   1 year, 1 month ago
> config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/config)
> compiler: m68k-linux-gcc (GCC) 10.5.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 191a27faf53e ("ASoC: cs35l56: Create debugfs files for factory calibration")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203094248.DcCJc6HG-lkp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer entry defined twice
>    sound/soc/codecs/cs35l56.c:1021:10: sparse:   also defined here
>
> vim +1018 sound/soc/codecs/cs35l56.c
>
>   1013
>   1014  static const struct cs35l56_cal_debugfs_fops cs35l56_cal_debugfs_fops = {
>   1015          .calibrate = {
>   1016                  .write = cs35l56_debugfs_calibrate_write,
>   1017          },
> > 1018          .cal_temperature = {
>   1019                  .write = cs35l56_debugfs_cal_temperature_write,
>   1020          },
>   1021          .cal_data = {
>   1022                  .read = cs35l56_debugfs_cal_data_read,
>   1023                  .write = cs35l56_debugfs_cal_data_write,
>   1024          },
>   1025  };
>   1026

Recently I've seen several report of this kind. All of them look bogus
to me.

I tried to reproduce this one, but couldn't.
My sparse is v0.6.5-rc1 (Ubuntu 24.04LTS), while the reproducer script
says v0.6.5-rc1-94-g0d159c10.

Is this a sparse bug? Something else?
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

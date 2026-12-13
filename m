Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172492;
	b=5nW3r2Rge0s+2M3aTXwnlbvj8EvvoLrWPwtwMw7ajZgf6oTXxr7LruiwmY31nGHxw5G/
	 EaJRkiMx+78SpMLSNhrkzlUksXP30mT+tC2F0wgs8CoMVrN4yzC4SPaHHkRrV7Xu8hRfk
	 +jUefRxQBzB3ft+uyQEV7WmgRIS+7t2vIBJLOwtS1y883dtv/8UNoCu6LYUKZ5rw8nYS5
	 ZnaRtY4hVZQcMfOel+VszUhd6ii8bRmY/QW75KkGzkbQsH2wdXBURUXjHDiMtBKT0QZAR
	 rNEdDQUsBZf+euHMOSA9tPQfXDRiGDwVGcy4vZPdLw/4n4c0HKp1Z3b1Dn0ym+A5t8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e4urEPorQVdqQ5cCJooGYhdwEOVTSX8tK7EPP0Rvc5M=;
	b=xMSorBKOMhQYabZoX1NO4Nrv2OozbyM+N0Mkm28rJ0aH7ntHfb7iJxMZzV//2eLoQaC1
	 CcrcNgFBnfR3NPvlmL0w2pHTjkAO5daIrX5MHslnIa1UNWdldXjomCnKFjxq+Vi1qSq/K
	 xVtBtU+aEXQvJ3WfegyBJJBwgL5sSTnWY2gu7ee2HwhDaB4iwjIwQViGvyZ7AM6QKZ2h3
	 PTzWg04Zmb8lndT0iMrToYnj/E5Dmw8uIHrxsU1B1LRrnBP4y0pNxXyijlpehF9jdrtUX
	 BCoQbNwAeFlkB51vDDHLCBiI76XRFoy+0NhSsAaRlrgz6RgsbKDmRcYhA272EcuObTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dunnHnYf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2512D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 14:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2512D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dunnHnYf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so29197205e9.1
        for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 06:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172490; x=1797777290; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e4urEPorQVdqQ5cCJooGYhdwEOVTSX8tK7EPP0Rvc5M=;
        b=dunnHnYforCrHC/FWT4AkSRpXnnh2KymJX90YlGpCMOgQ9qv9NcLSe1GjTk6LOJogo
         5lDz3mosdMB3hgH0yUwoC3pBLmQ2cuWOHPp7ZKe7dMVCSLpqrUPl147mg+GQRtAgTyiC
         8IjxJ4nA8CuvCt3GupRepiOExUkSJe7jDlJcJKRtX5bfG6EhSXbXQnkVemozeNKJFbkk
         AKPTJ1Q5bqDblq5QHzhUfF4JiBKktC2ykIKkJHZFblaMZfY+nRRqRb75nl2jcuDhCB3T
         jlwxbvQdQDiZ6FhNxjbDV7vkedKdSAxBY0zSo/5Po1rtbDmOnpY4CZb2E4Uod639bq+J
         HCug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172490; x=1797777290;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4urEPorQVdqQ5cCJooGYhdwEOVTSX8tK7EPP0Rvc5M=;
        b=DLC3sttYK3LEnzq7N7/nnyRsYApBG27RE7f9TlSfPa0YddI/BXE0EV2gAKSKe6ieym
         SPeI7mWRRzP23k/zWhN/GES3co+UpGfDDbTesuFg6srEwGlnTR0r0ujhAMvqbIlcYfUu
         4JCcQuwtOq1GsgkPftviyK90/xSgmVX61cqU8zMuy++oI8M+B+qqM78KUiXHFOp63DyI
         Cy9LJznHfyQPN8z0cDAdefxgMC1nhp9KVdVmJMh1x6jPpDOOJBgHt/vLHuL8t4E2xeHS
         O9busxFuSf1j0P269SvYNqSSJpzlSOM7hb+wIZia/5xR26KO3zpATELkxTSxU0WLt04C
         EZOg==
X-Forwarded-Encrypted: i=1; AL+hErECDvqqwsePd5SUZLmv1ZlGtjp4lqiPQd2OMgw0sP/zrKOKmWuroMLOBChHbRuZlw2bz3KuE8YtkZr61nPj@lists.linux.dev
X-Gm-Message-State: APuU4Z/af1+LPo9eMIHZ5x/HjEBz0zw7W51Ro/BSjV9+mB5qNsJbEf26
	QnGhxqXono+dEWbYNH2iWn1SIr5szgcKLN1CoFxqY+ZhjgGjSuPCQXHo
X-Gm-Gg: AZFdTZdAeqG3hTByTAQVPUiDCqXpjhybg2jDSsTQuUeAx5KAj83wBjGW9t+Li7zglfp
	2ESY5Vaty1/ENOIWA8F7UyEh7zGJ7aVZvGs1aIQw4b7PrzD7ZNdnj7tnm00WaOHxO5315Hjxq6q
	nrXxgBvCLn4YbEO3PdOpQwLITCNY81ebxpPYRgmtF4kuMW7QNjtU0j1YYTiSZZCdWhtYqOknFam
	gt+beiTu6BeYd8+k8pUXvFJYf/XY/e1nByl++4YpQu/9SiIBinxT7X+Z0ng62t+Sn1D+YC+Ne8/
	wR3M99aiMQH33mdep+RyLgAWnaZM3XzLg7Tvegx5YtiDUflke7MIV4B5TyGn8AzEH/19/IbYAuZ
	n1/+J6TPCtvT9xlEGYzskGLY79Oub3f5ohSEO5JUc1fHGdw6gWLtPrF9OtFr8q2v/xneQ7n+Y5A
	+kvVkjqn8u+ssKL5MGSEj7PDnuNeTOzn5ekFrZQGF3SG/Izyd7Cmd/pzH9SVZjCjc2ZmxkaQLKh
	pwe/W/uN7I7qBf/vXi4XSQSSBf6O0S0qSgZj1a+281BvLyMnX7Jd7YuiArYjnZgHQFtptDtg5/c
	2sJDVgAsZ+leDTiVxzeUDOKfvBnHAyOZxbVV+Fo/knumkQmrMX4qz6ADbI/z9WoW3A==
X-Received: by 2002:a05:600c:8b86:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bd46dde7a4mr27408575e9.1.1797172490289;
        Sun, 13 Dec 2026 06:34:50 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm173954725e9.7.2026.12.13.06.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:34:50 -0800 (PST)
Date: Sun, 13 Dec 2026 14:34:49 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Florian Fuchs <fuchsfl@gmail.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: Re: arch/sh/include/asm/uaccess_32.h:204:1: error: impossible
 constraint in 'asm'
Message-ID: <20261213143449.48b91d53@pumpkin>
In-Reply-To: <20261213142050.7oFDbKNU-lkp@intel.com>
References: <20261213142050.7oFDbKNU-lkp@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 14:31:36 +0100
kernel test robot <lkp@intel.com> wrote:

> Hi Florian,
> 
> FYI, the error/warning still remains.
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> commit: 8b5dba9ea4a3f5ed994f03d6ca7686c49491b426 sh: uaccess: Require offsettable operands for 64-bit user access
> date:   10 weeks ago
> config: sh-randconfig-2002-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/config)
> compiler: sh4-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 8b5dba9ea4a3 ("sh: uaccess: Require offsettable operands for 64-bit user access")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213142050.7oFDbKNU-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>    In file included from arch/sh/include/asm/uaccess.h:77,
>                     from include/linux/uaccess.h:13,
>                     from drivers/gpu/drm/drm_property.c:24:
>    drivers/gpu/drm/drm_property.c: In function 'drm_mode_getproperty_ioctl':
> >> arch/sh/include/asm/uaccess_32.h:204:1: error: impossible constraint in 'asm'  
>      203 | ({ \
>          | ~~~~
>      204 | __asm__ __volatile__( \
>          | ^~~~~~~~~~~~~~~~~~~~~~~
>      205 |         "1:\n\t" \
>          |         ~~~~~~~~~~
>      206 |         "mov.l  %S1,%2\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~
>      207 |         "mov.l  %R1,%T2\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~
>      208 |         "2:\n" \
>          |         ~~~~~~~~
>      209 |         ".section       .fixup,\"ax\"\n" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      210 |         "3:\n\t" \
>          |         ~~~~~~~~~~
>      211 |         "mov.l  4f,%0\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~
>      212 |         "jmp    @%0\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~
>      213 |         " mov   %3,%0\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~
>      214 |         ".balign        4\n" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~
>      215 |         "4:     .long   2b\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~
>      216 |         ".previous\n" \
>          |         ~~~~~~~~~~~~~~~
>      217 |         ".section       __ex_table,\"a\"\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      218 |         ".long  1b, 3b\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~
>      219 |         ".previous" \
>          |         ~~~~~~~~~~~~~
>      220 |         : "=r" (retval) \
>          |         ~~~~~~~~~~~~~~~~~
>      221 |         : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      222 |         : "memory"); })
>          |         ~~~~~~~~~~~~~~~
>    arch/sh/include/asm/uaccess_32.h:136:17: note: in expansion of macro '__put_user_u64'
>      136 |                 __put_user_u64(x, ptr, retval);         \
>          |                 ^~~~~~~~~~~~~~
>    arch/sh/include/asm/uaccess.h:72:17: note: in expansion of macro '__put_user_size'
>       72 |                 __put_user_size(__pu_val, __pu_addr, (size),    \
>          |                 ^~~~~~~~~~~~~~~
>    arch/sh/include/asm/uaccess.h:20:33: note: in expansion of macro '__put_user_check'
>       20 | #define put_user(x,ptr)         __put_user_check((x), (ptr), sizeof(*(ptr)))
>          |                                 ^~~~~~~~~~~~~~~~
>    drivers/gpu/drm/drm_property.c:485:21: note: in expansion of macro 'put_user'
>      485 |                     put_user(property->values[i], values_ptr + i)) {
>          |                     ^~~~~~~~
> 
> 
> vim +/asm +204 arch/sh/include/asm/uaccess_32.h
> 
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  178  
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  179  #if defined(CONFIG_CPU_LITTLE_ENDIAN)
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  180  #define __put_user_u64(val,addr,retval) \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  181  ({ \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  182  __asm__ __volatile__( \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  183  	"1:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  184  	"mov.l	%R1,%2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  185  	"mov.l	%S1,%T2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  186  	"2:\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  187  	".section	.fixup,\"ax\"\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  188  	"3:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  189  	"mov.l	4f,%0\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  190  	"jmp	@%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  191  	" mov	%3,%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  192  	".balign	4\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  193  	"4:	.long	2b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  194  	".previous\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  195  	".section	__ex_table,\"a\"\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  196  	".long	1b, 3b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  197  	".previous" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  198  	: "=r" (retval) \
> 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  199  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \

That 'retval' is a label, badly named and I don't understand why it is both an
output and input parameter.
I'd guess it is historic.

It might be enough to assign the pointer to a local.

But I also think that the second user access can fault - the address might be
n*PAGE_SIZE - 4 and the second page not mapped.

You are also likely to get better code if you don't force the 64bit value
into a register pair. Pass the high and low 32bit as separate arguments.

David

> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  200          : "memory"); })
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  201  #else
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  202  #define __put_user_u64(val,addr,retval) \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  203  ({ \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10 @204  __asm__ __volatile__( \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  205  	"1:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  206  	"mov.l	%S1,%2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  207  	"mov.l	%R1,%T2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  208  	"2:\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  209  	".section	.fixup,\"ax\"\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  210  	"3:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  211  	"mov.l	4f,%0\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  212  	"jmp	@%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  213  	" mov	%3,%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  214  	".balign	4\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  215  	"4:	.long	2b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  216  	".previous\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  217  	".section	__ex_table,\"a\"\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  218  	".long	1b, 3b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  219  	".previous" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  220  	: "=r" (retval) \
> 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  221  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  222          : "memory"); })
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  223  #endif
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  224  
> 
> :::::: The code at line 204 was first introduced by commit
> :::::: 9b01bd9ee6408846c0553c03fb4b864353a845c9 sh: Split out uaccess.h in to _32 and _64 variants.
> 
> :::::: TO: Paul Mundt <lethal@linux-sh.org>
> :::::: CC: Paul Mundt <lethal@linux-sh.org>
> 


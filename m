Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098523;
	b=SR5yIJlEFdLBAK1BHIGKdk4TzpsAB3hOHss4QGRJ7KF9incoSZIzvs2v3H7hKDnX74UA
	 vm7ii9odOGdDo66l4F74YD4nCtnhWwbY1dlLEkVgJkM4e3M7DPvfYdHQiEvC0fGn+Lp5I
	 +PxQg7+JaAgzxJJYxtsFQpYC3mttsofSUj9+Jdu5+8EoGIGO4BU7MEiBp0sWpZiGQw37V
	 VVW1zT/ZCbJKzV2CeScitV9ewq5RTUd7jjC/uthIVG1yQ3xAmXxz4FOq5FibiT3EtdVEv
	 Gf0j2/FHP1Le9r+sRxasv+6P00Wfg0uNLg5crTFed4PFJmjCQ+TboS4N4n8jhjgZnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EROjRlK/DUzWsnb/Pyb+K+RWv8bTGLoBJmFORb5TFG8=;
	b=hH7eLgQyNbNmbZGAgkcKmAzwtBLwK6mnuFIxdWWVVSJNY9k3jyKgSYQcygyEP7Awv/0J
	 dWMPFUlvNRYXKooepf22Wa1vNGWhS83tyBcT6FmP9W9WRGSWpfgWzxeuVNBH/cuK9GZXP
	 ad6L4kJBceQV1yTMgZIoxWnTvXSXoH6XqrOHj/TSYc/bspJjVfPgxiKAfExO+VTO+uA+S
	 BtX2IS7feq/fqpO7FUpr7YBhg6cNkSmF8+t+qRYSmlqalhnZ8OhwKVg7vGjD7Valzq5rD
	 J7oI2eegvzKLLW0s7BV1iRbHN0hBLZmSwPupFi9962AWp2lDNhDo/SggqhHgSe6udRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzCjIX19;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC32606A327
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 18:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzCjIX19
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1533279f8f.0
        for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 10:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098519; x=1797703319; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EROjRlK/DUzWsnb/Pyb+K+RWv8bTGLoBJmFORb5TFG8=;
        b=uzCjIX19nbNPxDjc/OTorKSVcKSqG93oJ7hIJ5aGMdbu0VJ48Q9Si4huVLwdguz7GX
         LqjBgu0WBGqRIcngdWiqbCL9d7g6qwJQ4OJvZDxUy3QmUrupukj2PCr4BbzO9wdJHWNL
         3msSfSm0U6dq9jHqmASKx9Qy1g/DsaWEfXM77ZhkipGixn1oEnefyc4GpoSBjye+j9S+
         bElU1FuUtVb7eJ1Sxx6xbHR8QduBDN5vf4fpsDx/JRJ//AJv8CKTu5eKYCyQej9N63Pd
         rFivnNHft5HEnPVQoHploWHTri3Q4vaCqDJIdrcgt5gh7lADSlLeQUL1v12epUPDZJmj
         PvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098519; x=1797703319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EROjRlK/DUzWsnb/Pyb+K+RWv8bTGLoBJmFORb5TFG8=;
        b=CRgyMN6BWbQ0PUowJSnS5KpFGaEdXfFF93xJ2bvVLuFQOsAhEm3FgYqMjzfKmUvNRK
         uuIABM5NE9zl7dKat5QIa3Q/7N/B1rjbFxs0n/zi27de1FZA78SE/Q/5AJ0YWH58exDL
         tK7CPlagIy+jDBUBlEIzKArt5VZe4SC5hRDR17JM80KGcceddSfYmOHu0SCoEv56pgBp
         LcwP+2dSclsrXPUAnchwQETVtItV1lVQwZJVcSTzF+qeGDAwt97o581Rcymx4+FyD6DU
         8Kphb0xBT8GTm/IhNv45cdV6QBjM9Qk+kc9VbB2Je+5sV2GwN1IwIApNrqdSpk/TuTuC
         348w==
X-Forwarded-Encrypted: i=1; AL+hErE4SrPn1tUKp575RhsCD23SaAx4rwewU8s8tge7Kc8Kn1MTKfOLSs637BqA5wORaf0UuiR9Hvg/apYKFYRE@lists.linux.dev
X-Gm-Message-State: AB4q+uESBke2/8whE7dRpPfmujZUhadVHak1dLqStAKIvGqsFWtLsmd+
	MJVbZfUFJ0wqQFojZeMKDvWc+QiyTUFaAXLfg/qy0JIpsvhl6Zy7AcNf
X-Gm-Gg: AZFdTZc8x3RD6GW77GFFN9xoeFR+FHoZBrRTdZibgEQNdTrSFnHCfDDIu3H6MOgA6k6
	ZU5tYhyGpAOGxMurOooDhxBZvaU8KGpTxSNRLYQQkzpE+qnM9J2M4H1eng1DKSWHVysroaBdJcs
	MHJq6Gm0AuiZB348X5212yb3O2FefU5wPGKreMzTia4NnMSofNW7SoGteVtRAQb6oAhLbX9Zy4Q
	rXTN6NZnL0Q8faSp7UCPz5r3BiNt5mYrhzuZVUAg89W+MKrVL4w5arJ7Eo9V4bOh168uPzfxfvp
	h30I7yK4S39RHEX1FG7nf0Ck1KxbsndqypuUO0Cje1Wf/i8VZvWyOTh9RLZacmza2xak0Uglcee
	EH08nQKGgZS0GOiFMjcXIYT0cMpvDzZC7Z6bcTHwaeeZnCWUaZRJLbqX4D+95wRNX4n8XMd9AOt
	MaLjMPtq9CPlrGOEnd9l1+HXn8XyHxtJwzTqaUuoRmxrhGv0f4Txdpl/gyBCqDL4fbIVEE4vIXi
	FToLjL/9PDuQlvKGNNN2mH1AaIjVdTujl9gYPfWEAkSc9XLXZ9hyD6HJL0XM2j0HTz2x4F5/aWM
	Aiz0nZvArNy1MAXOMNvom31kaHEdsz4w/jc4A5d23V8z49KKsFjjw0Ca2hevwLcaqw==
X-Received: by 2002:a5d:5d01:0:b0:4e4:a56d:1eb1 with SMTP id ffacd0b85a97d-4e5587fe360mr2985346f8f.28.1797098518804;
        Sat, 12 Dec 2026 10:01:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm13815470f8f.11.2026.12.12.10.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:01:58 -0800 (PST)
Date: Sat, 12 Dec 2026 18:01:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Huacai Chen <chenhuacai@loongson.cn>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Jiaxun Yang
 <jiaxun.yang@flygoat.com>
Subject: Re: arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast
 truncates bits from constant value (3fffffffffff becomes ffffffff)
Message-ID: <20261212180156.178c1314@pumpkin>
In-Reply-To: <20261212164655.hx1jgMZU-lkp@intel.com>
References: <20261212164655.hx1jgMZU-lkp@intel.com>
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

On Sat, 12 Dec 2026 16:50:37 +0100
kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   c7e6e95444f8ce006354c276220cbcf1948d086a
> commit: 3d9aba6618d115750729bba2d1f8af180bd7d3bd LoongArch: Adjust build infrastructure for 32BIT/64BIT
> date:   8 months ago
> config: loongarch-randconfig-r2308-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 16.2.0
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 3d9aba6618d1 ("LoongArch: Adjust build infrastructure for 32BIT/64BIT")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261212164655.hx1jgMZU-lkp@intel.com/
> 
> sparse warnings: (new ones prefixed by >>)
>    arch/loongarch/kernel/time.c:41:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:54:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>    arch/loongarch/kernel/time.c:57:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:74:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:87:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>    arch/loongarch/kernel/time.c:89:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:102:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:117:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:141:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:241:40: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
> >> arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)  
>    arch/loongarch/kernel/time.c:100:18: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)

The problem is the definition of CSR_TCFG_VAL.
It is trying to generate the 64bit value ~3uLL (the bottom two bits are EN
and PERIODIC) and gets it wrong for 32bit.
(Not helped by trying to get asm code to see the correct value.)

ISTM that the value being written is always much less than 32 bits.
So CSR_TCFG_VAL (aka the mask for the value) can just be 32 bits.

David
 
>    arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, arch/loongarch/include/asm/cmpxchg.h, ...):
>    arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>    arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/loongarch.h, arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, ...):
>    ../lib/gcc/loongarch64-linux/16.2.0/include/larchintrin.h:110:10: sparse: sparse: undefined identifier '__builtin_loongarch_cpucfg'
> 
> vim +72 arch/loongarch/kernel/time.c
> 
> 628c3bb40e9a8c Huacai Chen 2022-05-31  63  
> d43f37b73468c1 Bibo Mao    2023-11-21  64  static int constant_set_state_periodic(struct clock_event_device *evt)
> 628c3bb40e9a8c Huacai Chen 2022-05-31  65  {
> 628c3bb40e9a8c Huacai Chen 2022-05-31  66  	unsigned long timer_config;
> ced7814d3a5c22 Huacai Chen 2025-12-08  67  	u64 period = const_clock_freq;
> 628c3bb40e9a8c Huacai Chen 2022-05-31  68  
> 628c3bb40e9a8c Huacai Chen 2022-05-31  69  	raw_spin_lock(&state_lock);
> 628c3bb40e9a8c Huacai Chen 2022-05-31  70  
> ced7814d3a5c22 Huacai Chen 2025-12-08  71  	do_div(period, HZ);
> d43f37b73468c1 Bibo Mao    2023-11-21 @72  	timer_config = period & CSR_TCFG_VAL;
> d43f37b73468c1 Bibo Mao    2023-11-21  73  	timer_config |= (CSR_TCFG_PERIOD | CSR_TCFG_EN);
> 81f5d15c48c441 Huacai Chen 2025-12-06  74  	csr_write(timer_config, LOONGARCH_CSR_TCFG);
> 628c3bb40e9a8c Huacai Chen 2022-05-31  75  
> 628c3bb40e9a8c Huacai Chen 2022-05-31  76  	raw_spin_unlock(&state_lock);
> 628c3bb40e9a8c Huacai Chen 2022-05-31  77  
> 628c3bb40e9a8c Huacai Chen 2022-05-31  78  	return 0;
> 628c3bb40e9a8c Huacai Chen 2022-05-31  79  }
> 628c3bb40e9a8c Huacai Chen 2022-05-31  80  
> 
> :::::: The code at line 72 was first introduced by commit
> :::::: d43f37b73468c172bc89ac4824a1511b411f0778 LoongArch: Implement constant timer shutdown interface
> 
> :::::: TO: Bibo Mao <maobibo@loongson.cn>
> :::::: CC: Huacai Chen <chenhuacai@loongson.cn>
> 


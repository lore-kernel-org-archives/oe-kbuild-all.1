Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797114172;
	b=d9OCGraltt60UBqsQwqwtajankOprE0K+Zwe7tBvkfbvEP3U7DiY71f+3spj4kh7a9jO
	 i1BhY4u3d137O7ts0RHi+gKCFQXMwQ+AMzOUXTdVpBMfe4giHjPLgo1VzJ+Qd8eMxBWs0
	 XHxiwFen66aEy3zoCtTbgoYzWQonn4EP5hh5vRGSaBGv0xbH5wrQfTix2UOS8clE0LY4A
	 0guhuIPuTrYk+JHyS5iFWA86V9lL/pfy/fmqQXALL41lGl9MoIUhvJ2XtWvrDzikHWVPW
	 g66/p32tGrTBVCX660TKpZyQB7UpGNe2DpHqFigvz7rMROCB4Iyqh5Y+IlXmIAex3jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cHHCJPk6HpExwrnGf4XoW80BPxrUG176+QNaLY/1nSI=;
	b=c2QDvlfMBPfcfAjv5/7jlu3m5SDZ/rz4wprLmn27RKHGQXpOAAYjDNVmDW5YSbR7Yajy
	 kSxl+3cB/XemfvumYPwFEdMjLpiAGdOk/pQyrnyuTNK9NPLAIRSNEOFKipWv23UmLoH+P
	 pZsOaItux3aqtb6u3OM5w1qkRBW/1Yz1OX//8j9t4aCfddlqEua5FyQmaHuZC5u6i+Kqb
	 oJmPUSdb9Lph4LvZMv6wcI2EzbXVbscDYyohwulOUdp8lrapY0VvK9ET+LkebURA22QJ0
	 FWxwDxwo1Ob+I0cZmtIMh1cHKn3n3pjMejIm2Gqvh3hZlizamXk/wXGUvZgLr1vNuPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openresty.com;
	spf=pass smtp.mailfrom=openresty.com;
	dkim=pass header.d=openresty.com header.i=@openresty.com header.a=rsa-sha256 header.s=google header.b=JdFBESK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D97606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 22:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=openresty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openresty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openresty.com header.i=@openresty.com header.a=rsa-sha256 header.s=google header.b=JdFBESK8
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1318237a91.3
        for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 14:22:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797114171; cv=none;
        d=google.com; s=arc-20260327;
        b=BCS92IPXCBiOMRflHL505DzEcGCfWCcLykX0TQMyXIR8/f8BHD7EXEBWgdYYH5sM19
         /Cgd8LSQ474TJyNPcH0uHFmDsNL7ZJhzLQPhqrqbmmADCuFNXaYbuaWCmUI8cyDE8oTR
         ESMFilP0bLfS8iJpEoitVT28HHuDhnxeaqMOuRVnnPPRURk3WpovlnY0MOuLq3vU8wRZ
         i7qK9TCe0PnqDqmlB+l0NDjW20JNd8SM1zY57tudP5rheJiqCmI4X3PW9urgAaX4Ts88
         8o4PHOBKJ5zQL7yW2bR1V+46j16ZgDSLD/ycKl6q/ugRGGQ+Y1mG34FUzuVii+C1oCgh
         PE6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cHHCJPk6HpExwrnGf4XoW80BPxrUG176+QNaLY/1nSI=;
        fh=6Y8KuHmXpmthcp5Kio/xfQ36XPjS9KLsT5TEJLYqPZY=;
        b=Z0HKgQhnracBsPl74VEjhq1riyC7mLEnujfb+XcUSs59a3Ay/lB2Im4j81/21r0pct
         wr7FSXGrtkmZXvfDqTe1xZ9ZsVktP3lxZhwev0WAXyDSfsbVyIXmoSLSbn91ZJuSoX29
         Yn7v8yztGpyF4kDBM25TsGHOhNDQaOcIF4DQlUnNmFTO05DuvHxD/ohbzgtjvOFuUSw/
         wXU38wvZJM8JPu4uukEeNkqKJEYUM2MHn6WqAuEaIHNdL4559KwoqLHtvRLW+EQJFo7R
         WOFEGr8ReC5eevvTagP6nKSy3l9tq9TUad/vnBEYIKFUXvHGqkLUFbYHHBSac+AlfGVJ
         bKqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openresty.com; s=google; t=1797114171; x=1797718971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHHCJPk6HpExwrnGf4XoW80BPxrUG176+QNaLY/1nSI=;
        b=JdFBESK8Fxqsan/k00yDIXXqw6/wsY6rh+8Bf8TxTQeYAWMqKsCCFM/iKuiwcHWSD0
         BOw2BfxqB3z/tYnsuSjW1SFMqeZh4AA39CRasYJPfsrAvWrgdDLXlK9rPYbW5avICuqX
         wyC/0Ri5RCVXHwqokik/cLPLBt9RiHCSpmAP03iCfje9PONzcJ7jHrPAHvn2E/skQd2y
         GvHWWKHG8UOgGCGGOlltMhS7SSgADzn8HFM/1EKqFNxne9hUdw+RvW4mGnBAGfHgFXu3
         BHabsA9mqXXS252HVw2rmHkzfnOfvnNFBwnv2LBANsN8jA3lKiQbsbu0qP7h6V89haCF
         XQTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114171; x=1797718971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHHCJPk6HpExwrnGf4XoW80BPxrUG176+QNaLY/1nSI=;
        b=xm2bHKnBnA1jzK6HCif1PS6ZK0UIiAseqS1e+QXYUtGOYuoKZ80QKwO3za3SLYnu/R
         0ScIQRe6Ggd5BTpuDtP+PQxpLuG0WWdOHatr9BZeZ0zemOzo8niHmufquk08Ic6S9iDJ
         aFg/YbhRUpEbaXuq1YxAVxG54BZdc8M3YghJjC882VhWeUqzHklPik4ReqZkbu7HPSH5
         E5CpA2bD/L0qXs/dTmNpYj5udKfieGd1EfuKpCVLoJIeLWOsawvmlIHVwk2yztSfsAh4
         cH5NFXAP7DTJjhgaK3gd55fdIEtUOKzy/d2Zrh1CKWwS8yAyvv0HsrpXYj9DGgoHQaCp
         3MnQ==
X-Gm-Message-State: AB4q+uGPbRS9GtzN30M2SN5GWtl9/w791qq2aXaAVXO39eetdK4S8g5v
	iYP1TOJnz/NmbV+WENG/EWMAIn6Ic2Y+ViKNCS+pdBsS7Iyu1sWmDPtAtoulu34AkflzsNvQGTI
	sg2izu/Z6PmmPCzIHdwUmAAL0JY5fd++gfWNo9Kgrlw==
X-Gm-Gg: AZFdTZfi0hzISkaxw3D1b0safKAqgxUQN1J6zPegiDWOCncknlved51Ishumol/vUHh
	+xIREyu0vpJ8KP+CaTvVGyPxCspC7XwnStRtn7yKUQJnttXdOu8ewhBntr28LAN9sGGnwoGFHhJ
	TkfmCHwmJ4qFL8bo9R/g/fX+MAiFN4LHZp1YtzWdqPgPHwrcb4idC7H1V1/9/gePEm30jzTRDUb
	GV9OUhmHXETNQ8pylgIuYdPwqpghTMVP1Z/1vZIIQWBJ/K9evT8OiVBy65259iolOAuMZc2JcpL
	t5D+XD0NnRFVamWryLGNrlR+lQlkpAOFBnyDDC4Il4AtwuzpZeTt62thgfcgz12pjOKYMCUfPRj
	5YAceKI2v6SUCMACSGvK8x1trheZWFBGy76jebLmDR625neiEQfNvBSek9UcGrnCvxmVUEw==
X-Received: by 2002:a17:90b:1f8b:b0:3a0:9c9d:eb18 with SMTP id
 98e67ed59e1d1-3b8ea0283a5mr1374839a91.54.1797114170812; Sat, 12 Dec 2026
 14:22:50 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212225248.lzfvXwk8-lkp@intel.com>
In-Reply-To: <20261212225248.lzfvXwk8-lkp@intel.com>
From: Ammar Faizi <ammarfaizi2@openresty.com>
Date: Sun, 13 Dec 2026 05:22:39 +0700
X-Gm-Features: Aa3M54o0Ud5AdcbKhCUcjnM_x5B2lMb61npOm_p1WzRSvm1gzqAuYMoNmzbjXgc
Message-ID: <CA+KFgX73ZNLrZYwV1Yzv2vUKskAnp9ofUJiWDDL--w6Xj7WQNw@mail.gmail.com>
Subject: Re: [ammarfaizi2-block:testing/af/io_uring-7.4 50/60]
 io_uring/advise.c:75:39: sparse: sparse: incorrect type in argument 1
 (different address spaces)
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, Ammar Faizi <ammarfaizi2@gnuweeb.org>, 
	"GNU/Weeb Mailing List" <gwml@vger.gnuweeb.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:00=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
> sparse warnings: (new ones prefixed by >>)
> >> io_uring/advise.c:75:39: sparse: sparse: incorrect type in argument 1 =
(different address spaces) @@     expected struct spinlock [usertype] *lock=
 @@     got struct spinlock [noderef] __rcu * @@
>    io_uring/advise.c:75:39: sparse:     expected struct spinlock [usertyp=
e] *lock
>    io_uring/advise.c:75:39: sparse:     got struct spinlock [noderef] __r=
cu *
>    io_uring/advise.c:77:41: sparse: sparse: incorrect type in argument 1 =
(different address spaces) @@     expected struct spinlock [usertype] *lock=
 @@     got struct spinlock [noderef] __rcu * @@
>    io_uring/advise.c:77:41: sparse:     expected struct spinlock [usertyp=
e] *lock
>    io_uring/advise.c:77:41: sparse:     got struct spinlock [noderef] __r=
cu *

This seems to be sparse noise only, not a runtime bug:
current->sighand cannot change while its siglock is held, so the old
code locked and unlocked the same lock as the new one. Only the way
the pointer is read has changed.

The same warning already shows up wherever ->sighand->siglock is taken
this way. With the same sparse version on this tree, kernel/signal.c,
kernel/fork.c, fs/coda/upcall.c and fs/autofs/waitq.c all get it, and
so does every caller of unlock_task_sighand(), from
include/linux/sched/signal.h:787 (for example fs/proc/array.c).

--=20
Ammar Faizi

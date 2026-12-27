Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798413311;
	b=NdH0hHYr5sEQRQN3niRmTQOds9lToYWtfndjAjjeU2zL6azpXdpU+2b8yQS6C5SqLKTn
	 +JJJnxfZrSQ15v9va2lUed4QYrjJJcb+EzediCLPBZqaOR0bbgF6FjcPeE19CmFiRqk3C
	 U8fqhpnc08+R0v2pJIO/SCCDwFQH7Q3X6GLXESsd0SoiyfE6+tBq3+frRsIQCbpjRzMJV
	 izuf3lZ0+MvOIAdCnbyAlPufCCwi0Tfd7idaqsdXmKfiw9NPAwPlQLFBViRruZgAO4xqK
	 3UOuSxiomiz67+Kb/SCk8vkcRwn0sGtrKHMmlaYeQhTxjDICy/3PHDj63bbGotfOceQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
	b=M1COaSQpScD9goWMOvtSvOonw5Fj3a2nwFau+klGrrhp/KMFMtR6yYtP53LXaqk7cwM/
	 dVsCODEci2HWLsrKbVt9dW/Y8LcF6i4+vF4ZiUrRBG0mwtxHCpJUjmgcyp4fXeTZwFho+
	 jquxTFj7ahTD4ht+iKs2efimIJnnHxD6lu4deYMfAgSdlnjVOU/SO8QviAl5gl+AFJWhr
	 KFHoj6voP7EUCaj0GqwVdPeLE90jWK8Daby1j00IjayTx6kpmcQ9b7Nl3aJkqsyQR9qLI
	 JnwfPj12ilOl4yWHAWXQ6N1GGtkMGJSUJg1a3ijd36F6LhwcUQ3n9J5PehFw0TrvDzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvlQZ208;
	arc=fail smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C9E606A32A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 23:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C9E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvlQZ208
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c48b25e077so29279461fa.3
        for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 15:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798413309; cv=none;
        d=google.com; s=arc-20260327;
        b=MPQfIX7nzbZD7GjTBvCfG10JEei02NCbszkC2qJ+RenVpGKXUDRW0FSbt2x7Idq0wj
         LVGi33kiD9r3net2VcnqMFJHk7lYnezHn6YnToKyelYwDGKN3tDVJtHUV6F1r7L4AIV8
         ycXc6McmUwxAJLGljVSCWiHBpq207w0U0mCz0u0uxGxtoBF1TkhoZVcDyRpZfMVofJQ/
         m3lSmhfi74uaWARy50lPAJSMZH5qsQqWM38FdQLvOVGXt/ZQwXB6fpQf0cKjutzkN+Dq
         wyQHZLz8XiDEkONL1T6z/5xF3NlVm154GNjHsQjjCsaCWEgyj829yxqPsnwS9XRk5+BA
         4rTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
        fh=o/S7Zms8K4OY+Q9n8fBa7uYiF1VcfpbGnTQcX7+xhEI=;
        b=kko9x1VaaHRZyxzE9oAoL2ui0ZM9KR23krCNBf453TihdP4PXiG12DKgD87vmKyDEN
         e9SK5awbCTpQmPdkaldKnasyFvbR5O3T7xTiuO8O9xJlaXS/TLq0uDZES9Jrf3OMX/IT
         sc4WRqODp1xAmHvYwfzfNDEBtxOaoIgphABgkyFVdqUTM/iZioMf+K9/85aP1ueZrNbO
         VgRp+jzgQyo6QxO7EklBcu0QLiD1Fhe1oSKTdy5L8CAde6PRUrppLOi0jc7bZWgwtFfr
         wxZY3gM8IP8+TAiGUpMcuTXsInEVI0pQH/B8heHcP46nHQARya6rB0tNuxSzLtdR7rk1
         mglQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413309; x=1799018109; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
        b=TvlQZ208B/1eMU58STIzVyx+/CcMcYHNq/pLr2EcNcc2dcDJk716wjOiSn72ApR5Uj
         7NLBE0CuelZceWGsXKnlqYEM9J2yv+XMy3X4YwUjnlEYIMvrFH6s2vgEdVnGudQSNZc+
         l0HFO/FifPVq3P7HG0ve7fCcIVyqIwj9oy0qSxc2UILpiQu86QONze2gTHAe1eUrUBq+
         20B1TU6Mfyy0YCjyLoKW7a8zgLT+P9nbSIa6j3WRO+sFzlWmirO5mCp75BZXZYsYK31R
         CyOCCPdtOTZrV95reo1YxP3thZSwDX18NM3fPVx0lO8zIi6PjS7SwoEWmzaOS8Etg42n
         lDbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413309; x=1799018109;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
        b=bp9EOQ89SHRgPqEnozYAvzk7jNCixoezbIKYlEuUx7/IpYHuPVu95mksmckq2ygSwO
         9Y6AHsfhuH9fDaN4d/G4lmcz0u2Z3NP6DpKi8yLEgv5Lbtl48IG8KnxoNann18rs20Hf
         IfacP+I6O1ayuS47wKF1vp6UT1LQbqXGT1p33pzIVR+AdlokT6KkULs8O83vcpALSBl5
         e6aLF+j55q3cABksQc0q2dNEAVXLj6xTwoVqMNh8RmrIkW1RtwfXG1dk1NXpryasLfqs
         mv98j1IrO8n/k6U1OJAHFh1SKoQiqF7oC4mx1xKZmIXEpB2ehN0zTWQWFY5XEFeuImW+
         JQ3A==
X-Forwarded-Encrypted: i=1; AL+hErHSW+v8uRMLgYlZGQR8k3c7a+EfwqU2HN/PZkT3vZLlfHDmXjlgiox5dXxzj8Oa8UwSd0BNfVhCsqv/3TSX@lists.linux.dev
X-Gm-Message-State: AB4q+uGdfdgRPNrkYLtgb8AY9t8L0wC7Qz4M7t9Fq7kLftPwp0JJTEHC
	WoHD+pJUvp8mCPa2LQdEWZEzSPasf9CiCJ/zFhnpnP1fjv0JYpJHOw84iGRPIXvvPbye+POW0U2
	c6p4NTT6O9dNVZ4HH7xlbxcTuH/E2XX0=
X-Gm-Gg: AZFdTZdLPrB7rYoMDPHWCcnCrbjud2OATOQKBuWUQ52xOILyekH72HBLmXzWndcF4FX
	YcMrc21juxNBWYi7w0ADDEJB5aBLk2j8fi2nP2hU5DTx/4rY5HRohctVEoLJGzgK9lV27qzq5Jn
	kkgyheJ0vphkoLJ+bqLn8lMHsNYJGWZGPA982u3aghcmPEYDGURU701ex1vCqXmIHtI2MJmuP9s
	A1hwaA0xR//oaQ24ZZ6bjfAYO9TqcFSGWhsdjJhF/MU5SNONXCHilkeyucmOX8wLRphIJO48G/8
	+6I7rQDcxJs6WxZbrOq8VfpMC8I9dlgUUZDJCq3rC+vRpEa03FTYkONrVMqfzohgOUva7Fn+QEq
	DP+LQlx3CIGpAOZEqcslN7nCA4cnlFnDdGc/3c7QNyyKn9bMOlXZEhI/BMR0caxYQxPMJ3Ehyky
	C4nC5AJQEPk64QrAVMF678yiLE05PGI/hW62DdyjjXBfn6L6mwjq5CD1VTrqhWDJxqlZezgkzc
X-Received: by 2002:a2e:9a10:0:b0:3b0:298d:3b56 with SMTP id
 38308e7fff4ca-3c25413f2bemr38805401fa.18.1798413308627; Sun, 27 Dec 2026
 15:15:08 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <276f2d4-ee8f-83ab-b10-b568535c48a@inria.fr>
In-Reply-To: <276f2d4-ee8f-83ab-b10-b568535c48a@inria.fr>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 27 Dec 2026 15:14:57 -0800
X-Gm-Features: Aa3M54rWI1n_r5Lurg-9C1RbfnH-KPLZTfkZZOgZI48WJtOEKiIVbhc-JWRm46g
Message-ID: <CAOQiBWMxNbA9oqUpbs3Z9TsonVwQ88PLg77Q2O6bKfps_4cA8w@mail.gmail.com>
Subject: Re: [net:main 91/117] drivers/ptp/ptp_chardev.c:27:1-20:
 ptp_extts_enable() asserts &ptp->pincfg_mux is held but lacks
 __must_hold(&ptp->pincfg_mux) or __must_hold_shared(&ptp->pincfg_mux); check
 prototype (fwd)
To: Julia Lawall <julia.lawall@inria.fr>
Cc: Jakub Kicinski <kuba@kernel.org>, James Clark <jjc@jclark.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, netdev@vger.kernel.org, 
	oe-kbuild-all@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 27, 2026, Julia Lawall wrote:
> Using __must_hold causes clang to check the call sites.

Thanks, Julia. Clang 23 confirmed that annotating ptp_extts_enable()
also requires passing the lock contract through ptp_disable_pinfunc()
and ptp_set_pinfunc(). The caller paths already take pincfg_mux, so
the follow-up leaves runtime locking and the lockdep assertion alone.

The PTP core objects built cleanly with context analysis enabled on
net at 38541e187605. Compile-only controls that omitted the lock were
rejected at all five entry points: sysfs and ioctl for EXTTS and pin
configuration, plus event teardown.

GCC 13.3 also built the three PTP objects with warnings treated as
errors, and 100 modeled teardown and shared-PPS runs passed. No
physical hardware was tested.

The separate PTP core patch is now posted, with both Reported-by
tags and links to the reports:
https://lore.kernel.org/r/20261227-ptp-extts-lock-annotation-ahmadexp@gmail.com/

Thanks,
Ahmad

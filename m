Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261497;
	b=pRP1qkicAspHHVjnVxiW+Mw5RbEiOOMdN3kod4m5S8Ef+MYN9NHK6zEWslTEs1+eFLpf
	 kyIGlOCU4uQY1eDyUkyFP/NoAupVffSnjzhJ5oLQzoYfubswRLiwJwFATh9HdW6/TxYfV
	 gbwTLSvAgkhxwhlKLhGkVJ2qHH2Kn+nepy/mPqT0AnvLX3gbFKXAMFt5fDGz6tvNkpPP9
	 pZvIwaXd9WnloS5kUedQ3p4XPbVTXpqtENUy/Qa3lGuOu8dNk+wsXTW74/ztsZG5dfBSC
	 igR0SsfBzn/olgOpxDtKSsuVizwgduDZL+V3htBcvdlKjWb9duFUa+Gnf4JsqIPBpOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=6uF3KEJ9vOcwcCmbKqKKi5GENTqFTLI9OlwXtL3jZmI=;
	b=VQ0VDPBE43JlJzjNsWD0S5jEjsILV8+WG6j1fIIdjnvh3fjKCSf9PISU7YHCniwG5Er7
	 AppP+UozPrXT16/GqvLKZclf8JGi5lvk0wEr/XDys+ZG69yXL4xCCpAl+SJawkHA7MsQt
	 cTs1I42D8ZBu6J5LGWTErKcazqDE5g80NITthK46LIzVprTyiTvj9OSu5hKNWMmaJq8Em
	 i2fHAm6vt3ZjcweD7Fb/k1S9kFf/IKwBAMyFKB3RRGu9ipBhQVgqQLTg07mEG/k89PsZA
	 oRDWWgWM6uyHjUVgLRdlM7Gcgip83iCHqckgmtMKC+pGPIDofswVxO0brCSp8WRqoBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKXfZPfI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3157F606A330
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 15:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3157F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKXfZPfI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so2766774f8f.2
        for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 07:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261495; x=1797866295; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uF3KEJ9vOcwcCmbKqKKi5GENTqFTLI9OlwXtL3jZmI=;
        b=yKXfZPfI+eePHDRYi5stT/nD3V/5S6pAAgKmq9dti7ghkr8fdEWobvQjxGhrlX7UNS
         umg5bd5VbjDpeGTZHh3CqLm5e1bNxqfmXdRRnGj58yFjOs0tgyHuUWh3CuFW1fKHiift
         FgYccAJbVzvjgT5GnjeHnXiQwsluxfYeJvm3l0PdFFyGtOkO8dkDUSWZnxJ6mi5gU1jq
         GRszvhPzbbXaD2RmoYNbdtfLjUx9Oazt7AZCFXkfqG03tyeEkL29oJZO68xqeteZ9403
         bTxy1kW6Cq5jM43X++djZyEIiNu2EG5KKyZhLVl0+L2wtCakz8DlVXxaioYtxMCEd0kV
         XcPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261495; x=1797866295;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uF3KEJ9vOcwcCmbKqKKi5GENTqFTLI9OlwXtL3jZmI=;
        b=s5fO4dpu9yMc5NlFZTBG7VeOLFaicxj/FKjLyZBKjKfDMvmvcctwfxNZSFqorY3zan
         aV2Sy8v+dFzKqUIqFUAP42/VPeVu5SHv/ACVsIbny53ARVoWwC6z8RNW55fJdEj2G6Ad
         1eeleZdstlRDSvbPLgKudzNdptBrbrGMc3L+FqSnXFT5MuH65gCdgnWuk20jhxFoy1Vm
         b00QVoAsEou0KQWwIhL5PKdi+PnR8FwqVHEJ5nwewY+wWZ8hE0+AmZo7vx/jmJvQdoJI
         Gl4Z1OKXy2LNmNjATMJq2BVM68FlwBcwUyXTxB3xHXehEEsovG1JCZ2u6NfZx7JB5vzQ
         jnwQ==
X-Forwarded-Encrypted: i=1; AL+hErES5ZQzytfhpuDtSQ3nbRm1xlpFbgNfWKbrCVDO5+DdS27aiQTi69kEZcgc0W36J5D/5le9+G+YKPeiF3MJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9xJaQN2oOCuZKOmamO0/7c5NbqoZFiPadnAg5SQ8d6Tnwh4F6i
	UNqjVObnmpMs5T21/vXrWXxtpA235v5y0K5R3ntUPRMyN4lPpHt8/cCI
X-Gm-Gg: AZFdTZdwt1RosAXEaLWpsMtBhhBFXtBHu0OME1RouOtRaDifMdVRpbM886wdj6Ravbi
	tJSb8KilwIZj8jv/rCwMvBE9x3aW+NTPcsN/JaUBWn0ICdarxetlztwgRbsGsXF1XWkxEra9UYf
	EYlNtcSPPQmrGHxo2oswvdyfUbLbG/4JjAzkE4TPfMKMNotaqz05X5GpMByU4rtEEW1UUXgdU2P
	9HsoZBUcKDOjkesqbxSrENG0cMJ7dnT5PzWZqiYTiIxzBbgkT7B2BrK2tEDYgWfQ7yG/8DcaTX1
	kzrAhCNI95T34wOVoqY2u1N/8vBxfMiTT8qgCWfaMJN3FYVhPx2GPf2IOpZgMY116+YHVbtZsYH
	bXv3Eg6Q1MWawrlZOM3dUWUluYM940rUQEggS8tQU+jpbMAhC3E//vSFbkfXyrOQJ7BQrNCplLR
	HOJBRF6NQ71YVDe2BQp8a0UZE5I2QUFppSGmgb0seH1ZoyZyzh6E5Qf8nq+j5RF13Fqdsx2wlF2
	QaFT9NdRae0zSGYgT56KOdk61h8qFt2pFVji3xz8ZrjrGLFGLFsm+rr0BcesG5L//5yy0i/pXlr
	qfhO2y2YALMNzU531tNVHENLrMmGXbxMAZZO2bOQeY6YgpA5eWF9tiSS1n1+X8C1m0LdrhItCPV
	xnciVpyVtLMuz/IL0rZa9GiwxDaqlDIHaxxCl4MevQmZHjYL7OfRJ4VVNjNb3dKoM8mG/nzhBqf
	76chwjccOxcGqcvZw=
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr50756525e9.29.1797261495365;
        Mon, 14 Dec 2026 07:18:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm204730695e9.4.2026.12.14.07.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:18:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:18:09 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev,
	"Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 9/30]
 kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously
 assumed 'b' could be null (see line 8108)
Message-ID: <20261214155307.sdvCX844-lkp@intel.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 9ca8e957e2b1e28c285c1e87a598ec7f7a86a469 [9/30] cpu/hotplug: stage target-private resources before boot callbacks
config: x86_64-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214155307.sdvCX844-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261214155307.sdvCX844-lkp@intel.com/

smatch warnings:
kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously assumed 'b' could be null (see line 8108)

vim +/b +8111 kernel/trace/ring_buffer.c

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8100) static unsigned long rb_cpu_prepare_pages(struct trace_buffer *buffer, bool prefetch)
554f786e284a6ce Steven Rostedt               2009-03-11  8101  {
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8102) 	unsigned long nr_pages = 0;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8103) 	int cpu;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8104) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8105) 	for_each_buffer_cpu(buffer, cpu) {
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8106) 		struct ring_buffer_per_cpu *b = READ_ONCE(buffer->buffers[cpu]);
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8107) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8108) 		if (prefetch && (!b || b->nr_pages < 2 || rb_is_static(b)))

I assume that b can't actually be NULL?

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8109) 			return 0;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8110) 		if (!nr_pages)
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8111) 			nr_pages = b->nr_pages;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8112) 		if (nr_pages != b->nr_pages)
                                                                                        ^
Otherwise prefetch could be false and b is NULL.

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8113) 			return prefetch ? 0 : 2;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8114) 	}
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8115) 	return nr_pages;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8116) }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


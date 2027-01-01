Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801166;
	b=ksBNt1e1harRlmnEh/XE870Hm+7ySdjxgVx+u/owffEF/MRrXJHAN6J+or/epSgqBtXS
	 9gue0Ytp8wJV0oRzOJ9y7qYvp/eZPPywRdt5QEro16tBJ1rz+F9/OPu50/naDeenmYY4J
	 VXekfW+/qO4oc7r/+5WwDunGG8cuR/Zxv8RCxyQKYPjwfysYjwJrDae0ikDKXmp2u3FJy
	 JYM1J8AlRMe1Du5IAX1lgfFlLt0RltdQbfJIuNuZUXYLVL4CAXiYSwNTjjRfe6rxqkqJk
	 ldFYw3Jr+QBldR7m2bWUQgBENOFRsjCWJYmP91iYNsqlidiknaM6WM0/JO8wg2smV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=pTPaBk7oQWn8eerGWBsvSfeIZzHRSXWBVYUoocDFRcw=;
	b=nPdkEq8pGk9U1AK4q3QvPshVQvx9tKM4uVSHo3sWkyPFOfLzYHIbRrkLcq9IDn9ZrtfM
	 piA/FV5JjPXh3thQ5WReC0JjYnEkF5xckVqbXwaaASKXrWakVSWVr89tkPX/cBmBoyHh9
	 7k7h+e/DL5hx/+U8nk+X9H9npFTOXvUvILneT4NQ78g9h8p3+Ew8trTMpbsTJOVOIAv0n
	 2certhhfrnyyHHCOJoBXKSTCHl0vXNKt9bUOaZtDS8P0jB4kSSDGJrW74u8yygkIm6Fli
	 jRLHcWZEDZYV4CZubDztZGU0Mh6jaqI5FK6P1Xvgx86BQTojqPq9szYpN/tIOsj1wmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+VNOWDI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95116606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 10:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95116606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+VNOWDI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so44431435e9.1
        for <oe-kbuild-all@lists.linux.dev>; Fri, 01 Jan 2027 02:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801165; x=1799405965; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTPaBk7oQWn8eerGWBsvSfeIZzHRSXWBVYUoocDFRcw=;
        b=x+VNOWDI9isvJFI12KF4+ojz7W8ey+2MCyb2ss2bDlBGrj/H0uEPm7e5T+5RZx7UWi
         iqU/izSXeEHfNFmJhy2tyuPkdkfgDbapTe9hxLCmggk3rXzy/j98c4ck8h/8WLXu08vq
         r5y9UjszDRS/wRPpwdLhBwHSrNWfXYygy4otEop8yMUPhC/GYOjJBXXpedu84YG+TqGH
         ReQZlZS+2ST9NmMjwS4gxKDza09E/XrR91q9VZiTi/eVCTZV09aysAchh+vnTg0Rfq0t
         pFDBh7iZ+pMg17ZrXTSd2HWEtWPfDp0bY7vRH/vzfR7WEmTqf2RfyFxUieay9m9ZTgBY
         TwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801165; x=1799405965;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTPaBk7oQWn8eerGWBsvSfeIZzHRSXWBVYUoocDFRcw=;
        b=JdD7zsKbSrpPxnWr9xQaejUxjFCiM1X0ioKDxhEQPEq/pAZ7icJQH+P+DXSdk4+230
         j46bZsE3Y0EY4VAgfWefnwMMZ5VxGcteeN0UA/KUTQYRrfhxSEzniREMVDTOivGq0u8Q
         sS1CTCkVWAde4tJbZ1eYLffAO76CMGyAT6exa/T6WuU+EaS+w6R4YdIL2kGConVI/f9D
         ghtBw8Hvr7AL6+rK727hrRQIDe0j4F1mfiqPCb+sHOm6EoL6YEddeByqma8r65fcjp0g
         VqZpfKIXAluPx3lL0918kk0D++/eKyba7YJx5tUbNrxxQWP7iGwGqw/QmZmZLRGIUtUF
         ifSA==
X-Forwarded-Encrypted: i=1; AL+hErEtwhe7RiknVJkfB4Etq1GC7Oeo33cULG+vbbuPH+IyCmJ4gDdbzFNPyjGr6DdKbbeOpHS8nJnRdgb9fG13@lists.linux.dev
X-Gm-Message-State: AB4q+uFxsFaMZl1NqFwybyOh45bF0vGCuNmG8p7OgI7oBDOae6Vvjw0i
	XRo0AoZfxWzdMOZvCc5SXIdcIH2ZfGg+atEgsQmk7D90tcenjlBgAdNo
X-Gm-Gg: AZFdTZfA2MFUDYX9E6hlhAcb9pYIR69v2owgN6N1Fn8jKB9becWOAAGIIrv/AH5Tme9
	s5d7mRhX6/SGwq89xsL+lWqMn5SZWFktiqOEhMzRXju/v3P7Wjar0TYkYGXGx2NMIRd1bK4k4pq
	aRcjEEHgBzv0vpF8R0txFCypxfOBNnGku7nTfUuTlx5GBmW4j+ANin23+/Cf58mkk28ZistvwGz
	40q2mRzxQ85uBFqK/Ns9gfqROcLtJ2DUOACYYEIpj3glGxyyhJQ8FQ5Pt4P1zhfLUn2OYF+CfTj
	PxbW4iapRSU3rY46VcspivVNTE5AURbmMgwuADq0L1SshuNfAWkpjWJee4YURd36qS/+U+P5qDd
	EMWL59orYgz3s9eCW1Z5WvrkxKwALvMnK3tImbp02btcFnpJaTQ4L/ASbW5MsNZY6PABoU84zg1
	pPvcj+UrmyS3e9E+fiQD4gMdYb/1egU5JCCph3KW1KTN0KV+x4zxOFpEuEYXOhYhr96OeMYMAmu
	GVcR0wKtvVuKZflC/10PQDdeSUz12A6N4m3nR1z6NxnImPBSCGPY/IkOuUfLYviu0W7FFWn7Qyr
	XB9rt8oiKcn/vCBQclGoZgyQsoHZzAuzjS6kRP3VzPaqmbWGXuEltUMn0+yNri3Qa4rys1lrEMM
	UL6l3IsQl4VobkWAnw1rUYEVXk24LeS8a+/2ka3Fh5Nuscq6n5c8jvCtJrRVy/t8uuTZGWNDyy1
	fK79qmokyWCuw=
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr375713995e9.17.1798801164787;
        Fri, 01 Jan 2027 02:59:24 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm124476725e9.4.2027.01.01.02.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:59:24 -0800 (PST)
Date: Fri, 1 Jan 2027 13:59:20 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, SJ Park <sj@kernel.org>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: [sj:damon-hack 230/249] mm/damon/sysfs.c:3262
 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global
 &damon_report_cpu_cycle_lock'.
Message-ID: <20270101114737.mePkopcS-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   8f058a6810c28c0cfc08054f93ce4ba8691e60ba
commit: 75fb6ebcfb39a7c1f21b7e7cb3b542c201ffc500 [230/249] mm/damon: move perf event handling from core to sysfs
config: hexagon-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101114737.mePkopcS-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270101114737.mePkopcS-lkp@intel.com/

smatch warnings:
mm/damon/sysfs.c:3262 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global &damon_report_cpu_cycle_lock'.

vim +3262 mm/damon/sysfs.c

75fb6ebcfb39a7c SJ Park 2026-12-27  3246  static __maybe_unused void damon_report_disable_cpu_cycle_sampling(void)
75fb6ebcfb39a7c SJ Park 2026-12-27  3247  {
75fb6ebcfb39a7c SJ Park 2026-12-27  3248  	struct perf_event *event;
75fb6ebcfb39a7c SJ Park 2026-12-27  3249  	unsigned int i;
75fb6ebcfb39a7c SJ Park 2026-12-27  3250  
75fb6ebcfb39a7c SJ Park 2026-12-27  3251  	mutex_lock(&damon_report_cpu_cycle_lock);
75fb6ebcfb39a7c SJ Park 2026-12-27  3252  	if (!damon_report_nr_cpu_cycle_perf_events)
75fb6ebcfb39a7c SJ Park 2026-12-27  3253  		return;

unlock before returning?

75fb6ebcfb39a7c SJ Park 2026-12-27  3254  	for (i = 0; i < damon_report_nr_cpu_cycle_perf_events; i++) {
75fb6ebcfb39a7c SJ Park 2026-12-27  3255  		event = damon_report_cpu_cycle_perf_events[i];
75fb6ebcfb39a7c SJ Park 2026-12-27  3256  		perf_event_disable(event);
75fb6ebcfb39a7c SJ Park 2026-12-27  3257  		perf_event_release_kernel(event);
75fb6ebcfb39a7c SJ Park 2026-12-27  3258  	}
75fb6ebcfb39a7c SJ Park 2026-12-27  3259  	kfree(damon_report_cpu_cycle_perf_events);
75fb6ebcfb39a7c SJ Park 2026-12-27  3260  	damon_report_cpu_cycle_perf_events = NULL;
75fb6ebcfb39a7c SJ Park 2026-12-27  3261  	damon_report_nr_cpu_cycle_perf_events = 0;
75fb6ebcfb39a7c SJ Park 2026-12-27 @3262  	mutex_unlock(&damon_report_cpu_cycle_lock);
75fb6ebcfb39a7c SJ Park 2026-12-27  3263  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


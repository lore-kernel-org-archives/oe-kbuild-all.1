Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836768;
	b=SH+WX3G1PgVioT1W7Q8J6KHZtXwONlXfzKeN9ibtbECIk7vz4zaD6Qw15UilGzPiWDCv
	 vW3fdF/o/EhB8gd5rFMOy7g4b7oo8LR0hG1YTBN1g5O55N5SWouBVzOO1X6yH6QF2yW3F
	 P3TvGnGHdtUF40t9c8QNQO3HmgRap0erp/X0K3eBQVyeAWOPMG1FZf0cSGyudIYfbS642
	 etMrC/c1t9V3cgk1l6Blk+lLGNEzfkwT0+1UiTsYTAk5es5ZjsB3oNUixZ1YSFbEYJV/g
	 OS2SlGYqsbvfl1U45q8mUCqQV9g8gANjkAa5RSxBFGJbM7hbuYbeWsqwIqID90FFeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836768;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=YhLSG8B1wMpxp+UMt0FV570U19tQiqVU0t6e3A5CIh0=;
	b=uh++9vsPbih1h0Sum/TFgodL4eUfB2SaSXaqKohJnIIBRlss4SBC7H1KXaP3UaZXXjEm
	 J4Ro+D+oyPCmLINK92fAeeLI9hWfI4/1eMFlN7kTcS1/zL3Xs+T48UWpZiRRVZuDcFCEJ
	 C0lw0ggXfisMHucTugtRLMKNur0hjMWPWUbIezrX5qdCS5Qf0HPFiPSKKa0RejtMlIsRB
	 +xJncugyuYhGN9inS6KEftPCZfIc02ptOvcPW+D5rBqbi3ruRltn0XR5DZJkGakcDGEI1
	 l4W58NZHgfaZUdt2sUJ2yqDgN42iUvJzWjNxOdOUlRYaOy4e7hxF7MmNx88AdKcwmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=OD8KD6ji;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652FD606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 17:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 652FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=OD8KD6ji
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YhLSG8B1wMpxp+UMt0FV570U19tQiqVU0t6e3A5CIh0=;
  b=OD8KD6jiioo62k0pZ8brAYFpnwgVkRJZ8vSiG2GSXQoC5LaDIOjz2/Nn
   sJdU75KWZQEN1ZXP21VHf0vTuc3DKgZF3OHwGa7NOYlD8Oqx68U0v45Lz
   ba4UOQxXTcwraVqsMIUyffiFF8REVb7DmQt7wv0RJNdiPVH+CmlmkyvkK
   o=;
X-CSE-ConnectionGUID: FQ4T4dAtRzybV+Ff7ur/QQ==
X-CSE-MsgGUID: wdVRKZ/0Ra6IuxffKdx9aQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,87,1794870000"; 
   d="scan'208";a="309745543"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:19:19 +0100
Date: Wed, 9 Dec 2026 18:19:18 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: oe-kbuild-all@lists.linux.dev
cc: cros-kernel-buildreports@googlegroups.com
Subject: [android-common:android13-5.10 19/19] mm/damon/core.c:973:5-33:
 opportunity for str_high_low(metric > scheme -> wmarks . high) (fwd)
Message-ID: <171ef35b-fe82-100-471b-ca224ca027af@inria.fr>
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



---------- Forwarded message ----------
Date: Wed, 09 Dec 2026 17:38:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [android-common:android13-5.10 19/19] mm/damon/core.c:973:5-33:
    opportunity for str_high_low(metric > scheme -> wmarks . high)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android13-5.10
head:   58f4c30edef95aad1bff97b91c8d9a1e4f6ffdfa
commit: 62bd89b42a99fc89a121d5f508b680e4b822ee5e [19/19] UPSTREAM: mm/damon/schemes: activate schemes based on a watermarks mechanism
:::::: branch date: 30 hours ago
:::::: commit date: 4 years, 8 months ago
config: arm-randconfig-r2100-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209173246.L3WjzyRj-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3cb38473490d04b67dbc30c247b6a0836bb0682a)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261209173246.L3WjzyRj-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/damon/core.c:973:5-33: opportunity for str_high_low(metric > scheme -> wmarks . high)

vim +973 mm/damon/core.c

62bd89b42a99fc89 SeongJae Park 2021-11-05  955
62bd89b42a99fc89 SeongJae Park 2021-11-05  956  /*
62bd89b42a99fc89 SeongJae Park 2021-11-05  957   * Returns zero if the scheme is active.  Else, returns time to wait for next
62bd89b42a99fc89 SeongJae Park 2021-11-05  958   * watermark check in micro-seconds.
62bd89b42a99fc89 SeongJae Park 2021-11-05  959   */
62bd89b42a99fc89 SeongJae Park 2021-11-05  960  static unsigned long damos_wmark_wait_us(struct damos *scheme)
62bd89b42a99fc89 SeongJae Park 2021-11-05  961  {
62bd89b42a99fc89 SeongJae Park 2021-11-05  962  	unsigned long metric;
62bd89b42a99fc89 SeongJae Park 2021-11-05  963
62bd89b42a99fc89 SeongJae Park 2021-11-05  964  	if (scheme->wmarks.metric == DAMOS_WMARK_NONE)
62bd89b42a99fc89 SeongJae Park 2021-11-05  965  		return 0;
62bd89b42a99fc89 SeongJae Park 2021-11-05  966
62bd89b42a99fc89 SeongJae Park 2021-11-05  967  	metric = damos_wmark_metric_value(scheme->wmarks.metric);
62bd89b42a99fc89 SeongJae Park 2021-11-05  968  	/* higher than high watermark or lower than low watermark */
62bd89b42a99fc89 SeongJae Park 2021-11-05  969  	if (metric > scheme->wmarks.high || scheme->wmarks.low > metric) {
62bd89b42a99fc89 SeongJae Park 2021-11-05  970  		if (scheme->wmarks.activated)
62bd89b42a99fc89 SeongJae Park 2021-11-05  971  			pr_debug("inactivate a scheme (%d) for %s wmark\n",
62bd89b42a99fc89 SeongJae Park 2021-11-05  972  					scheme->action,
62bd89b42a99fc89 SeongJae Park 2021-11-05 @973  					metric > scheme->wmarks.high ?
62bd89b42a99fc89 SeongJae Park 2021-11-05  974  					"high" : "low");
62bd89b42a99fc89 SeongJae Park 2021-11-05  975  		scheme->wmarks.activated = false;
62bd89b42a99fc89 SeongJae Park 2021-11-05  976  		return scheme->wmarks.interval;
62bd89b42a99fc89 SeongJae Park 2021-11-05  977  	}
62bd89b42a99fc89 SeongJae Park 2021-11-05  978
62bd89b42a99fc89 SeongJae Park 2021-11-05  979  	/* inactive and higher than middle watermark */
62bd89b42a99fc89 SeongJae Park 2021-11-05  980  	if ((scheme->wmarks.high >= metric && metric >= scheme->wmarks.mid) &&
62bd89b42a99fc89 SeongJae Park 2021-11-05  981  			!scheme->wmarks.activated)
62bd89b42a99fc89 SeongJae Park 2021-11-05  982  		return scheme->wmarks.interval;
62bd89b42a99fc89 SeongJae Park 2021-11-05  983
62bd89b42a99fc89 SeongJae Park 2021-11-05  984  	if (!scheme->wmarks.activated)
62bd89b42a99fc89 SeongJae Park 2021-11-05  985  		pr_debug("activate a scheme (%d)\n", scheme->action);
62bd89b42a99fc89 SeongJae Park 2021-11-05  986  	scheme->wmarks.activated = true;
62bd89b42a99fc89 SeongJae Park 2021-11-05  987  	return 0;
62bd89b42a99fc89 SeongJae Park 2021-11-05  988  }
62bd89b42a99fc89 SeongJae Park 2021-11-05  989

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318093;
	b=IwxI2B2UJ8RaKgj+vJ2SRLC1S1BPY6amaNWCNKwPsUZuoC+xyN6SWdbnfgLQBwLhdqHX
	 MPdcYGdYBqooZz2Hiqo7OmlkuTN9dYtoSG0dsY8dC+ZuzBtp7HQnBqIMDllrcV4eDln/I
	 oUIYnSSJuiJpEhHP9f1uy2xqwnoKMN5pIU17tWgU6UofHaHzmllo9TWhtQh6b3SExUVpd
	 /0mPnwZcHy88s+aAmeNAQw2PQrNfNKYo1hpAVOfmJn5nvQwrVLQuCw5pvGQlgIuFNE35G
	 oN7EqTpNtgdTz4Y1wYIL9UXj8HGRDNDeF4iS5x8nchLmVAYgsemfkAoA7X2R0Nc0GeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=1BkIsFx6PsDO4JakvwmLfzlkFZNVsXNSVS+wSgxlCvE=;
	b=xiwXAmRrKGpDxJFgxvgxqK3qugJ1Fb0b5dRfcKFJ40wRJk3A4My+H+TtFBjbTAxiUTTy
	 iWmlVNYwVLmNeoXvxPhF8Qb/kPF3pS70jB0/d6f58IXLE3tD+fwpWWthUqglexfyckojp
	 66jknyRicgwpAUpDOPUXHvgjKgw9I+WECzZa/7eWX/9wgQFaqFvSY1F5iVs4FmxeH6WRM
	 5sD4+K1VXSVQMKBr/w1XDSGtViCCc34CBFo8yejC653OucmyE6QgQCuO+1m6bMo/g5uW+
	 8JtHy9o/FgbaoqQTmObm8zZbPI269wDRYAETqoZ89ditPoroYJZBKMti4P5PEg9giKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj1mBH3G;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BC6606A68F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 07:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BC6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj1mBH3G
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc28257948so3823575e9.3
        for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 23:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797318091; x=1797922891; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BkIsFx6PsDO4JakvwmLfzlkFZNVsXNSVS+wSgxlCvE=;
        b=Wj1mBH3Gy2Muftd0fBQ+7MSb84a/3rZzBuVEfbxDgRkp4WLWVprlJPObwMfhbLmoFU
         GLIubKaeZdrRXKmRHQofQn9eah4UQFbWJFAOR+dFdhxvkem/28+52KR6dmS7OQF6lFQw
         60pMUdE/Kg4k1UO94zB8c7R/OeseAr3sJQds1Dw21ueImMwmRM+USRicmPZa2sqWaCQd
         bldDUgh8H03y9rRixOBqRIy6IL+X8ErRYpi2vW9m71F301g8ASe6XJQ4XXOUStltkxYQ
         TnZ7gFfGRDBh12Z4nSa8rLiPoon6favLwhywzNNja/W5sORdL9OLufmEKvhgzdrQtQ7x
         Llog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318091; x=1797922891;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BkIsFx6PsDO4JakvwmLfzlkFZNVsXNSVS+wSgxlCvE=;
        b=ByH5r3rXY9ow2n7Y97qtEznopzqDiMsiK78OdSEhCD7nOEAou+RkPH2cbbSY3CMIOO
         TcUpIfqB/vfeTgae6fOr6v8aV2L1LiXVjo76ypA3Xi2hbr81Nzn/wq5/C0+F/d+D4bNM
         RQtDsdbO0w+PM0BXsqHOMmkJaoU3jJNFk5/Ku/Kaufe0x6QRp4pM1mrl/4Dw+TfaeFV4
         ag73vQAwqimYtBuIoWIxAGZWuinxQDNdOPbvC3VwRz5eUzjp8MVooDCZQ3K5xpr2e9w2
         c7B+U5nvpmeav4sYqf9v6SWu5cMFRzpYXB7WpHZyzI4tME9mgINu/60K5/P4Ru4Ccm9P
         gqhg==
X-Forwarded-Encrypted: i=1; AL+hErGO7E/cry4DxHaBWb2E49Awu3Vk903IrX5Vd/0LBFkODsog+QhFq2KBYBp9E0WbQv3PY2u1pkQlVo9qSAMq@lists.linux.dev
X-Gm-Message-State: APuU4Z98zN8XjHDY73dTGC+Pzdxu1okccXz/sHQiRUFWmAfuTvYSl3J+
	+mrt/vXtAuN5AIyesOdPTw2yExOVSyxVOmHU10CF7JvatFYr4U79Ixel
X-Gm-Gg: AZFdTZej3HAcFtNvDwY/0mVagpQJA/beX1fh9JMPh+vSeABEFjLvlzfP7VvpVNon0Ir
	e+S8Ae0CXvu9mJhbWlwGiTime+6Ga9QAi19+CRTjJ9QsYQuRCgOX7UWHah2iuyoUcYQbxGb2Gy+
	WStzXDNlLCNX4mk3nIhYeu+3eJZgDsyhEf7vV3WaxfzmB8CIrSB8hrDPq3W1n1ZlepSJKft4ejr
	BWdBLi7pEVagFaZitHA6AUjf8sN1mZNQyRjF8l0X2Ejq7f7ylaKthKXghIKonlCNJqru4BA3sRZ
	aOLBsMeicJOdmlS+3tWrHsHEElEotHqMGId/kIsINY4hTyccOtOG8h881KaAADhhvhz18o7kvcu
	XElkqXJ6sJfxkU+WjPEAICkahE3iBSYBnzyCbd7e8fxqaX/UJr9BgG+Z6zN1Ek7M8IuaTTZsicT
	Vaoaof8/4vRsECTy3JCUaHeSWqTd+Q+S6XgouXbWjsrc55g8bX4K8kJRmhwUVT9qiw/2AJKj4ZR
	gYF1vNUSNvDsglIKoHWK1UiPj+nPPoA9Je8xVX0F6gYAp3CmVAi2LBiWqmT6V+Sws3YHW6s2IIV
	qZ5OEJsXmklVDXd+2fPLjCJolKaTjxitLlTFksNWWd2Hv4+kfJlubT1f0n1xbyKZYEFhZjpz55B
	+TmmJMqlaYjExPrE75u28+1ypxSQyE56jDEnz4WKLvpWuL3GS3OP5liggDORjtFeFHQqJC9JWdh
	e3cFkT9LwWVAxibw==
X-Received: by 2002:a05:600c:64c8:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bd8c5072f8mr14711515e9.32.1797318091100;
        Mon, 14 Dec 2026 23:01:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm1535588f8f.13.2026.12.14.23.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:01:30 -0800 (PST)
Date: Tue, 15 Dec 2026 10:01:26 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, PJ Waskiewicz <ppwaskie@kernel.org>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: [ppwaskie-cxl:cxl-type2-hotplug 7/9] drivers/cxl/core/region.c:4594
 cxl_provider_detach_region() error: 'host' dereferencing possible ERR_PTR()
Message-ID: <20261215072853.MiOIOlL9-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ppwaskie/cxl.git cxl-type2-hotplug
head:   312757190ed3aaa3e75537311e06113da9deaa26
commit: ef5bb6f762bac8be183d8cc65e1f469d04db1da3 [7/9] cxl/region: Release provider mappings after decommit
config: arm64-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215072853.MiOIOlL9-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215072853.MiOIOlL9-lkp@intel.com/

New smatch warnings:
drivers/cxl/core/region.c:4594 cxl_provider_detach_region() error: 'host' dereferencing possible ERR_PTR()

vim +/host +4594 drivers/cxl/core/region.c

ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4577  static int cxl_provider_detach_region(struct cxl_region *cxlr,
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4578  				      struct cxl_endpoint_decoder *cxled)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4579  {
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4580  	struct cxl_decoder *host;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4581  	struct cxl_region *detach;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4582  	int rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4583  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4584  	lockdep_assert_held_write(&cxl_rwsem.region);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4585  	lockdep_assert_held_write(&cxl_rwsem.dpa);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4586  	rc = cxl_provider_validate_path(cxlr, cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4587  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4588  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4589  	set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4590  	rc = cxl_region_invalidate_memregion(cxlr);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4591  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4592  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4593  	host = cxl_provider_host_decoder(cxlr, cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07 @4594  	rc = host->reset_prepare(host);
                                                     ^^^^^^^^^^^^^^^^^^^
Apparently cxl_provider_host_decoder() can return error pointers?

ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4595  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4596  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4597  	rc = cxled->cxld.reset_prepare(&cxled->cxld);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4598  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4599  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4600  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4601  	clear_bit(CXL_REGION_F_AUTO, &cxlr->flags);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


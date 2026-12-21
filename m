Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865341;
	b=tKHOuKPrpbu/YU4TtUhHn+n+cwN2QVKsBwGrX4GAWei9MDgcyy/fkaijDztsD1gQrN+u
	 Npancku97Q4WdbfuoU5Rdhe8sLMpQsO5CI7TzJJAwhK1Hi3Yt/M6NoHKo3BOfK87BowDx
	 TbUiOImKbjEoqcJdteSkP9axQ1sCx1Ibzecj5TTIOXOIuj/8WNdozfQcNLKdnfV+wZelm
	 yV32R2JGsoxonC80Tqv+FkzpBw7GSqQwbCiP/GTU7nSYhwd0/4qbQ9bqQwsRm5dMfNNuk
	 Eadh2FK9sJjhN0IXEyZNBePDwInFFLUcAkQ0kDSaCxpB0+cPCvRqfWs+G12rX+up8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
	b=Y7DH/r4wRNa0n+bX2R8t9LKyUQBlRf/FoGOUV42GtBEwju6no/j6LemwtqJzvdDlUFaq
	 Vd6/QBeDMoaS5mRtTZK8Z+qMJb67Gws8X7JVqzHh2hu4LZlMZuyGCBi4o4mlzcnmn1/8b
	 PRECW9/iD2lEKlpgV3iHdcDhr0dweeTiANTszCiZxQ+jXUXcgdjFwoi4cvysX//kI+siM
	 yzaVclpplqL1kxJRvrl6RThhBvhPLZnmcROaa+VhNF3G0brMYBWBW3sGMW+LTfpjasnsJ
	 xXaVsSUcYtLU0GC2NJAmbCvstOxs46CrIE7nehjF/SJItJ1Ho7VZz8nK46VyWzp9YwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fwlfq3w1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82144606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82144606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fwlfq3w1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1193931f8f.0
        for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865340; x=1798470140; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=fwlfq3w1yDCVsJdZgmaQivzJgSykwhN0YBKUwpbd6n1Fc0Dm81czxy0XQU8emdIYm2
         zlRbt6fD06qtBKb2fl7DyPR5dC1Q3xNE+bFMwP4nokq4kGiTnu4yFXljPxXKwSqhzUAm
         eLWNxNmk2jKxZ2x/6ZU2crKMGFykTmyuOvVOc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865340; x=1798470140;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=zGfmp3wxlNEGzHFzw5Bm7/NM3oET3XWBgr3lQrDY942eDwbhBVSOwiZrQ6P/k+qEsQ
         jm7LsR/1lPwQx/7sa72AWInGBtHpHDMhAXT/Wxjf0iO3RIuhpIXmah1DG8DbRSAV4LjG
         KlpdfyYwlqr14mU1IPakai0zkV4r7e922BOdtsOsdB19vGgzt/z3klcw/V8A7UjPyfkd
         rTTniKgDKHNfO2+6/eqMn8tttrw0RlDwsRkDs/5LZyMmyFQMALnLIqEG8RstQeD+Ybho
         EiGdl+Hco+OF+tj6m/qk47hZr9jSKAbK3ZbmrKC9YJDakgAG134HkEL+indc3foAIyLx
         oeiw==
X-Forwarded-Encrypted: i=1; AL+hErG11ytVXBN/2F+1mzs2P+vIVXQ4suk0SfPxVbNJgxj6ECiF1nr1hhPFgQjPR3bJvtreM/kxn+FGsxNdtXYg@lists.linux.dev
X-Gm-Message-State: AB4q+uH+MOsfKM3onSGe39s+vFRqpKfCaDU2hgszoHR/edeiqLGgw7oc
	CGPQuvHB6iSF2nlNAsoGTnSzMhnTPxaUbHhWVXAOk7Iv1Gpr/cOtE2mdWlwCcwYze18=
X-Gm-Gg: AZFdTZcOMMFlWXBDLAkTao4CefbSI9oQI2D7NCEjRbI6QiS0lPgzaPyQl0DKNIJ0TZD
	HfZd1uQmRXugV03OaUCFkU0UD1S4qzdxak9C7Tr05dtsvHx47+Pso2b+eiwrDVUy6XcdMTqI78r
	tKH7bnXz42gbp2lFCZBrbdKSegcuXY1Mw1jvWnRj/C9/B5zQejAoCS6BTN146jYTkmBF6tx+IAA
	it1bbPd/ERZGnPVIViPMMeBN4rZFgRnocAIcc635067leQKpUTTuxhig538b6L2zO7PQbqlSFpS
	QX6Arp4wbLL3h3WPUmtkZpWgVYTOHo650+mkPkkXPxD+GmJ/zFiFQyE7JAiOAQEs6NAamN+2cZT
	sFY/HsxTDgH4s4BmmHnSQqL9Pfy6l+6IR6Lbj2BflQwzmTw4pzh+/QMFyxWqH3QpZKscClKGVfE
	bnEEhbax1gYTsKXAjGulSlDCka+CM2EXLbUOVEf4H+NGhgw8m535Xf8Fnlf+8GfwtzY9VzrC7vN
	VgqFbvjuAO60V72dbN/apqZKW4WArmskejZiYWWKwsSkPhkhIPL8s95rhIe1cQCoI1Cu3t9gpk1
	FfB+kqQqn84XV6C4Khlew/pTg/muIwA2yOatX7sgn05WR9lfFL6BFRFo26hk6ld/+fa0CcJsMoM
	t4dLIWAOp/qY8L3avE5amTHenxWdM/gYiVm9HoF4Tm0EeCLPrikPgQMg5JfaKytmNRef3KeHJEP
	VU356yVyIv+udZvE66EBJcRic2M8E3cF95JSdguig1RvTbvtVztA8m/LpwAdwEacc/DapgU/A5f
	Y5F3yRKVQ==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr5609080f8f.11.1797865339869;
        Mon, 21 Dec 2026 07:02:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm17848209f8f.11.2026.12.21.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:18 -0800 (PST)
Date: Mon, 21 Dec 2026 15:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, oe-kbuild-all@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayk_dwokAfDX6Mvf@chrisdown.name>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <20261221121842.6RpCe6Ib-lkp@intel.com>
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
In-Reply-To: <20261221121842.6RpCe6Ib-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

kernel test robot writes:
>   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]

Whoops, the list in sysfs-kernel-kho from patch 5 also has the same
problem, so I'll fix both in v4.

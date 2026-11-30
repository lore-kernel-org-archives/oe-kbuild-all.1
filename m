Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015840;
	b=kUstR4mDZLHFWkxnshN21vRZVumfhoiaU6xKQqr/Hbfl+VxE+1YO1sZBvhNtnbWZ+Utr
	 3cPZnhtWqVqm4ppbvove5jlehm5HcQI1aI73TRNEdbn2v7mgl4qLrRoF7pvuYFVD8htOA
	 VfTEb/n5Qp4O5/pzgw4+AkSQJJ/ji+ii56wezn0U4auq+TUWccI2rh75813X7XXsIqx7V
	 nY1YU25hi31upuASTO2O9o+oEMGDXoiCIZyepFhyKT/o1rV0n5FP2+LKr/ZdWJwu3ydDq
	 kWQk8r5KuVBQVFPKO/3je5Ia8+CWJ6DKdxhBYTUhDJYuvkEHVkEyZ3dFxCHfC0HOcuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015840;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3s1T71y8Uqog0PxZ5w7bysdxKNBRgdzF9rU2MipwicA=;
	b=on4CSomJNe2a/AfwPAp5O3GZUdufgwsAsUUVR5YODO3+j+OovjUyUV0z3yt0Mve9MM3R
	 rZho5dlOxivCk+gqhHhma+0D+UCicGOAbeZ/b1TTHvk0dQQTdNmgqpyyrSB5mMGYzecO/
	 7WdqNob+OrV+QTb4KPadVutsaBAI8+eP66CyRaswjE7i+uCtuHk67lQ/Ks4cutjEpmPS+
	 V7s7q3YCTdoD89HEo7AQHU0TdwdfgboL4VWTO4hdQcCPWp7rmhE9WCc/EX5Zo9nZIKbq9
	 qeYBYUUv6IfSb359bbzMS9VhAPmXPbt+uTclI4HoBsSKUhZbd9/TB2lI8j+tfPBjI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=kyC5RKmQ;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C51606A336
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C51606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=kyC5RKmQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=3s1T71y8Uqog0PxZ5w7bysdxKNBRgdzF9rU2MipwicA=; 
	b=kyC5RKmQwVjW7YlbX2hRGG3pEiHC4OdC7qzEaT5SWVGOxnBQgM0zjGMsMfdWZxgrr39QlBB3po/
	20lou2ia8C3c9hMC0mTlkRwqz1tq27K2bKhy0zUWYbFNP3Wd/BK4kCkWu/lsItxV+v7M/lWeEdHKC
	CoK+zDlQuvvPdH/m1wwPg6AyPfqhqNqCCpaIMbNLcEJEf58dkRlyVmkdXMiYZr0pojsnhXoS1r18N
	cwrcSRW4+9073S7VY+AeJy5V+N+SrOfvhENBdT5WMi4ZPi1AB2IdFubrvHZKoaIxkbVCUwzGOddC8
	IEjMOTNQ+6lwQhBGwSx7Y9aU3HKGZG8YOLeQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xXtlJ-00000003O7Z-0DlU;
	Mon, 30 Nov 2026 13:17:14 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 30 Nov 2026 13:17:13 +0800
Date: Mon, 30 Nov 2026 13:17:13 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [linux-next:master 12487/13037]
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000
 (qcom,shikra-qce): 'clocks' is a required property
Message-ID: <aw0G2WD8wfl2zbI-@gondor.apana.org.au>
References: <20261128123056.jdS3jO2X-lkp@intel.com>
 <bece1b5b-537b-4213-bb16-3b6ffb39a2fa@oss.qualcomm.com>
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
In-Reply-To: <bece1b5b-537b-4213-bb16-3b6ffb39a2fa@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 10:33:38AM +0530, Kuldeep Singh wrote:
>
> The issue fix[1] i.e dts change was already sent alongwith dt-binding
> change should be enough to fix dtbs checker.
> 
> [1]
> https://lore.kernel.org/all/20261120-shikra_qce_fix-v4-2-5249e31394ce@oss.qualcomm.com/

I've backed this patch out for now.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

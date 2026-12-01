Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099508;
	b=QzQ3k6Vfn0IdzNMsDBtCeWr2Py7Jlnakuv8zAY/fhO/8/39LVaSHJM2z2vqiSPWp08Hx
	 t8+rxc6lDf3fTJTO334qo85G5ECVptBAe82kzW3RFcT1YSrdQl2P/x49zrDwpRTNCzHSE
	 56oXGm5pZofJGgRJen5w74YbzpRUCHQPgLbPfQqiT+HIL+TBPPd4Ib/TxhIMKTPIRVnkt
	 YJkduVXw0p9m7roMc0geH7MjwaHrXb7AMR7VjCZD3tgD3jO7Z2B6LO2q4ajeNMrjEnUvH
	 iW5XE3rC/Jn3d/q76vjFFBdLw5Kh7wkbb4j+yA5VDbs1M3errN/ducWOfsL12LaP1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099508;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gS1iQr4DnaOxVTzVhg64nORb4TpHCxJJpme/32ibX8I=;
	b=JLH0Wszul7QOOTM00TRZ0WxqoIvwBn+W5oZDSEiKzTAESwvFPO7Yaa65kJ3UmIWWZX4y
	 SsbUlCIwN5Rmk+PESuzSgiYSVK4VjAR6n1bWqnxr/T/5A2IWJ1fFxTRDun7lEpIDsdv6R
	 vPvH/krrP2nUPqpjlHj7aKWDCV8KHuyhRLFAoGjQ3fO5MXpY2pY8varzocFNQZ6auv+lm
	 LDgrRXd4/iETewTX5AIT6i1GLwSVSKcvqaA/A6mO6TWSVo7DSuLZ1U7J+qMC/90L38ooR
	 Fka3iDPoR9owUJi5oQYWdcAf5/4PEfoahcDRk8/6MncVZO8tH5h0++Nl9gbGCbc7cIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=FUpLA0dX;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC89B606A320
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 04:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC89B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=FUpLA0dX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=gS1iQr4DnaOxVTzVhg64nORb4TpHCxJJpme/32ibX8I=; 
	b=FUpLA0dXvXUOIGjyCRQVnyL+KQaPcKHYOUTdWEq3FZtnEMh0QmgDVqEM72c/rXbPtq5UcbfVApX
	C9cmfsQncvXfCDKKGptVoeUQORLcca5fnGcU5P9//fFDDJdWRFjrPMdjJ1bD/AmyUzSFQJtplom/b
	ZM68WnK8a/ay6ioFHcY8WG8mZ4etqT+WkOLFB+QcyhC/19csxNjiZg+///9IJ4iMVfwW0wqgnzk0I
	D91OpqU+//RvmY1byzvcX+yGKYNSbt8/ZAWruI7hiEK686LjTYpJvQbwWZi9jJ+fu0PMqyOFi0PtL
	F8uh/jXMDzKA+CgaLP3sDpqCEzfMYgAUsx0w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYFWh-00000003oOu-2t12;
	Tue, 01 Dec 2026 12:31:36 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 01 Dec 2026 12:31:35 +0800
Date: Tue, 1 Dec 2026 12:31:35 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [linux-next:master 12487/13037]
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000
 (qcom,shikra-qce): 'clocks' is a required property
Message-ID: <aw5Np_E24z1D0Wmr@gondor.apana.org.au>
References: <20261128123056.jdS3jO2X-lkp@intel.com>
 <bece1b5b-537b-4213-bb16-3b6ffb39a2fa@oss.qualcomm.com>
 <aw0G2WD8wfl2zbI-@gondor.apana.org.au>
 <9e0e80ae-8f4b-454e-8c78-513dc66e5297@oss.qualcomm.com>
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
In-Reply-To: <9e0e80ae-8f4b-454e-8c78-513dc66e5297@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 10:57:53AM +0530, Kuldeep Singh wrote:
>
> Actually both dt-binding and dts change should go from same tree[1] to
> avoid dtbs failures. Kindly check the cover letter also once.
> 
> Patch 2/2 of the series is also reviewed, so will you pick both?
> or should be picked by bjorn only from soc tree?

I think it should go in via the soc tree if there are dependencies.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

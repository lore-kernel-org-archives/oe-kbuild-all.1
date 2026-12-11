Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988957;
	b=CCR14n2wiuYObYnWzjjrBqTKeiIJX8kNXvpz5nVh2LSvVGMO6tLwkLoQa4c1cNf7JNS3
	 YMgtse4nyQJperGAfr2rGSTD1VbyW35XLa2s0mL4w9dNSRAlV8s5IiE91aIFLoveftvau
	 jOyVtZYH2NujzRQSBqubJxDRqUJRv9byeTeL85xbQeaL+5W/NzekAu0hU70cQVws3llec
	 gzCmp/QhtdzrY55jDZog5at+Wj6v4vPIrGZJs4d2JhisQkaqItI0bQD3gu6xM14luvbw2
	 gk5PjIq8US/rDFC7x+SwkJoiBG4WwsnH6RUL7PEq2Tk2njJ3kZ4QAW8S/Ng8MAClf/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
	b=E9ziVneGVtlunp+6uR7foWTKQDECUb9H+CoiwLYsmSvJcOB8eNibt6I5b3mZ5JhLH9qc
	 u9Vx6q0JFxy1mHrgU25U8rbbYJBE0zw+GViqe0VRpauhaxbaD/XfOkj7se/pwN1nYIdhV
	 k+3RxyC1UCQIUDBjX2yZEbkpUl7XjXh8pu96KQ79HWQLeqlO3zwTcJY0N8DeS86HfDEtg
	 Lr3VS8EOfc4CewbJXazbnW3flGXIkhtsY++rpeEPXBcAWltMdt4NIcC7hDQaqgzDJdq6v
	 UxRGgEKS+N9DhLpNnIxAxPr8NfMmKsvXpsCRsef/pM4dyAoyTaiHFZ0SqaM6gg/oiLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Syr8/NO3";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8020D606A325
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 11:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8020D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syr8/NO3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so392827f8f.1
        for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 03:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988956; x=1797593756; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
        b=Syr8/NO3943j0u2r0slkOgUQKyDYSZC+vtlR8ttWR2UuU/W+Ap4ammAajRw5Mg8CEv
         vnSwvEp1GawqfIvj0vMp/YvRtebD8PRse5plfe+YZJCEowK128VRInLPeAn8Fc+ZniMc
         P875yk5C2ID7T4KKsHH+3X0h4+wnPIRNT9emvjrvHsUJczFvvKS8H/Wp5A7d+eLOhNyV
         48YH+gHRGxbNI2QcX12T2PYjLVLhTXIrRtLgkXQHQ2HKqnPnyu2dE9ZrNrDz73Mkt9pm
         6EXtB2T8K3y1K5pBv8ae0CHVc2wProuYcTqu3//4oXAYBATzk1xh0ugeY0r194aDSN8d
         4Pxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988956; x=1797593756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
        b=F1Ysb9j6EqVca2hj0DcbgdqA2i+Hqtis3Rw8MDvjpOwhTwr6Ebk9fU8LaqjxWls7lI
         gwzUjurtFulQBTSxGg8tDGps6yFfvUk+Qt+1ftSFO3bNNYWT4FErRBBuIzv94JcoW6Wg
         e9aGfFkfpRC+f5wH/j5FHmzt8OOAINqJDHg0XWSHZpa2NYpn9w94zQ5q/wDnjrE1Hluo
         6aF8PFWbSiYA1oUcMfy6un+TsMVRw9XAl8CVen/LmTaDb/DUkTPF97ZKpG7yISk/J/8n
         pKkLgoFPZLzdFwT4ostd90gngPKOQT8dPUFHQtixIae/OE88bB3AZYIyj1EmMsaljve8
         B5wg==
X-Forwarded-Encrypted: i=1; AL+hErHqBkHM1sAPHqsAIgwwA2MP9RM2HkVy3Y1UeOSTO46rhVR6YpNmwtTY5sZqfTOk5yPosgchmsEiDhQV6aHe@lists.linux.dev
X-Gm-Message-State: AB4q+uFMujIHC45bKLI9+Sn1g3eWghghOWrnwl0OBeOnbgTfpIhySdFw
	b7bckkIEn8Xq4iPthy6tXGNBLsosyeSg9o9bGGLwZuTr5LtTEK6I/ywW
X-Gm-Gg: AZFdTZcMqjeyyiD/Ao2vMq1Bc3b7UThztwt8qwf0lAnjrhpFqHpT+BFat0uaZXSM23H
	t03k0NQywm+wpGHv+kmsNJqEQARVK3px3vP8BMj6/PaoUUVchfWpJV/ppMPDkgXLP89p73ymW8A
	2BWg+soJZQAvqqK7va7xsLYq3LWAZLg9B4C5skcCnOujj3G6ccSDK7YPqFd5AxDNjjNAwsorWQm
	ysW7xnFz6oXCINi/3q/uxnGBfRGDt4qUL/4FTOjM9UJqIQiXXgQHOkBhX0NsliXgDlAq78bZF+I
	h7lbZqxlyXyfx3X2kB7QG516wQ9ED6VXHD/WIbWLE9/RdfV2SaRo85z70JrEgIKBNqqHIAsPU/z
	2gM91g6+QvptV1ZGK7OgP5Hol+/3MOkdrxX1n1k4tSM/5sjTk74BGSEAH6uyG+eJsU0gIFIX9uI
	QCFV4fcKnnwkdk7oNZ7cgtObu9++fIfyHBP/4ZO5H3iMaxK9H7Nk6issPYsgUg96D00gNhP3py4
	z0t0crqHnLFoUAf0KEMAhX8S/iblpAAatJ4b6V4FOjhDOyrMlbd8YbJ/Fd3kyGPOxuG+mUu7Ghg
	io9pI6uJ4OlyfL3VdaHLyu3uFvwNCny/eRXfRncZdujv4gq94YYBoRCiswcqT0SeF7PxIUEqjG4
	E
X-Received: by 2002:a5d:5f50:0:b0:4e4:3cc1:d565 with SMTP id ffacd0b85a97d-4e43cc1d5f9mr242675f8f.15.1796988955761;
        Fri, 11 Dec 2026 03:35:55 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm5339930f8f.51.2026.12.11.03.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:35:53 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
Date: Fri, 11 Dec 2026 11:35:51 +0000
Message-ID: <20261211113551.3798996-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
References: <20261207081122.1626801-1-orgads@gmail.com> <20261207192032.1839464-1-orgads@gmail.com> <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Miquel,

Thanks! mtd/next was rebased after you applied this, so the commit it
fixes is now 3f633d7f4f88 and the tag in 630e1e5cf3ba points at the old
hash. It should read:

Fixes: 3f633d7f4f88 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")

Orgad

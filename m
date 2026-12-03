Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270853;
	b=wA3a0ifDOky9IMbYAeZKHNJ24/ffwaqMqW41+qUh9ACGiGDGUmrxms8RlseEWvqaRBMe
	 PaFfdAZ7oye0RvRM8iqQX9RXlToKVKoDyJpXdhizWmUwg26HqIUhIIsEXctch8BSjbW0o
	 4JHhN6qGJSqVTDNDCPkvaoDXzishZYcaFUH7vHcQ+jLQ4cLvSSujQBDsTsW239lhw/5Xk
	 s6UPNOTDi20pNcmecYAEoC3YMLJv1hxq56J738fYX32KTCAbxe7FIBaiXSwKFsVaYQWG+
	 /LM0f7aZcrh11/WUkS2RWuasZ6Jyn5tXFH//i7W+RluucMrXk3jK0BxUxccLwVoUTow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270853;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=e9TbCUDHWPO4qjnsRrOn9oaPtQvRbrAe8J2fVFS2q70=;
	b=A7nbxTqHbs4XOghJRpaokm3fa4lZ54exCxyRFMA2VgRymc6KCUwux2gkwi+b/x+urLyj
	 SXQ4t0MceEub9Etr/+zneqJJxDg8hp2Me3EfWk1Q13YMTutQTF2PSBVOKQU8f1FtL8bQm
	 Qiuq92BXfuRxzWmHhD83UmoZdj1NfJ5ljgQE21/N2+RBIICQAvduE3J6HtgGSfBY5qisH
	 V3skV181B+Ef+X5rxERnYpXM0e7hH/JvOeDofTTWXGea4k8KDhEzcoWaC3jeT7izg6u7I
	 o03a/qkqBW5OKg7FzSCMFPDb7aNDuiNoMKr7r74GL8+prFrCnN0mcNJg+YucVsWXe9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=J7ZOLcWH;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4042606A337
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 04:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4042606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=J7ZOLcWH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=e9
	TbCUDHWPO4qjnsRrOn9oaPtQvRbrAe8J2fVFS2q70=; b=J7ZOLcWHxG1a8mpisy
	f0p049yR79EEZ64uk6+VhsC+YzxOmjsEOc/+v2Ugep2XDkO/v8NApHRexA8bRd/4
	UU6+mRlm6tZiD19WcQv1l36IriLjcCVGqGEQ9L3GrRj0J2IBfiFZz3kee/VNx2i9
	rNVkAZFy80y4oAyWkJgilAMbc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnB5346hBrTg+BJg--.43149S2;
	Thu, 03 Dec 2026 12:07:21 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: linusw@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	oe-kbuild-all@lists.linux.dev,
	andrea.porta@suse.com,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Date: Thu,  3 Dec 2026 12:07:18 +0800
Message-ID: <20261203040718.74320-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201052231.klYZZ3QS-lkp@intel.com>
References: <20261130125741.77341-1-hppiscas@163.com> <20261201052231.klYZZ3QS-lkp@intel.com>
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
X-CM-TRANSID:PygvCgDnB5346hBrTg+BJg--.43149S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU5UDJUUUUU
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RnXoGsQ6vmDYQAA3J

Hi Linus, Andrea,

Please don't apply v1. Selecting GPIOLIB from PINCTRL_RP1 closes a
dependency loop through MISC_RP1, OF_IRQ, IRQ_DOMAIN and GPIO_MVEBU;
0-day reported it at configuration time, before the driver is built.

The MMIO regmap requirement doesn't by itself justify selecting the
GPIO subsystem. I'll keep the two requirements separate and won't
send a replacement until the GPIO dependency works with the reported
configuration.

Thanks,
Pengpeng


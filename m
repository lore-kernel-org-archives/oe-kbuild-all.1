Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584387;
	b=G4vEqzZuVUBSdyuNE5+p240NNYRhAuRkmP3AcnBXnvXa7z+Ed3mmfN8rMI44kL7BRMyK
	 GaLLiTsRQCy1Awsxii9lXE24qR+Huy8YdWRAfDy+rtGAQAmiyqPq2IoOgvYqziLbeNRMX
	 wfSzkXn54TCsmpReq5atYbPAI86vAkazWxoHZNKiJbSBPd89bQo+Vtbq+OUQGSj0VgRaF
	 txCEsSbPMk7M2X4VYx4BM3bKn5w+jQip4T3qhdinX8drOsE0/h9BQUNwCiqbEkwbzEIvX
	 ORwXOiGWszyha5PW3HOQDQLTgoiSOmbzAtkYhFKg9dm9V9pa8L+wnzMzYzWETr7w2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584387;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=+m0f+FRG0QH/5ocutzE6yTzuGLFsWDT99q5G6U925Qg=;
	b=BTd8d494bzcIBgDK1RslVoyHr6VYxlbLygcFJKss6uhXu8Hz5HKOtfVR9eV9tHfthZZT
	 Lq9zFgJsS6PjXUrushg7AaQq8FK7+P1+lAOLi5LeiS5SIzeHkr9xjjbHvNlUWyHad2Ta6
	 ofXSitlV5bZjbuljVbM5lIekAXMIL/6OlyWFz/QwidiDDlsY3JCtpEaB6KH7EF5lIFjrz
	 ksz/IDQ9wjdzuY2xdkpqXqk8qgGf7Gq7Ryj4wQarTjvyOq39vVfxQwrKulnc76xpme8gx
	 ustIALYl1Nv0QQ9NfFwJ6wYzfzMPOd+q8BTVJEE5AM3vbYSWUksEGJnpkw+gsmEZ8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="SzO7e5m/";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E3A606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 22:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=SzO7e5m/
Received: from [192.168.0.21] (ip-095-090-245-120.vkd79.pools.vodafone-ip.de [95.90.245.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 12D1E4C442F7FE;
	Tue, 29 Dec 2026 23:46:00 +0100 (CET)
Message-ID: <e9e25a99-af60-479c-9ef9-f16933bc3c82@molgen.mpg.de>
Date: Tue, 29 Dec 2026 23:45:59 +0100
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Could the i386-tinyconfig kernel size reports be re-enabled?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798584360; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=+m0f+FRG0QH/5ocutzE6yTzuGLFsWDT99q5G6U925Qg=; 
	b=SzO7e5m/LoTRLhQA8Z7dpnlkVcsIEyNEx+yApKxmRoN3ZJLrCcSWiOEwg4Td1IYPgGnfhr95cu2U
	or8oojVB+XHGh9MS/aiw/lENpT4fcWTJyRSuIVDJLjd3dTQLt8WN9DK1WrxVomk5jI/bxpa8K2EySt
	SlNdJPeAshWjMDQOKOtFrhgN1bazVWejcI72IgDD71nIH0USOlM4R5t1MOG/sSQ0vySQkqtpGQ2+4Q
	NSeaTS50vPyEj6mVotSxfKdap0WCaZBMpyZ4o3quo8UYlXGOgAIuoaLAMRnukK4GwcFPH+oiKHhswW
	yIUdPXoJ/Pf0IknnW6P+AddUatv/he7A==

Dear LKP team,


Thank you for running the kernel test robot.

It used to report size regressions of i386-tinyconfig to patch authors. 
The last such report I found is from October 2023 [1]:

     [lkp] [+72 bytes kernel size regression] [i386-tinyconfig]

Were these reports turned off on purpose? If not, could they be 
re-enabled, at least for linux-next and above some threshold?

I recently tried to fit Linux next to coreboot into a 512 KiB flash 
chip, and measured how tinyconfig has grown (i386, CONFIG_MGEODE_LX=y, 
CONFIG_KERNEL_XZ=y, always GCC 12.5.0, sizes in bytes):

     Release        bzImage   vmlinux (raw binary, xz)
     v4.4           368,176   336,952
     v4.19          409,872   377,032
     v5.10          447,920   417,864
     v6.1           497,872   466,556
     v6.12          549,376   512,184
     v7.3           623,104   586,168
     next-20261229  639,488   605,624

So the compressed kernel has grown by 80 % since v4.4, and by 18 % since 
v6.12. I am not aware of any other service telling authors about this, 
and your reports named the commit and the symbols, which made them easy 
to act on.

One suggestion: The bzImage size is often padded, so the text and data 
sizes of vmlinux, or its compressed size, show small changes better.

I am happy to provide the configurations and scripts, or to test something.


Kind regards,

Paul


[1]: 
https://lore.kernel.org/oe-kbuild-all/20231013164606.JRNMH%25lkp@intel.com/

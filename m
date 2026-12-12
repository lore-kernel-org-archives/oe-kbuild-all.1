Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084154;
	b=jPXOgIoktcc+Zs1g7QGxD+AQYhww9lLu4WDfnteArOmxf9ZStgdMa9f+4Wo3qFG0OYWn
	 2Kv1T8T9qKb4JylpYU+dzfYLCVLcNdYLrcTB6xDIp069tzSqGdeTbDzQQD4ziJdv5nf+H
	 O1wpogiRIKOqWpnTmB/cXSGYsvCdzPhECFzPeMZSdDAKyElzdyxLCzYSyBjp9C9JNWvNU
	 j1yhFV3UpCNt49dC7ERm7ISK2Is+nZJOVR1/TsFCdQ4sBvCj7AICGyK4Tk4ACyCbWoNp4
	 yWZ8w6H0tMoRT8pPGwOHn6t3aPrSAQLlK85DpEpZs7ldTg+ZYog5HepXJ3hVoNN8k2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H2D9L+AyzNTQB7VvaNtEzbeRSv8fpN2Pe9/d6Z1JyeU=;
	b=Eby+RTO1lF2o06PRagUb8qytaCN8wqElLaTMSbXrtqT2G53MCEf3tDRDM0bouN2hFkjF
	 b3YAjSBLpypobt+ok323dvb/UNrKbmkny6SJNcBfo5+iaDsBVXYetBgSAG8kMQl4EFxBc
	 VlNxKzVRaY3wPnntH0oIZxHIFWxnTvBKnZChirZPHsU2PDSDsgOEeJ+OD5bhXtoqAt7t1
	 JtPLaEaUOKOpYC94n720m3fKi0DfDqi6/HKGpH8DESGEkVgykCzicBwh07vn3O5nk5+IJ
	 YLMxKYe/2/ENXGS1/PDlps1kIa1zgOcVdWypkckSCN1zGm8jvQw/Tv1z03jGm4N8e1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mLbyviOU;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FD9606A325
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 14:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FD9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mLbyviOU
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-55650fe1f0dso1017466b6e.2
        for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 06:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797084152; x=1797688952; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2D9L+AyzNTQB7VvaNtEzbeRSv8fpN2Pe9/d6Z1JyeU=;
        b=mLbyviOUFhUuRrDeIs5m3RyIlsxawCl6cHUxZt2ACklHQKNbFUAY7qoDpXp/ditsNq
         1DnvzjyFNjBfLB2Bqpmig1M6xSDJCCYFXgu9s0/QlfcgaVa7m2NDvUykvDNHNFVIsjUg
         rLq2UcDYggSsQUIyJMruBuEVWNxu1eQfIij340/r4fuxMc8mgFr2v0b4iVkTBHcrCghN
         BRJEQFSrw8ErH0o41Th7eFxnLo6AgbluEt4phlCrK/S9GrxikFmrxCgmjevxuh1f1BXH
         JnmDADaVRRXVUeA8BUnWviMOGw6P+QbuqhdWcM+4o4cBCvOSBL/+65+l22V1GBsz9N/V
         lfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084152; x=1797688952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2D9L+AyzNTQB7VvaNtEzbeRSv8fpN2Pe9/d6Z1JyeU=;
        b=Jvq0IJx7JM5btGIsPmhLMwfvcbbZWU4OrxEwv/pJsmsDTXX4VaySg8RkIBm0MTfvs9
         aFt4Lq+F5z+/MRPfnt89Oxan3xrJ97BmoG90DZf7epqGr5dAZLt/eS+Y+uYEp0r97Uy9
         TPLnQupCHdz1m9BXLcMJ70siWKiN5XwR1t4boH2ovvZk6hYg2V3K18oqMaIobThEhsGi
         1zBk7lWElCfhzWWgU5PhHBkL9Ohp3/lmk35U4+EJ0M+meQ/j76Xg2copGZryaU+fhS5y
         h91VUvYMjriHRpMRTwSn2G3Ja3ixB5D70CLthRz5I0AkK3g4rNMJzbmxZ7EwXrVCPUKw
         I50w==
X-Gm-Message-State: APuU4Z9jUNJACn+3jIbAnAGbC/AkDU5Omaw37nF7hkrwggL0QtJg2/fY
	lJGdPWavKQHR+Q/2px8Jzk7pWVKe3s+BdX5jag7G/SJX71rPuGsTOW+IIS5JsJHpCMI=
X-Gm-Gg: AZFdTZeeLujq9wcNI9wJyY7MA4YlqZBAowTvZC7QH/Z7GNXt9fJQRY2bCIZUOWr4JOh
	S+pmPQjN/dZhcNTSulg5wqcUf4XThejReemdLZOJ5e1i+Z+sdhE7TRyXsCTQGUtbOQyrSDMzjFZ
	TBMmWPDRZ8trBHg2aqWyZ0Gyj2d7wzchtYGmURw7ez9JUmk9/0bdLZC0OCf3tOzKo+ltulpjB9q
	TagEF4Mrt5/qvGJ6i8TSm8R0FrD0pP0XvWYzyi8bg7/i8EO+r5imcioxd6rmYGGc+4Fj0OtFgw9
	cyVpriV9VNsu7hgohTj/K4gdKf2HvKftqEH8bf65evciz2B7pVxOw5TQ0bHRd9Y34Ulz3lbA8Iu
	Ca+vLe2qUm3GHwimtHFDLSHU/yVDrsrp/wd7s/fnntrTg452r1pEWDGGa3PSW0vFmIuDWvegTOa
	EWN/7DilxEfPjS8g7eGaISe5DXOWy93qEafgM6SC7yCYOT4pea4WDJ70x1bLyv/iY3pr3awA5sl
	9pCeau/MG2ThneZtNhXY5xHpX4+WRopEtNKhK8Sb/7kQLbgq+eYXTzY74WaHUM4B5uKbWPVFoDJ
	FG03o00qt9Mnuf9O2Hecygs7chwUvSk8Gw==
X-Received: by 2002:a05:6808:c2b4:b0:573:d802:fc1 with SMTP id 5614622812f47-57fedcda84dmr1303442b6e.30.1797084152032;
        Sat, 12 Dec 2026 06:02:32 -0800 (PST)
Received: from [172.22.22.234] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236faasm1358106b6e.15.2026.12.12.06.02.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:02:31 -0800 (PST)
Message-ID: <6fcdc23f-de01-4a9b-9b08-e2bde36e021a@riscstar.com>
Date: Sat, 12 Dec 2026 08:02:30 -0600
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
Subject: Re: [tip:irq/drivers 64/66] include/linux/irqdesc.h:82:25: error:
 field 'irq_common_data' has incomplete type
To: Thomas Gleixner <tglx@kernel.org>, kernel test robot <lkp@intel.com>,
 Daniel Thompson <daniel@riscstar.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org
References: <20261212004313.QTsPUaG4-lkp@intel.com>
 <f218fe1e-8b76-466a-ae46-41b70b08eb9a@riscstar.com> <871p7neyqx.ffs@fw13>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <871p7neyqx.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 1:36 AM, Thomas Gleixner wrote:
> On Fri, Dec 11 2026 at 21:37, Alex Elder wrote:
>> On 12/11/26 5:50 PM, kernel test robot wrote:
>>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/drivers
>>> head:   2204e3b351575f9afd192735f7fa7defbe48bf7b
>>> commit: fb28e33fb45cc12c33753b022f929f2c02eb2d8c [64/66] irqchip: Introduce TC9564 SoC MSIGEN support
>>> config: s390-randconfig-2200-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/config)
>>> compiler: s390-linux-gcc (GCC) 8.5.0
>>> smatch: v0.5.0-9187-g5189e3fb
>>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/reproduce)
>>
>> I need to do a COMPILE_TEST build on this.  I'll do that
>> tomorrow and fix up anything like this that I see.
>>
>> Sorry about that.
> 
> Happens. I redid the commit with a depends ARM64 for now.

A trivial but wrong fix is to delete this:

   #include <linux/irqdesc.h>

But that's where generic_handle_demux_domain_irq() is declared.


The real problem is with "irqdesc.h" not including "irq.h".

The irq_common_data structure is defined in "irq.h", and it's
required within "irqdesc.h".  But "irqdesc.h" does not itself
include "irq.h".  (There might be a good reason for this.)

I've become accustomed to sorting my #includes, but in this
case, "irq.h" comes after "irqdesc.h", and it leads to this
issue.  Simply moving the #include line fixes it.

I'm going to a little more testing, but I'm going to send
the following as a patch shortly.
					-Alex

PS  I now normally compile on a bunch of other architectures
     before sending code for review.  I did this previously
     on this code, but neglected to after making these latest
     changes.


diff --git a/drivers/irqchip/irq-tc9564-msigen.c 
b/drivers/irqchip/irq-tc9564-msigen.c
index 07ef7eccb4d4b..bf34f3c5648fc 100644
--- a/drivers/irqchip/irq-tc9564-msigen.c
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -2,9 +2,9 @@

  #include <linux/clk.h>
  #include <linux/interrupt.h>
+#include <linux/irq.h>
  #include <linux/irqdesc.h>
  #include <linux/irqdomain.h>
-#include <linux/irq.h>
  #include <linux/module.h>
  #include <linux/of.h>
  #include <linux/pci.h>




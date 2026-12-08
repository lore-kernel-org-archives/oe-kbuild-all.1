Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747791;
	b=aAGan6cc1Dl8gOPXg1/g1v5a//H84hVWlVIRiRSg/mxXTKJp8RUMdfDifde5p3jbWDTx
	 qCuWy3y8RF5NsW1yUzSbScSQ53+tZX+oZ0uuQkSggpVrPbwkstuoYhNDxTW5ig5gF1tBP
	 R49R9Bgsx88nYJ+7U+xnDtPz0bALFVyCh/h2AiwFYNKbdV6MF2IeIIEFSwp3z6pRxnKSa
	 b5N3ROdRZPoHV57lVsKNDntHFqARmE6bxF0Tv6LCeMGVmoRZRLKG2BTLEmF9S7GDw9o6f
	 CUhuSV7hmPyhQS3GaX8SwIJIvDb8QOafd/WJSblaAXIcud4AiInsws/JDvykpxO50RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5FbMdFqyS4EQua8wBj+jbEQlSwJZHjEblGVGS2diFi4=;
	b=hskfmylXOFNjfNgzogDRMmcC7gHsI220ie5v2XYYqAd/CYlkkSTeihoNGtfqi+VP32Pn
	 Ilk6FOx+lCUYwne4t515wpL1yF0K3VQ3a45D+lXJnE9CuMdQLggEHSWgNT8F+GSt66stJ
	 0xe52dazF6phn6u5LSmsciDT8j2oHIwoNMjX8n4fmob3PF/QHPhEu7Of0YZGH/4VHGd+Z
	 A8/aKkRoe02xMdIQ0UsImR4VKbZW0qvUFxefJlbVkKISA5HbSfh+hOGsVKuplysSTzVI8
	 a2sTeqmBd97fs6GIjTi8VuTe2QZU+ST+LzroJYtitm8cOjX5zHBBGs5Y0HFoy4qiGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxwtZzkV;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0A8606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 16:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxwtZzkV
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so11386e0c.3
        for <oe-kbuild-all@lists.linux.dev>; Tue, 08 Dec 2026 08:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747788; x=1797352588; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5FbMdFqyS4EQua8wBj+jbEQlSwJZHjEblGVGS2diFi4=;
        b=MxwtZzkVWlfebRBS4nyVJWku01Iti+QGcOj4QafA46cUsDFhMyX4HZIpEP5+36Au0V
         GepgyackIWxf+lpp4PJPL5h6gDvWh+FUChSSP6wAFNVmpokmoc2uJBHak/qSL5eGArPp
         554XwU3TuBu/1b1eMLBOVDpnSzIbPERSKWnilUaF++zV6GptyTZqRZjZDF5sO9+ymL7p
         8uGbrIaIbDx9YpZlDTK3dHar6H1y2n6L3vdcJZjcI4BoUWgKP1FwS2YUhdrRSv2FXK4j
         6MuB15zLsK8OLuwPE24Kvul12mUVwWuhlixCEBImYC2A/TTOimEQWqfuFuEH/kVOZv5V
         q7rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747788; x=1797352588;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5FbMdFqyS4EQua8wBj+jbEQlSwJZHjEblGVGS2diFi4=;
        b=Pw1AdbvEN45MhKoVtoVZgfEmpk0vZkOD2D4mjc/Chjd/v7JYgUbpEIbO2eaOMxU6tm
         tQ3Molykvo3n8sfp6TsH77SAIn31dT4iva1DXf9JnQ9GWpA4+JZzB+Qt8wG7MUGY8gca
         v6Yjmqac5k2gYpDcFMj8YBJ/1yfjcLXCl+haQrwJfpDBPfoNJTvT9kzKCjoEV/ZxZKv4
         Q84TGz2jtPEmCPesX8CB/xRnhP5E4iuSLK9hZRRawo8Y9ZTdM+ufJnBg+eAmoZZcuWEh
         vH/eDe4SMjmLkbpdK1F6RAeB95uFzJEbdzqJkMQngLivQ4lr21Dts9M58YStlDuT/+mr
         L2cw==
X-Gm-Message-State: AB4q+uFMPKAdEizEkqTcRtD2mReJEPx4l4w2+1Bd/Mp294nalHFDiuel
	RGe8X2zh+bBkLY6RmDQnok3GRXhE2YzW/LmveBq39Ov0IZ/xXTyh3YjnXPxD6g==
X-Gm-Gg: AZFdTZeDK0SzHGyfa196KMqa68fNj2kfBmfC5Tm/L/BqUfbRoxxqz0GvHtBovmK3HhG
	d6Sd1PIDCAKoYpJndQG4eDL/Lk21OYbYvTlHYvl6FAt53xqa/n1FHAkSiwxWdVlYI51mH78jK9b
	y4noJqebcMVqQqW9cwTh6p+lGXsexzYKwP+xhNIa3oXcwLU7D6JH/i36WKaTeVj3mATmUWAejVM
	KW6fsV7/KRx3nlVYBxMH5ta5YqFnPEBq6MZFwXS7yO4JNuPx7Wfpb35m2nmtZd5EiZ8Zpqrbrlg
	sDUBA8HJos+r7V/yLND4f0vb/bre4JIwAc16FFqPVYDzKnZnW0LOpLUnaUXjVV2BQ8q9Go+P0xJ
	zhYOLiMHgZhy0rUtw68l6L02BTCSQlwbBAdnJt5nq0ut1GlPSOlfM1//FNUYapZyF8XCdYDgPAc
	eM8vNGh/vfT9JutY27jW+dw+GZsC2WCtCn12pVcFsou8edLLKao+tMyzGoKUOLnsm0tHrfTo6YU
	00c0HB4xou2vdPMeEJhfgJ2SQuEERTWSAIjIDnXm73aaoQxDCwH2XljajbEP7VYJjfsttdAyp2H
	OWdGtlG9yBfoFLtTJUg20INCsN9RRAr306mhKZJnz4Q+6zs4/o7UuVl3aVF6a+OS7i2mGVnLSSu
	7hGoLCpN+uWOuuobo5nf2tyN9v3O7iL79OdLPTr5J3luAkup2WMLynvwDmg==
X-Received: by 2002:a05:6122:3a0b:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5f01d0d6d8fmr12934815e0c.15.1796747788368;
        Tue, 08 Dec 2026 08:36:28 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm9224899e0c.12.2026.12.08.08.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:36:27 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:36:26 -0800
Message-Id: <DNFHXM0E20KK.18F2OEWAN901C@gmail.com>
Cc: <oe-kbuild-all@lists.linux.dev>, <pjw@kernel.org>,
 <linux-riscv@lists.infradead.org>
Subject: Re: [linux-next:master 2195/17698] kernel/bpf/arena.c:1082:13:
 sparse: sparse: cast removes address space '__percpu' of expression
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "kernel test robot" <lkp@intel.com>
In-Reply-To: <20261208094343.plvuTIgb-lkp@intel.com>
References: <20261208094343.plvuTIgb-lkp@intel.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 12:52 AM kernel test robot <lkp@intel.com> wrote:
>>> kernel/bpf/arena.c:1082:13: sparse: sparse: cast removes address space '__percpu' of expression

arena.c is fine. The cast is in cmpxchg() on riscv.
Its 4-byte case casts the old value to long.
sparse checks that case for 8-byte pointers too.

arm64 got __force for the same kind of noise in
commit 212dd8477653.

riscv can do the same.

diff --git a/arch/riscv/include/asm/cmpxchg.h b/arch/riscv/include/asm/cmpxchg.h
index 662e160..28ad963 100644
--- a/arch/riscv/include/asm/cmpxchg.h
+++ b/arch/riscv/include/asm/cmpxchg.h
@@ -245,7 +245,8 @@
 		__arch_cmpxchg(".w", ".w" sc_sfx, ".w" cas_sfx,		\
 			       sc_prepend, sc_append,			\
 			       cas_prepend, cas_append,			\
-			       __ret, __ptr, (long)(int)(long), __old, __new);	\
+			       __ret, __ptr, (long)(int)(__force long),	\
+			       __old, __new);				\
 		break;							\
 	case 8:								\
 		__arch_cmpxchg(".d", ".d" sc_sfx, ".d" cas_sfx,		\

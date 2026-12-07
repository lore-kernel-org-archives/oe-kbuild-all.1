Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631087;
	b=FXqAuFvXjhe3VKRXDR+9qJitMUuT4xelvGdS2zvV9ZFyjeSuuMkc7DWYbl7VMf1rBz2x
	 gNSFNVlyGBS8v/DjEETXL/vjVw4cEjXQIOExiNHYp1j5YkdDFEFRoXit1j1ZhTGFYjbpP
	 vbsjvGLwbcIGp2fHugBN0Ct7wW6fKsm+FnHhowgKmO1jSI7vcq9JJKE2JiMFE9ZJAZ5ZJ
	 6Pt9oCinRy4vMknG1nFQY8qXgnHQFboh7153HGKqI8uTM2O8fLI/axBwTg/FT8Oa2vOlK
	 d+xWFMR60nON72g/k3Rl2y8d38SZWRv97x3R4PPJ/qWwiLL+HZR69bdn6AwT34/sQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
	b=ssg1TN1aEUXui/mMiyO7RHdFVrSW5ALY4FwfMM28711op/Mz7yya/E+DnTDFkiHYamQI
	 5P5guMbR4D2MVflsmWcMyOfH5J2gDJtta9Xv+vkCTqZ1caRfPTQxqQLBSMaX/Ui+5twwN
	 TX58QfzHU/aKmOsEa23W5HIO3jyrgZAte5FKVZfSVPTECQ2o6MrX4gfUS6WxfwXRk6QS3
	 QF1+TBZmHO2/tQ7MmNf+u3SA8gLbsGjjzr4O5hZOKt2IgloT+3tFLFBsqyVyuane6A/jE
	 bcH5xKnNUG74MNPM9xoO4HByJcBiazfxA0YgESDTeaAOomCt0w/gks0UFzfSlepp2wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cck31E3o;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA23606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 08:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cck31E3o
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1305793f8f.1
        for <oe-kbuild-all@lists.linux.dev>; Mon, 07 Dec 2026 00:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631085; x=1797235885; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
        b=Cck31E3okpBLXggprMZY8MNfvFnc6FkkW0VQfAcO3QQvyb8za8QRqsGisLWemTQ/IH
         1SV7+UvwnJUczMPZvqoVulPkFf8rq1l95dioODfOGhJI9jYTE/jB8bFbRPKrt+yo7FSp
         J454RRDCT2tXjLUzJjKg/seQUZv58OI/n67OaZT0ngJN+Ko2py440XDZRsf4ZLCFZseY
         g+CHy+I65bhYRjr6eIWyLoxEOyQ9XRtr1YqE36WSP2xLbYUU8gSZrEybHu+vU+tTlOht
         V1sspuUzu+o/tHlFWJkJod/B771XzfLbsQ9V7XItRSkqLqHAu9eg97Uf58h8S9bnJLQB
         SPaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631085; x=1797235885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
        b=RN+fl3FHIrVdzZfSlT5wjn3lU89/cqBnk33XekqNyZYx50YkaColLLJf83QdGAqeaw
         364gKIGvxCzgeSaAUphT3/G0R07Dnkhi3B42XMEgAbiUJfwLE+OwoqAi0OZcaKH9+2sw
         vB/2eect7mHgmHKyVZ5pu4gwdkJYWBFLbnBr3CQpkXbGHmigaHSTY4KTuxPv3AWBJvr0
         OtX6wPb0p8KBnxoMFemwmIAYq0j218AJuOKp9zOTeopNuSJLBTkbv2EO2QR3FM4TcgmG
         3O5PUo+yyQXIaQbmWiDDLfE9OAOCbYlPAimE7Behd/hZjcs/M8ZB+k1yVf0s4iMeZtVL
         WKGg==
X-Forwarded-Encrypted: i=1; AL+hErG/KIsLn0Sjc/lBv3aOdfL6BNbO3L4JSae1lTJsFKIFiD8AP7nYjSIml6u+b3DFQEUoDi6fkzehPa4X0hhJ@lists.linux.dev
X-Gm-Message-State: AB4q+uEQUuMBiQEEFaAu7mayevj+gT3PG4t3AK1AIVdzJT7Yv7NHKf1h
	vTdpa+GAz6l4tWPGYPg++IQMGPE9H7f/KMkp5Sjmxlk9VIPvRJfLtb2s
X-Gm-Gg: AZFdTZcdI6iAv4D42NLXhw4oiL3mRZhOrWXqivWd9KHp6450/bsoGJ/eS32GN2Xb0zT
	cKGIFftr8UmBCyDvaWGRmWrnfZXPa4sRhkar3zgVqa+INxwPomoeD76A/rb6VJIRhltgWQMWwrE
	PW7wWhoIygvvOIwX2WFNcoBrodvlwQTICqymuBYkHCT1FeVawFAil0/Dasa6eHNCc0SS0Umykhm
	EkfXI1Nd/AYudAom+NVACp3bfmtQyNoiqSWncfBryxqv1uw+xcjQgOcU7mgRcZm23rzYzOHHGTv
	st6LPPAot+NBCQXwpL1d8xtGu3yt+e7Etx3vqqlsxGsY69iw6qwsfuCsLUW2oDKt2QoDilzM7oH
	gsA93p3IiTdEAL2UiEbfixTo5iTmEFJlUZKCrQAJzGr7JxGstltbNwB+KbDGfIIb2e2VQWzSsWk
	MeoJ6pdvvyTK9QaHfwgs1Upv1stQ/gTtHJCV02HcxOoQvXiW6KDkkyRlyZgksDyQDSlyUwT1RAw
	NzndmNqHQ7XX4pWbqHxzctoCR+qdJyJJ1tDYTFBtPhBdpEvu7x0P7xDfCbyIfpnc30LqVvkjVzh
	8moXkRLGDiA+or/GCWxO18DM5+hkR+roJ1PaMtMg9vWsamb56dXgS0w0IGU5ycC9+4LBSGCxcYI
	=
X-Received: by 2002:a05:6000:2f87:b0:4a7:ed95:7ca2 with SMTP id ffacd0b85a97d-4d1ecb04467mr19380887f8f.52.1796631084863;
        Mon, 07 Dec 2026 00:11:24 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm21962730f8f.50.2026.12.07.00.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:11:24 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH] mtd: cfi_cmdset_0002: cast away __iomem in cfi_amdstd_point()
Date: Mon,  7 Dec 2026 08:11:22 +0000
Message-ID: <20261207081122.1626801-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205041615.AeQIjiTP-lkp@intel.com>
References: <20261205041615.AeQIjiTP-lkp@intel.com>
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

cfi_amdstd_point() hands the mapping to its caller as a plain pointer,
and sparse complains that map->virt is __iomem:

  cfi_cmdset_0002.c:1290:15: sparse: incorrect type in assignment
  (different address spaces)
     expected void *
     got void [noderef] __iomem *

point() is only offered for maps that are linear and read through the
simple accessors, so the mapping can be read as memory. Say so with a
__force cast.

Fixes: 4e5457fcbc14 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
The commit is in mtd/next only, so squashing this into it is fine too.

cfi_cmdset_0001.c, map_ram.c and map_rom.c assign map->virt in point()
the same way and draw the same warning. They are not touched here.

 drivers/mtd/chips/cfi_cmdset_0002.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/chips/cfi_cmdset_0002.c b/drivers/mtd/chips/cfi_cmdset_0002.c
index 5b5a7811e457..8f39fafaffdd 100644
--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -1287,7 +1287,7 @@ static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
 	chipnum = (from >> cfi->chipshift);
 	ofs = from - (chipnum << cfi->chipshift);
 
-	*virt = map->virt + cfi->chips[chipnum].start + ofs;
+	*virt = (void __force *)map->virt + cfi->chips[chipnum].start + ofs;
 	if (phys)
 		*phys = map->phys + cfi->chips[chipnum].start + ofs;
 
-- 
2.53.0


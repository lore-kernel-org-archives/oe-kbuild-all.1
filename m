Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671236;
	b=q3aAr/ID2Xrvq+juoRPHQxI2+mZaMA4agg82RxLbnwhCNwUwHesYwG/styUGA6fhaPk2
	 9EPHtb1CmyYvW5+enemrGYFKdxH4BZmg+LD2O4vG/oQ6kTEpWJ8MHIOiI5AuF2yulJHuj
	 Z3vnNGiTKf02JV59xprzMiM5xyZuA9lQWK9j8ggBLwbm7jObfBWYMWfc5V+1jP0Y2EY/I
	 CAfFt5jzk145ZjmkQsjvO0WO1FnMRsPeXuCDLYCuMVkZHo8rcd4FJ89Hb4h0k1ZvJ1xPr
	 ZJDM3Q7siIX/b30nd3Msj/JZDArkCCsikQMVy048Ju2xVq8FoB6r4Tm6Brk+aLHb+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
	b=T10aQZ2xCohjIAL2aW1ydcnYS8QDt6T3YzIAoQetaQsoX7aTjOv2CfMCCwCB0hELEpVX
	 jduW2ju1N6aJ+Cd0L4psVP+2skT4jRdP9FC1+h10z9s0sePR+HVdRCxIDOdbVQGptYEru
	 pO6Cqq98C1dDddVz1Y06EMpYjGfTMakpDX4HwGJicDSyEUWWox4jkSdBtoQofE33qNkiw
	 VVjBcOwhjzHZVo3WqiI19iPNHyePVLe2foyuSE2N0QSfdKvqzWYBzO0q1qLOREiWIcQFM
	 mBHkVAXNi1S+7shiB6cQrCao21qYH80ITGF0ZHmZDSBBZc9gZJ0CXLSHpZGmJIcfyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdOzU5Lk;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF78606A32D
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 19:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdOzU5Lk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so1214455e9.0
        for <oe-kbuild-all@lists.linux.dev>; Mon, 07 Dec 2026 11:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671235; x=1797276035; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
        b=QdOzU5LkjSkzQqJXpkt1uwAtcKqz1hu5nSPX9m+MUgfVCNMgdn3ZWA+QhS2LzJ9zwe
         Zkp6eW4vTNUJUCgBMn+gu2B+fm256hNy7y//xYQm19WJrRF6Qe/4Gf7hdGOHiEUlBFo8
         m/6DspI/35eLwOHqe8nfm+aTC+5SbTSsbeK/8mRe0GTiu0az3ghb/6BkD+sGqshCY9AJ
         GSCZqMY5/27/8I+P7S0HL9yx+bAdSKirYslxvUB7CW0jv718Vfrzve236mQFi3C3RJum
         QYtCWZ4LyWOQOIVPUx7e0X8NyhGZOhuA2ntEG59zd1aofRCEXBkfw98JoMPT04JKqHCy
         4Dsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671235; x=1797276035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
        b=aKitku4PCl8ZTsfTGd+V3C0WaD2xDVrJkq9IbEN0aZWM9NHjaqAxPrMc44hfTmFIZ7
         uqir/nNhj3ad5Uroz9+fXDm8SH6BlvhjvP2x0Zq1XU4sGbEa4B+Wg9CA36/1pLJDtXpY
         sNJ9ENkXBA72RS1/dt85A5qudRBC3XdUargP+L7btgyDhyc4EdOfFdHeGQiWlhg685PB
         7qkxX69h0w/fT/9Hxuq/iPvCgCEQVn2PQdkhaQRHOolNhX1xhZyO44pWNgQasWvp8Jdv
         Kzf5eebIqgbwcsVFz0OV7FpxMuE/yCshymTbbnXThW3uJ5iDMU8TCbyScgiCcFyfO7XQ
         dllQ==
X-Forwarded-Encrypted: i=1; AL+hErGKWU7OkGAYc7ZPpDTN7L+yYAR9rWEK2jIMZHmDih8v3jQB9tF/Yd09NB1MZ2/yYGhKJsP6rMIi69pAKc7d@lists.linux.dev
X-Gm-Message-State: APuU4Z9fF9x73euyXT1yQaIDV9sI4Go3PaQdIttaiT0ku6Lfzy+dtfoU
	AssB9kxLvlBLcv6Zh3p9Ph6yPgFLXFI/rLztxcnNysmFYMx2DiEateGJ
X-Gm-Gg: AZFdTZdICB9P3Nb/qDIzQYA8yx/5t2qfMCdB6y807fXzeZrZ7s/BFbGsKTdvDbcDNNc
	2g5JgsB0xR/xj5KapOLTEQnfa0xw81fCAdvycTJ1V5vRiBf6EzEprkad9H8N6mtCY0zQu2fdEDm
	OouCDWN/HORNJY2C3rtI0F1ZzMxNtyWepM5HwNRL/wVsyrmZsnupbsZ1H/zjAYWbR1CLSJiFrqR
	7ycKrOGkeabX/3foN0DUlvQRqYo9WntxF8ZafShQns+gmKtgg5WKQxgec4PXmRfB+uIMODeDlrn
	IrZoK3U9f7szzOcaUxwMXfYzvjjesKnA5/6wMUNlyiOI05YtwRByn3roH/vl+oQierpqEFhriUT
	7GDKgU04ZcZCKpEiyeLTrxnwWw3pYvJzwLq8+91cP9gGhy7ipHNwKGVA+E0US8jglqsOk0uTtzs
	NUQ35k15aMyzNUK87okE5OA8LwS2qdu6cEqAfsYb1KEWa259oncMFbT09BjqtxLi24SGx7kjGUx
	yNtionSvEYJy6pMDVPj3TnMKh/ciC8FowVgQ/TO6TMJKXuGDdOZgD7pU4L57lIE4CzQby+SyyX9
	2OWPhXMRpr5DQIjPQR1d2lONoj4iDbn28KYMs06fat5zI/2XOsyeKeQ=
X-Received: by 2002:a7b:cc12:0:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc06bd69f2mr7141825e9.15.1796671234595;
        Mon, 07 Dec 2026 11:20:34 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc072a3e84sm3523685e9.2.2026.12.07.11.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:20:33 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
Date: Mon,  7 Dec 2026 19:20:32 +0000
Message-ID: <20261207192032.1839464-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207081122.1626801-1-orgads@gmail.com>
References: <20261207081122.1626801-1-orgads@gmail.com>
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

cfi_amdstd_point() hands out map->virt, an __iomem mapping, as a plain
pointer, and sparse warns about the address space. The warning is
right: the caller reads the pointer as memory, and a linear map with
the simple accessors does not make that safe. Those accessors read
map->virt with memcpy_fromio(); only map->cached is read with
memcpy(). On arm64, physmap maps the flash as device memory, where the
unaligned loads of a plain memcpy() fault; on sparc64, sun_uflash's
of_ioremap() returns a physical address. Both pass the current test
and probe AMD-style chips, so a jffs2 mount there now faults where it
used to read through mtd_read().

Offer point() only when the map driver set map->cached, and point into
that mapping. That also leaves no __iomem pointer to cast.

Fixes: 4e5457fcbc14 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: point only through map->cached instead of casting the __iomem
    pointer (sashiko). The Octeon map sets map->cached in the MIPS
    patch that goes to Thomas; until then Octeon is in the same state
    as the other maps. cfi_cmdset_0001 has the same gap since long
    before; not touched here.
v1: https://lore.kernel.org/all/20261207081122.1626801-1-orgads@gmail.com/

 drivers/mtd/chips/cfi_cmdset_0002.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/chips/cfi_cmdset_0002.c b/drivers/mtd/chips/cfi_cmdset_0002.c
index 5b5a7811e..03cc022b8 100644
--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -518,13 +518,17 @@ static struct cfi_fixup jedec_fixup_table[] = {
  * Let jffs2 scan a linearly mapped flash in place, as cfi_cmdset_0001
  * does: without point() its mount copies every used eraseblock. Only
  * for maps read through the simple accessors - a pointer bypasses any
- * byte swapping or bus locking a map driver does in its own.
+ * byte swapping or bus locking a map driver does in its own - and only
+ * through map->cached: the caller reads the pointer as memory, and an
+ * __iomem mapping may not be read that way (unaligned loads fault on
+ * arm64 device memory, sparc64 hands out a physical address).
  */
 static void fixup_use_point(struct mtd_info *mtd)
 {
 	struct map_info *map = mtd->priv;
 
-	if (!mtd->_point && map_is_linear(map) && map_is_simple(map)) {
+	if (!mtd->_point && map->cached && map_is_linear(map) &&
+	    map_is_simple(map)) {
 		mtd->_point   = cfi_amdstd_point;
 		mtd->_unpoint = cfi_amdstd_unpoint;
 	}
@@ -1280,14 +1284,14 @@ static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
 	int chipnum;
 	int ret = -EINVAL;
 
-	if (!map->virt)
+	if (!map->cached)
 		return -EINVAL;
 
 	/* ofs: offset within the first chip that the first read should start */
 	chipnum = (from >> cfi->chipshift);
 	ofs = from - (chipnum << cfi->chipshift);
 
-	*virt = map->virt + cfi->chips[chipnum].start + ofs;
+	*virt = map->cached + cfi->chips[chipnum].start + ofs;
 	if (phys)
 		*phys = map->phys + cfi->chips[chipnum].start + ofs;
 
-- 
2.53.0


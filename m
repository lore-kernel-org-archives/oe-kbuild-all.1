Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765206;
	b=3+7GZ3gV1f+I5k/Meg/I1tQv7qfPN8SCXD0Gftz/teaFlk0x/rOtyj72AqzU9QLn51fH
	 1kuOFBpqsJYUxlZx97N3hrgCbS22ppUzfWBZE+UPsGuOB3SsJwmC5ssMtZsIc8aVX7oGy
	 OxLC8pb6YyehV6HZNT+F0gmRpRZeFaJQ7So4zt48LSVqfphZjd9chBSiZsq5HiV8/Pn3m
	 /9MF7iI0qODE/2qhOX7mQtfQ2Onh8XgFlE3pszeJyxtraJpFKslhxA+4AFp7mT3TE7+yL
	 njA7zu3kUNkxWUYajQT8AH+GcLEJXwQieG9JQ7fiYKPNRuD3IeSRPuRV3ymlh3i/mGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
	b=DNB8nSBVI0zuES0b61QuQo5p6jhlsLc6UiiNcyROT6PwPxcCe3b3SLGztyp/in4BgwWh
	 vAncisKf2iN0JVp+Ufvu7UqKKWCkyCCdEeqPiEsNtlXusPPJ9eoX1gb+eKtY7BP3HZ3XJ
	 yuBpdV8fHVgJl/aAZKuRJr9jpCy2KlHHinHhBpktuao1+OJTDmMGpS4T3QXX7EpZa6CK/
	 wxvLpi545f362L/6rINhJ9anps3zGHu4XmVunwPcc+NFUNhGu/24J4Sb+ecNrBQMcBMXc
	 ypADEFMcypHh3dQsD7YRTTrlaeMEk+/Ev/xypai/u8s00c6GTHdp0vx6XY65mZZnKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JjnxqU2/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BC1606A685
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 01:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BC1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjnxqU2/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so55913345e9.1
        for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 17:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765204; x=1799370004; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
        b=JjnxqU2/K0DywA5n+5pxUYA5YhMS6THAj7xRtlymTEOrl6dlV9S5Dzwc5oexy2KcV8
         6bPxuZpVJ8XLxCk4oercH4oH0X9b6h1NudWyebbsI6nmzaCFyarZTaoLqB81FJoWd8q9
         ZKXQlEhmj+iWG1ZRE4fFT2GBoJpjt80GYnKTRvtgf7daLPCna014A4PiFwb02zRWC4sk
         cOAV/X7yoCX01Ezrq7zC5qgR2zZU3FtZrugSLNKdcQb6XhjB1GhRwfhhKAtHyzVa1Sb9
         x42Ent2/rsOxvfhn9SyOaK/Rymn66CoK5iY0nqPYlsN6ZNEwEaKqRXsZUkWWZTntpl+m
         lOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765204; x=1799370004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
        b=NWAoM55kh3wzErEeIDwVLZcyf3F7QxHuSquIRTZn7g1xqsKhVcYrxaMdx+5NFKUKFW
         IlEzqZDle4xC1vKu4hXBxLR8524XPvrZpidabd0FurX4IhcR0wLYbKFTb/dUL+snSFB9
         ShxtJwls8I3crK08aWoEx4bv+p9Lt2nLVwiClUDXSsVmnGUk8rK5INiHxpvhMctVxOAT
         j0xvXxv7qSWRZyizjLDKoX2JNoWmEeooIaVZj1U3flUrZBbmr5WbPJQbfuFENiytQvki
         v0+lwAXVByUv/ZsWTC4DlLW0tNlKNohvknuEBWS+gVGLlYujbbQcP1iEMw2zcvABB9eJ
         FwJw==
X-Forwarded-Encrypted: i=1; AL+hErGaUN3nyxtKs2maXKVLg0gSFviY/2XqjdYDCmCBrmy0YtFz0I2XapGw9smCFChl7dZ/uuJwZNHMI1rJMkYn@lists.linux.dev
X-Gm-Message-State: AB4q+uE4Uo7GQDcLIBGcQp73eaBQLt73I24nsEVnib36l5gM6q6X4nHZ
	gc0yVGVCQGaKjmd8sgD+3plaPTCy3XvGCk2UHGcvXEYYBaHPsCgG1ypLl4pBTg==
X-Gm-Gg: AZFdTZcwpz+nJ5MFTNCicP77IIu61GltuoFOEpcGVA419WkrfvlqYkY+ys2rkaf82hy
	ZoKudCUPQUJ/EbC8mQlVY6ZvUR/LZnbfFA9gl3RCxNNVEwo9BUeeFtnOA2LfAXiLSDaPVd+yxPg
	n/cpatr1FjRQjcXo1MF/mhV1+tgSZ/ig4F1VeD2jCd9S/vbpMGoj4E7v21rblBsE4hdg+102tES
	CgjaU1lLsCLXbVaZUA3lIdtKJIG2vulUWG/VsBncqOo1ScogC08V8cxwPfwTTvtJHY+QCkLgurh
	Jpr1+nmLPNPITwhUiSMI+bxT2uT3mDqK+6lSgJvAf1CI2CkpeEx8RUzIa2Kg5bqrGLCXd9Vor6J
	MVEJAaxp7Gh0No+olwTRmvQOfYKGYJoTyD8//xhVqNflasT1F5DpinWX28swJXijXuHkNfgdM6I
	bJsWfN62kp9gdL1yFYpSaTrA2Sfb3KhE5NfbrwZU4CL7gnRoMcghCRfSCb8w6ng5BZS+/sVe1dN
	oq88y5+BlWfxLdWD42GAazHkOVfSp3pz4/lCVylinV0OvQOM5T240YpNx4Q7vudCtmWmUN5+Hz9
	nVKeItu+s/92utqrI1AuGl4HCiVHYq4dQ99RI6KCve7Z70N381VgRPcv6BQqJw==
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr505632355e9.4.1798765203868;
        Thu, 31 Dec 2026 17:00:03 -0800 (PST)
Received: from localhost.localdomain ([94.252.74.13])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1202828165e9.2.2026.12.31.17.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:00:03 -0800 (PST)
From: Oleg Keri <okerixx@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add __must_hold() annotations
Date: Fri,  1 Jan 2027 01:59:54 +0100
Message-ID: <20270101005954.307198-1-okerixx@gmail.com>
X-Mailer: git-send-email 2.56.1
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

slim7x11_ec_command() and the helpers built on it run with ec->lock
held. Annotate them with __must_hold() so that the compiler can check the
callers, as must_hold.cocci asks.

No functional change.

Fixes: f6f1e70a9d24 ("platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261231223132.H9vkHgG0-lkp@intel.com/
Signed-off-by: Oleg Keri <okerixx@gmail.com>
---
 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
index 2db46fbf1f75..306bd4c9b9a2 100644
--- a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
+++ b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
@@ -69,6 +69,7 @@ struct slim7x11_ec {
 
 static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
 			       u8 resp[SLIM7X11_EC_RESP_LEN])
+	__must_hold(&ec->lock)
 {
 	u8 req[SLIM7X11_EC_REQ_LEN] = { cmd, arg0, arg1 };
 	int ret;
@@ -92,6 +93,7 @@ static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
 }
 
 static int slim7x11_ec_ram_read(struct slim7x11_ec *ec, u8 addr, u8 *val)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 	int ret;
@@ -105,6 +107,7 @@ static int slim7x11_ec_ram_read(struct slim7x11_ec *ec, u8 addr, u8 *val)
 }
 
 static int slim7x11_ec_ram_write(struct slim7x11_ec *ec, u8 addr, u8 val)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 
@@ -112,6 +115,7 @@ static int slim7x11_ec_ram_write(struct slim7x11_ec *ec, u8 addr, u8 val)
 }
 
 static int slim7x11_ec_fan_read(struct slim7x11_ec *ec, long *rpm)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 	int ret;
@@ -211,6 +215,7 @@ static enum led_brightness slim7x11_ec_kbd_led_get(struct led_classdev *led)
 }
 
 static int slim7x11_ec_kbd_led_level(struct slim7x11_ec *ec, u8 level, u8 *old)
+	__must_hold(&ec->lock)
 {
 	u8 raw;
 	int ret;
@@ -294,6 +299,7 @@ static const struct hwmon_chip_info slim7x11_ec_chip_info = {
 };
 
 static int slim7x11_ec_fn_lock_toggle(struct slim7x11_ec *ec)
+	__must_hold(&ec->lock)
 {
 	u8 raw;
 	int ret;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1


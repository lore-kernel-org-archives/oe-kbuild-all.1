Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505859;
	b=So89mV+U1hfzJkjUEq98YZj+31fT9xVj4crsigbGGc2zZZXZHnEgqFAQvu/tIwp9B9Hp
	 +0NXHZQCnwDDI2H1tdjsrrEf3aO2VFHzmiWgJQPO2yUN4l2jtwa7DoVzvPv2Hh0PxGKBa
	 M56EOaBESQ63bSvABUhg4ZJRb+P6XDOmCjO5HXn2hZiNFTVsIhYyESkLv+GA67UiiP7Ou
	 KA/pa773xkXyzekiUiW2olBHX1WrdQv8QgTwFxcqnsLvenldvmbvPTMsFztFpWjHXhryM
	 IJ9hm8rilUdFLfAunqbNFn0cH9TEyCCwWWyKKN2ly6xdM7pZvdY8dSfsP1pqJreW4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505859;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3Ay9PHlxvGdkevQcDxTuhONsO9EIKXWR3D5G/GkY/3k=;
	b=CU5odNvZqmuQskuRB/Y590N71QE9yqlaMm4AQklUqKxzlRTNl2bjFjIHVFL1xqlKz5fz
	 aDSb6aIDPW/bDIS+ljFWG4ipYKWB1rDfCXyiaos8yKp6mVotUBCSOQJGIIDrT77xj82xG
	 PL77QkFhEUhseOjFBPNsCYmyDmMxMY/kH7mKrGmBXAhlwbGq3mqqidJmoQqNyR36TLCy1
	 INUX/5PWhlaqFRhcqRCGog+9y7U6eR7RiFfx4snISyrBZsJzz/RKE84+Hi3llNt/ZjqUd
	 KGXKKi/pRJUIkRLipqbDI185Im/7tSKb8Pp3/IZ5PvasN5J7jNvzS+7e28w2y5gtXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f0Sd2L+s;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A3606A329
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 11:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f0Sd2L+s
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0F7604E419FE;
	Thu, 17 Dec 2026 11:10:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D29A0604ED;
	Thu, 17 Dec 2026 11:10:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E8959103C1F92;
	Thu, 17 Dec 2026 12:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505852; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3Ay9PHlxvGdkevQcDxTuhONsO9EIKXWR3D5G/GkY/3k=;
	b=f0Sd2L+smKQjIwZ+OixEyZX/5ZzoSGrsuYl1h42zyQSKEwJK0lktWhIYU658J8n5OpWgHR
	/E0UJ51dquUMasAlv/0+Gt5fvU4sSWZJboShygcsbpIOhaNh9qNOC6pusZ5G/2RNCkj4gG
	2El96LxRsAY/BnkstHyVJDmqPZsXGILvwU8RYfyp0oQD+hjnjNoYi1Et/nSEgTKn0QuVy7
	FImjbfKyj9vI1iJ7EXY2s29TSDe5Fq78nfciaENR85ruV7o233SPfJ2oZJEdIwHQ6Ce/WR
	9T9TSOSZ1zQyfpQ7fkGsyW36nTpBQ46n5RF7AMzOx3aXl43R7ilZkvfiDNZ08w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  lkp@intel.com,
  oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
In-Reply-To: <20261211113551.3798996-1-orgads@gmail.com> (Orgad Shaneh's
	message of "Fri, 11 Dec 2026 11:35:51 +0000")
References: <20261207081122.1626801-1-orgads@gmail.com>
	<20261207192032.1839464-1-orgads@gmail.com>
	<179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
	<20261211113551.3798996-1-orgads@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:10:49 +0100
Message-ID: <8733rwf9hi.fsf@bootlin.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Orgad,

On 11/12/2026 at 11:35:51 GMT, Orgad Shaneh <orgads@gmail.com> wrote:

> Hi Miquel,
>
> Thanks! mtd/next was rebased after you applied this, so the commit it
> fixes is now 3f633d7f4f88 and the tag in 630e1e5cf3ba points at the old
> hash. It should read:
>
> Fixes: 3f633d7f4f88 ("mtd: cfi_cmdset_0002: implement point() for simple =
linear maps")

Thanks a lot for pointing that out, now fixed.

Thanks,
Miqu=C3=A8l

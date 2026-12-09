Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813383;
	b=IpIvYFo4gXFP32N6y4o9DVbaPwhOs9g5bwrtbIK3raPEDEDT4Z9fOaa/596g6U5MWzJQ
	 QYKnc80N8YNWIs7EOKbajjgoJDrNpYKTRQ5MYrLmLXbG6I5LrvCnXeVKzaTPRadt0c7Hg
	 5PReJiE8YWy+zWM7eqANJBZD5Lvawiw6ikuTu9yT9+VlhAk3TELMW1P9d1k3x3Eg7MLL7
	 X4mUvcV4JEvUxr1VyIedcIRv0wP2qrbZ4iZUvHOqUSqiRpAAYTb/TbG28Vxyq0hzW1DqM
	 MrDV+T4ogRVmETvtrl80PySL94ftX+EI2m1CoA95jZZxJegllRk5+1FKIOPhsjV4wLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813383;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Gcr5Q5J3yedt/iorz2UaYt6hhsvqQtu8vq1RBOag9/Q=;
	b=jqR2uyZOqh4zBVdzBfnrT5EaMn/HY6gYqtqQ0KEzTRXi+T49S1XbuZ0DPH4T6dUwVmLu
	 FIdx0b4OIIlK+Ve75KbhulkLun2v6aijo1m5J1Kh1a++wE+GI313PUWR8Niy2zyUdo6kO
	 6ugf5hs+/Vo046SbEu3mnpzt2brtZj7FRPJXmVzThWPiIkG7S+wWt1vXPkd4LQVDLwyYD
	 SAgLriCG2g18pZ9ViI93Q06equ0HkVDK2je5NAH8RMgCqy5rlyQR/WcgUKH6DcbBJ+DKu
	 ZN2DFQBNzxZRkIyAqzT9qKDD8YZvpOswmNWub/MReAEThrilWtXxUUcKDbWtvKFxVoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g+TbsDrr;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F82F606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 10:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F82F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g+TbsDrr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 81A6E4E41925;
	Wed,  9 Dec 2026 10:49:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 50AEE601DE;
	Wed,  9 Dec 2026 10:49:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9665011ED0930;
	Wed, 09 Dec 2026 11:49:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gcr5Q5J3yedt/iorz2UaYt6hhsvqQtu8vq1RBOag9/Q=;
	b=g+TbsDrrig58ilbYTFqdTkYZl1Xjvh1Qrpw5TS0dk2sepo5VtwpV0KDlE7BhgBXrxJ1UkH
	uGWTxOcjKtIesz7PoPCU661PBpH/y/5d77DoeBOzowf37lvsuP4CWhn7CyDzbcG21aCBSm
	eGr3ImPar/NPeXoA85tYLicnaVkedYlBS8QyyO6wdjpSF7FmAPTPGECQCu4+UbY3YHhUJs
	WC+X7InKA7FvXgg9/wIA27XzD2bnPJfNQvrB+9u6Q1oSyL2UCFEvyqGq2d3GTnaagrTF8J
	YxCIBmwEtQednq26FqnnxydPGa/xoQ17eR2t3PAgFTvM+i/VbApCVfz1GtlAoQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Orgad Shaneh <orgads@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 lkp@intel.com, oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261207192032.1839464-1-orgads@gmail.com>
References: <20261207081122.1626801-1-orgads@gmail.com>
 <20261207192032.1839464-1-orgads@gmail.com>
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through
 map->cached
Message-Id: <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:37 +0100
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 07 Dec 2026 19:20:32 +0000, Orgad Shaneh wrote:
> cfi_amdstd_point() hands out map->virt, an __iomem mapping, as a plain
> pointer, and sparse warns about the address space. The warning is
> right: the caller reads the pointer as memory, and a linear map with
> the simple accessors does not make that safe. Those accessors read
> map->virt with memcpy_fromio(); only map->cached is read with
> memcpy(). On arm64, physmap maps the flash as device memory, where the
> unaligned loads of a plain memcpy() fault; on sparc64, sun_uflash's
> of_ioremap() returns a physical address. Both pass the current test
> and probe AMD-style chips, so a jffs2 mount there now faults where it
> used to read through mtd_read().
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: cfi_cmdset_0002: point() only through map->cached
      commit: 630e1e5cf3bade3432d839c464b0b26997e98d3f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


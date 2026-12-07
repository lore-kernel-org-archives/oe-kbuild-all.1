Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670273;
	b=K5OyOAK9wHV1ZW6kifK/DLYsM+fw7qsJlVwjKgoq3irHWOddZJnVQ6dgJywWH1mU0++W
	 jemJUl/qUjPUDpzKz5/4QDWf5gTWSydmlJhRcQj8Fcz3l12hxlhrH+Ju+t8MMbCwQI6Fg
	 jLOlho+u9rF864JSQybwdTZnh2dAXImfykDV9i7NCpon6qPFvtEt90SdeRUAenOODelpw
	 CYTADLKzFrrNpvwHf1zxJ4oXABmgpkFM+GsV+turoqVxgyZ35tiqTcfgFcAOTi+ilFd4+
	 m6+1SVO+rpVp52O+j7+DBVIDm2/xSMbUArhwvhdfPR71Gx0f2uFKnbqOSQLHHyA/0zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670273;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7mF2JP8SeOAKFlqtet+CiXSgovvUUHv6gqtPjevlGlk=;
	b=mkVSZqY8hrEQeR+CInkXiouUtPJgdIA54sEYiqiRF3858v2DZWN8T05VDO/ZwjY/eInT
	 LUOHk/clcE5w3x8qMRKYtcaAdaxHFfB8w8iTkSfMB/51Sx8FgFTcbd6w5JnRRPOKKVUos
	 RtArH1dLfrtWdSXp9yIH/YNx1HFCfA0vg/XjWYB5ZZfuK5rwDkeSpUL+JOYRyEj10KsIe
	 sTyBz7YnduUQrM9VBVNg0qeEXaGP57S/azGdj9+8nvMjOXPm/wRIqJTuHMKQxCjIbqqTN
	 KIjrhRr6gC7ZjfX3prW0pPpFa3BzLoCIOQbInONk1A0XyjECATc9gbXkRmM2xw9g5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KtUvUT9m;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4B3606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 19:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KtUvUT9m
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id DDC8E40E0252;
	Mon,  7 Dec 2026 19:04:24 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 5SF_Lq0gpFzV; Mon,  7 Dec 2026 19:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796670261; bh=7mF2JP8SeOAKFlqtet+CiXSgovvUUHv6gqtPjevlGlk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KtUvUT9mOvz6Pg/+BxUf0ovl+YykJRtxtzmlzF+4bZXXIDRnC8WfD6bLO2VSXDuYp
	 vtDETCQeNaqaDogdwkoiARwQtG3nTcwmJBL6/Es+89CdHTcxPitlQjJctm7ogUCvrW
	 UL0p6+bWeo9bLiuE5KJI6dZq9jA5ZZF7/d3qOCqPEpkyT7iSwiKZgXtdtnxHJpBj48
	 UiZ7sO/aLrR8MEgxYv5/lju2IAZ3wM0KvJzoQ5pNsX4pN7MQMrojjz3b8uXN7RFFbU
	 aAyw2jD2hQqB0O3rtngbP+WE2bt/DT9266XcHrx7Sy/IQJBVr+OcAtHoMwu/vV/WnC
	 t927pnc5WZ0Ojg+A2N/4hfgYpHK8wMALqkNNcRrJ3pA0U8G/vmJFhpCHcSIduPkInY
	 0qT6F7YjJsMreMA+bVquTsAKoFI0O2tAnyARGVvm6M5fKpOl+c/7/AWQBHbuFgZwFl
	 30dVj/DbqKdhF44pDo57h4mb+s3odHZ3f//7waepzYZ//TCeiKapYP4eg7tAUikP1v
	 jdaX6yOBZ13kqN3fmu65ENbuigmdENgoS4Aimqlx2jBgjZej8Cst/Tqi+cphcjUvem
	 aBP9xdOUslym35QGkg8tV15TUs+r+foFiiJeoxjMLOmh38WRjm6CJIqO+B+tzS+dSb
	 pzLN/SoEqZuijy1FFY7cNiJ8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1358540E00B8;
	Mon,  7 Dec 2026 19:04:15 +0000 (UTC)
Date: Mon, 7 Dec 2026 11:04:12 -0800
From: Borislav Petkov <bp@alien8.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	linux-pci@vger.kernel.org
Subject: Re: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17: error:
 implicit declaration of function 'pci_bus_assign_resources'; did you mean
 'pci_bus_claim_resources'?
Message-ID: <20261207190412.GEaxcDLNDmZzElB8H8@fat_crate.local>
References: <2b200af7-b981-1094-a518-454918d1973c@linux.intel.com>
 <20261207184446.GA1344347@bhelgaas>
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
Content-Disposition: inline
In-Reply-To: <20261207184446.GA1344347@bhelgaas>

On Mon, Dec 07, 2026 at 12:44:46PM -0600, Bjorn Helgaas wrote:
> I dropped the "PCI: Remove pci_bus_assign_resources()" so both
> branches should build and can be merged in either order, and we can
> remove pci_bus_assign_resources() in the next cycle.

If me dropping the EDAC patch simplifies handling, lemme know.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

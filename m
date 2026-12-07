Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.182.66.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612546;
	b=YGBws2mj7c2DwiIZBoit6IbjlCcGd4LBiFxhvrwW/j6N9fSR/YOZY0IgNCiVV+Swhk0l
	 7ycMpiQ2pklKt4vOZHnKom1OscG4bj94v/5Wc/PMrrydLqfFJiit4DAMD6MUQSunq3y4/
	 4S4ieGtBiHqn9HQjvj9KNTm8SkhT2FIsbRf/zv/dWi7llbibX1uL4pPuledgKEiYUo6Rn
	 1/3Abwc2+LLuAy1otMfoPXczlCrJEKG0NNcnMTBIFz4xFEQyZbS4pLd6ovF01qMXjURo6
	 BgSjjdG+ZyQySaA3Zl+2FzFboO+0ab+8Ge46c+WdM4EjL67EUkYGpL/IH76qpouIHsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612546;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spamd-Result;
	bh=j+jz0ALLipBsMmzCZ3xhHLpIjJ7J3MDrkj9KlEfnDVs=;
	b=fLLe5eFxz4NIyp0VYgNSRVZ48FtgcIosJuy9iVPtZ+xG9BU5nyrMpsrNv8M3E7pzQzZi
	 rlIDD8Q4/pBg6EvrdlpUj+nMye/WEMEUlYwIdLVmC79lUSQMWEuBIDocUcG6wIcUms9SY
	 efV9vPD7yIdm9fVncshNdDRSfl2pc8hUC/6vux5WuUtvsW0S6QkRg/AnQbodq4kUNXWuT
	 iV4I0U0xNgUtBVtyhICttClhaE4N01Xs5V1EtG6t1ktr+UBAUbyPBa0vwo2lnqArrrwBW
	 eNjhmxu2bjajm/2U7HV7cP00+z/1uf37ZhbvceTg09VobAkJINGAQmf3ry7HEX1hO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=MheSsjer;
	arc=none smtp.remote-ip=217.182.66.162
Received: from relay2.mymailcheap.com (relay2.mymailcheap.com [217.182.66.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B1C606A686
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 03:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B1C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=MheSsjer
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
	by relay2.mymailcheap.com (Postfix) with ESMTPS id B4E1C3E88E;
	Mon,  7 Dec 2026 03:02:17 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf2.mymailcheap.com (Postfix) with ESMTPSA id 99E9D40074;
	Mon,  7 Dec 2026 03:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1796612535; bh=j+jz0ALLipBsMmzCZ3xhHLpIjJ7J3MDrkj9KlEfnDVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MheSsjer7ITdujPpUf+CormevRJWE07HXQS40CIjMCSHZLUyLY1Vvjb8Fp1nYb6ay
	 bvZCPUIiHCdm4L/agiQEZ/Caqhjz/MAJJH0gmMk10WynjzBqvAaf/9/XXSVwbXvqE6
	 eR6+C83JmUR8wg5hxvjvxnER+sxN2N4B+BXdCXa0=
Received: from aosc-loongarch (unknown [113.200.174.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id 4C7D4E1E58;
	Mon, 07 Dec 2026 03:02:13 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: lkp@intel.com
Cc: chenhuacai@kernel.org,
	oe-kbuild-all@lists.linux.dev,
	shyliuli@aosc.io
Subject: Re: [linux-next:master 15599/16297]
Date: Mon,  7 Dec 2026 11:02:06 +0800
Message-ID: <20261207030206.10749-1-shyliuli@aosc.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206221541.0VvyNXoo-lkp@intel.com>
References: <20261206221541.0VvyNXoo-lkp@intel.com>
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
X-Rspamd-Queue-Id: 99E9D40074
X-Rspamd-Server: nf2.mymailcheap.com
X-Rspamd-Action: no action
X-Spamd-Result: default: False [1.20 / 10.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	R_SPF_ALLOW(-0.10)[+mx];
	MIME_GOOD(-0.10)[text/plain];
	LOCAL_OUTBOUND(0.00)[];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	ARC_NA(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	R_DKIM_ALIGNED(0.00)[strict];
	MIME_TRACE(0.00)[0:+];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[aosc.io:+];
	RCVD_TLS_ALL(0.00)[]

Hi,

This is not a new warning. The entire arch/loongarch/kernel/signal.c
has many similar pre-existing __user address space warnings,
so it would make more sense to clean them up all at once in a separate
patch rather than touching only this line.

Thanks,
Haoyu

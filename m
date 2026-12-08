Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743534;
	b=fZnKiiYC+cMr7PhLWMdCN+PMtr1Cbc4AD9AiTFV3xFVq6QYAIVrksDOciX9u2QFOUtsX
	 D64Y9D3nkLkHQVB8Rm6g8z+ujlsAXZeiENsVo9MFAEQWpc0TDrwr91qhIAPkLkr45tixu
	 dYjg3TmwkM7eSO/iI1HDn44UYME625AkFV26QELVUylm4ulIH17g3dIFUZ1ORyWElkNLH
	 7elJIvvkNZ+84VOjmsXWjFNmoNSstQRD4bu/BOF+4M43p14mP2n6+e64n+4uxMRzp/Xnt
	 wj+Pi3Xe/ApiRhD8678Fmh68cGUcv6msVRYMFaYbWer4WxFR38TAqxl8wf/GFARpa4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5kAk+zOC5dBC4k2HSIysUFsPQm3cAifbnLbAcCJldu0=;
	b=YB6Nm48J6ez4fqN1Yqbc3ZvjpVEbtx++nnOUOSeOY3Gm8tzwgTL9UgEITONQvIl/gRoj
	 5QwGUJaqxhvzlZlBmpYjtXrpemFE05pxXOtvoOYls+yEFGb8uvY56Nr1Yh7T0kSAdV1aD
	 sVPLDksnLizMB6WxWbn21iT5GZFG05vFcha4LRACt+BoHMUtgnT+NuKmg4DiYzYyfY4Vi
	 GvMcZ40wHivGwibTWSITnktB+mB2bAUxyFcxLoAJ7Zf0SPX83R0qvFG/bsYfJUjTD3yWt
	 PkxoXgVPlJsWQwxhcufTvF+PkcBOdL6XDKJLcYfwCMzXk9V76wBEhjVDDjYGJ4muu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="FIM3/gBL";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD5B606A32D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 15:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FIM3/gBL
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jkN871yfFzlfvpx;
	Tue,  8 Dec 2026 15:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796743524; x=1799335525; bh=5kAk+zOC5dBC4k2HSIysUFsP
	Qm3cAifbnLbAcCJldu0=; b=FIM3/gBLE3lieGQ9+uT/uPtXXNG0lQaTJwKzLQ3/
	cGHfHZkj7LwGoaCR4AmjsNtzr49Eg1P3nKX5FwOOgOhcW/en+ZkKDKfLSrL5sR1K
	KXE9c03bYFL0Qwgpv6eDFeZ1Ag6g7j/ueC0Vfx7x4MLK2WaQRYEg0/PKxJXuHxPe
	gjhCTUaNKY4norcf+xIqOUu3okQFu2Hitg72OmwE4OjqDYxTsksM2rHvaqfdcNeJ
	8mh735nbX/7AWYN7/3FjAshxw4Rt76eJe9Tipok+NC9vxcJJmB78AhR8A/NvIQZ3
	CnEnBh/Ax6AQLZbihuTZMD54UPELjC3Ptj4CRKjO+DKHfg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id lOmNSAeCQ0-c; Tue,  8 Dec 2026 15:25:24 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jkN832WKdzlfvpq;
	Tue,  8 Dec 2026 15:25:23 +0000 (UTC)
Message-ID: <c58e270f-7a47-41db-8a2d-c327298727a1@acm.org>
Date: Tue, 8 Dec 2026 07:25:19 -0800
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
Subject: Re: sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer
 entry defined twice
To: Geert Uytterhoeven <geert@linux-m68k.org>,
 kernel test robot <lkp@intel.com>
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>,
 oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>, Takashi Iwai <tiwai@suse.de>,
 Chris Li <sparse@chrisli.org>, linux-sparse@vger.kernel.org
References: <20261203094248.DcCJc6HG-lkp@intel.com>
 <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 1:57 AM, Geert Uytterhoeven wrote:
> On Thu, 3 Dec 2026 at 09:47, kernel test robot <lkp@intel.com> wrote:
>> sparse warnings: (new ones prefixed by >>)
>>>> sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer entry defined twice
>>     sound/soc/codecs/cs35l56.c:1021:10: sparse:   also defined here
>>
>> vim +1018 sound/soc/codecs/cs35l56.c
>>
>>    1013
>>    1014  static const struct cs35l56_cal_debugfs_fops cs35l56_cal_debugfs_fops = {
>>    1015          .calibrate = {
>>    1016                  .write = cs35l56_debugfs_calibrate_write,
>>    1017          },
>>> 1018          .cal_temperature = {
>>    1019                  .write = cs35l56_debugfs_cal_temperature_write,
>>    1020          },
>>    1021          .cal_data = {
>>    1022                  .read = cs35l56_debugfs_cal_data_read,
>>    1023                  .write = cs35l56_debugfs_cal_data_write,
>>    1024          },
>>    1025  };
>>    1026
> 
> Recently I've seen several report of this kind. All of them look bogus
> to me.
> 
> I tried to reproduce this one, but couldn't.
> My sparse is v0.6.5-rc1 (Ubuntu 24.04LTS), while the reproducer script
> says v0.6.5-rc1-94-g0d159c10.
> 
> Is this a sparse bug? Something else?
A regression in Sparse that got introduced while adding support for the
C23 features that are used by the Linux kernel. I'm working on a fix.

Thanks,

Bart.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575917;
	b=vlYyZRqh5QqRjEKmpmOanL3zo8wC1bvThzYDuI4am9DfVmixFmriG49k0bKgHGFnaYub
	 GxHMMlIEilK1r85yPd7vMpuFSvhFkLm8MjOteTJ3UW2wQj5I33er6H5uVw1ml3YDydXJN
	 fqyvL7VCbp6oxoScqNzoitMHWEyNDiEdbQLVifZLi8iYM6crfWM36JBXSe2ALwYvqbJjA
	 a2x6w0fOHcb4kTZOfaP1B/3mqwh5h26c5XaeQvAWUJrpS5R4X5DHx9T54oCQsbSJdZhxg
	 OFeFvz1EhiX5mqk9QoEhnqSZnwXeVHAqeNI1ELUZ3w/D1EbzsRDazNJdbgYH/s1jvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575917;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nywKTY8lxohrD1kklyZ1FU5JLsxHIUUjHjkKc3p8aPY=;
	b=wlpFfLX+hUzvY0XTb2Ccc71BbYGyAHV5qopdro0+dcXHtX5CpDs8Icsc0OcqG4CpBwcJ
	 E6rnpvdMMR3kHalkylyn3WOpaN8Ud/LLoPpg+HAs6bIwHRMaagI3hAUtGepZivxSc2yk8
	 cGYDo1hIAESQeERSHDdX59SkSwUJArycJ2DltMy+8ma0Pj7cCThgt4OyalzHiJje1neE7
	 KvSPu0gr2mqzIpZl2jvvbUbrwmuVXfIPZaJ1KlfTTaqUTrCzae4gMxWUeQE44rDuayPGk
	 rh50f6wk609J31fvzpHkxoaEWrRI9a2rfsfTOIixc9f8tuyoeMVXnKnQYvR5f3VALWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BJlxYvlo;
	arc=none smtp.remote-ip=95.215.58.38
Received: from mta1.migadu.com (out-38.mta1.migadu.com [95.215.58.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F32606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 16:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BJlxYvlo
X-Envelope-To: oe-kbuild-all@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=vZOqVVTO+m6+2/oahivxHlKC4sGn2K2ijSZ+aMIcu9A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796575913; v=1; x=1797180713;
 b=BJlxYvlogxhU4OWs1IZE/y+OFCsQJCqZB4tfGzuoi9zm/Z2wUbvXPpB9pmXKpc7+ccpgY66q
 7hvWi95NOLGu4mDKkkR+ipZvwVEUajOvhQMfeqmMMIe96YyO+taeC7jKjqLBulAKuZc4nRBEhj7
 fEBn13eQwQ7tzD+PBQ25KMDI=
X-Envelope-To: oe-kbuild-all@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id 1cbbfc4865d46ffd;
	Sun, 06 Dec 2026 16:51:53 +0000
X-Mizu-Trace-ID: 1cbbfc4865d46ffd
X-Migadu-Flow: FLOW_OUT
Message-ID: <5d664c95-115a-4bdc-8a9f-319993cae142@linux.dev>
Date: Sun, 6 Dec 2026 16:51:50 +0000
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
Subject: Re: [mkp-scsi:for-next 114/151] drivers/scsi/sd.c:838
 scsi_disk_release() warn: always true condition '(sdkp->index >= 0) =>
 (0-u32max >= 0)'
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 "Martin K. Petersen (Oracle)" <mkp@kernel.org>
References: <20261206100900.253Ph2Ed-lkp@intel.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261206100900.253Ph2Ed-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 11:29, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkp/scsi.git for-next
> head:   60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
> commit: 61c0f60eeec85d3466d1c27cea71dbcb44019313 [114/151] scsi: sd: support multipath disk
> config: xtensa-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206100900.253Ph2Ed-lkp@intel.com/config)
> compiler: xtensa-linux-gcc (GCC) 13.5.0
> smatch: v0.5.0-9187-g5189e3fb
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261206100900.253Ph2Ed-lkp@intel.com/
> 
> smatch warnings:
> drivers/scsi/sd.c:838 scsi_disk_release() warn: always true condition '(sdkp->index >= 0) => (0-u32max >= 0)'
> 
> vim +838 drivers/scsi/sd.c
> 
>     833	
>     834	static void scsi_disk_release(struct device *dev)
>     835	{
>     836		struct scsi_disk *sdkp = to_scsi_disk(dev);
>     837	
>   > 838		if (sdkp->index >= 0)
>     839			ida_free(&sd_index_ida, sdkp->index);

I'll deal with this.

John

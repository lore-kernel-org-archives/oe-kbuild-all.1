Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430204;
	b=kE72HofQJGWM4RkVLO/pkrA6zE8MQLEPKakwlFIJ+idMjzC7Y/b955200+Eh7JGrinhz
	 UJ1takh8VqcHkuaZpAEnqJax3C3XcyhBYTM+I4h2sgapORACN/OtPPrmUEDDen2G7Vdla
	 EMHxb18oRgc6v4ky7zXVqoRQbVqXqJN3X7aByJQsrxhVqjyt6zcwAMa+98oWFN6+uc1A9
	 07CUPzKl5rCyOUnvjriXr9icTqbyBzNSFa+9yqXj6uJrxVFyqBoG/PxZtKG8s14RP6K5W
	 rr53GRCpxOV6TdGg9LQzSCUNrKmoSYyOKyq3wPjN57/Rh9gxQOSmeORNEYmEKnJg6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fxoZBVni5NLyCCl3w/UFyXAV7F20xZ+m5CCp+MS1Hto=;
	b=onb+SEoSm45D9PjttVUJ9dGm+x9eELMsYdBeQDIX0+OWiGfjWzKpC/AWekhMOS2QyXep
	 IGFfJAjn2jcenSm9Lk9S1sTzJmRw9EvHftHUrLSu+oGldtxp2jkc/klDYaK+c1WwhJuVC
	 SiEdAQ971sMD8H0GUvR2wFk6GYnGdVJrx47OgScALZL4yn3Tt+cys65lyJtKFH6sXULmq
	 dYintndXt6CUrQ+AHo0rKURU/XQMbY9rcjzReqT9NXbyfNC/mQv3GA9ZcB1zoznZvy9Ou
	 rJeu8yv4ndRWPLC/oZa6EbN00F/H5foTvc6TIGHEisiz4FORTZW4JPVA9gMZA1kzbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vzy8D1mM;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882D8606A320
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 14:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vzy8D1mM
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1932860c88.1
        for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 06:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797430202; x=1798035002; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxoZBVni5NLyCCl3w/UFyXAV7F20xZ+m5CCp+MS1Hto=;
        b=Vzy8D1mM2cvjK4h1ayTEBd36AeMKxyTA5MpVkFCx5B4c76JobZnstxsUvpIAv29xii
         S6fRbs3Y4UAtfj2h8J8gUU9o4WykzAmW855SJSKMgvw5iHrcByfnGY0fWqkvuWeyO7xH
         QbxdtjVTkb+sXYNCwVj7TKmxL9Hasp3HXqQqhBfVMwICKmzVWXJ5VzrtTKrcIjeCWXVT
         EOLOsnWxMrSYBUDJsHukbrMVZjTRqRJdCc8yrtmqqu7EYBT0cb4MKwM3ylomisxgkwMu
         Pu0fgnh8glhiUycpf5zZxyz4LstMiuaSmmFN085iEvIHBQecZ3hG37GfT2NAJ5chZS9q
         m0eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430202; x=1798035002;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxoZBVni5NLyCCl3w/UFyXAV7F20xZ+m5CCp+MS1Hto=;
        b=kt6Ie61o22LvQRws51taHOfDAzMEstvaoff05HMMmDnZTo8n0SVXFkl7OVtQIys7CH
         jBRaNtmNNIEL5vwg7aTU4SbZonUs/f3XZCRboareB8T7D04NTcl9sKMO+E6JoZBwYZI3
         SJX1Gv0ltEQkvIl1VOfaq4qf+MrVlMNZ/rIBHAMTu9HV2yHCdkT43iXdyWGBqD+mffhy
         3S67EhJ5DJHmhAWYwZBPXAcq0hnpeRwQqWJZfIZed05MSU5/lQPccqZog6jb4bSXJz4Z
         MC7qxpxZYDgny+xnOI3gAqtEEvKUv8uRjf8qJLFgJmQXZtpixA0RlHqiN5veCjjUIxs5
         fBAQ==
X-Gm-Message-State: AB4q+uE/W0ZjfFgtfUQcOR9y5OrPZCcovVu6luNaE3nBm521ebe9d7wu
	FGZKIuPpoOBpS+SKmZjOQVlItHvRlm2YTNCW21Gt6JnSyanMawtUBid+1CIfCT7bQX8=
X-Gm-Gg: AZFdTZdgccx2Ltrz/YzxHoIQMI0xz6lTpo3dnYamAEgVcWA/nCxWgZYeAcaNxhVoXJd
	Xtl9ImHlDmqDtV340zNUjfJNd6CRX0HqqoTtDawMssoX+fMQFFxLpgQiMonC4wDiM6r5MA2cHsa
	VLFq9PZJHKx3wVDUWSATxAjKzVASsg+OPrdPdWvlFCMTf8vNonRhS+vIiA15R3yiOzBaIYO/baQ
	Md/aNwVTseoMC56Sxob9zt5BebZakLzxZUZ/rtGc6ycxYoqba3zYda2VF6GuPr/x0E+aRoUKc2C
	fE4M+H4mP25Vir3fP3emJtPWP2CslHqbL03T/KwvwEJM9ANSnGOZfOWTQGKoTS7K/MR1MO+yc9o
	g6GvlCIcJhO8maJT3piNVLhA0Ogd6vtFV/X6PM5lg0b18KQWlVey3ySVoNA57fJH96HdX7Unq80
	q1mHDHV2KESWU74KzS2skFmtqOQOrZ7oE7VF9qd9ltgQeP1Oj1fjBX3KagdMawafVY5ojwjZ9fJ
	bVQQm2GnCmFAWhBR3sjRkwxr1OunNtKIfB8R/JHz627ifW4xl/I+/kKZpKSFM447hsvCqaRtA+h
	SV7UzrG7H9wks4V3NsB66P9gnPo8O9x+wSWqMfU39ju0D7FJ6/ugcOAS3lcWouUpsq2G0fYrzHr
	PFZmiN8NCJSTunP+RufgCpm1vgiI2eXtYPAIxH1RcvX2fFVh+6ya61lJCS7U8rfcExXHpqA==
X-Received: by 2002:a05:701b:240e:b0:1b5:94b9:2c90 with SMTP id a92af1059eb24-1b8ee7af248mr2071649c88.27.1797430202300;
        Wed, 16 Dec 2026 06:10:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm10850209c88.6.2026.12.16.06.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:10:01 -0800 (PST)
Message-ID: <749267d3-e88e-424b-98c7-b62c130c58dd@kernel.dk>
Date: Wed, 16 Dec 2026 07:10:00 -0700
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
Subject: Re: [tty:tty-testing 66/71] drivers/tty/n_hdlc.c:544:21: error:
 'file' undeclared
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-serial@vger.kernel.org
References: <20261215145420.JNOhxbB4-lkp@intel.com>
 <2026121612-italics-colonial-8e39@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121612-italics-colonial-8e39@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 12:33 AM, Greg Kroah-Hartman wrote:
> On Tue, Dec 15, 2026 at 03:03:53PM +0100, kernel test robot wrote:
>> Hi Jens,
>>
>> FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.
>>
>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
>> head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
>> commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
>> config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
>> compiler: sparc64-linux-gcc (GCC) 8.5.0
>> smatch: v0.5.0-9187-g5189e3fb
>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)
>>
>> If you fix the issue in a separate patch/commit (i.e. not just a new version of
>> the same patch/commit), kindly add following tags
>> | Reported-by: kernel test robot <lkp@intel.com>
>> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/
>>
>> All errors (new ones prefixed by >>):
>>
>>    drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
>>>> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
>>       if (tty_hung_up_p(file)) {
>>                         ^~~~
>>    drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in
> 
> Yeah, this is a real breakage, let me go fix it up...

Where did the breakage come from? Just curious if it was my end, it was
all compiled and tested. But if it was from me, want to ensure I catch
it going forward. Or was it a merge time related thing?

-- 
Jens Axboe

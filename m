Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446782;
	b=BG0JhHsb+sjqxAjNplfzJKHWjhmGRoqcTEw3w9CjNFMyJ38ZYgKY3iyQioknnWJ0smq/
	 sFmSnhHJ1xeVH3IZ+JhjFObFdE8VqTC9zzgLKYLUhp5y8UPHLE1xFTO1SLbqyJqe1NfR5
	 DJqSQXcl4IMU2qklbZXUi9YoaLzgW9b8az0rve2WI22hvaz9mgLy8S4AFMzUBEXToEKeT
	 9DNjLcmv/iz2mt94CE/qKpmh5AmgNUkpbFxapEz5cdnKjGms5MoZsL7MkHnqPcj/8I6ae
	 oaEvtG5E1jdqoF9w7utPKaiBXpdVTzbCnVUUFaovE6oATId3DserdViL7dSfyI6DocA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sa64vvLK0D5AV8uHtyGpneWgtmkDSEtPxUpocjpbl5o=;
	b=ARtvaUXGjQIaKOtkzilIOsXt6q0l39tzJvfmpQgckO6jjrxEZA2Lmtdu/JiYjmjyVHNv
	 DKDkww9hbFCEK5VgoooZyqMfuyzU3f7WHXcpb0+HJBGDEpisFGDuM2M8MjeaL4mfx9EX3
	 ukRAZvks9/puypjEu3kl9G3/GH/8E6A7wXKRBxUWlKrxEQb2r6sozAX5oJoqIjKSqdylg
	 9DjQDG5t9nXH3hUbP0qNBpc/XY56o5lN+YbAMsj6DZLrkDCeEw1IRL9AtUJwyIL1trWRU
	 jUZWO0Mbm0W5dTrn6Y1i5qmaNHcbmFXY/QNWZuIAO3DlfnmmneVxL8MAn54GhNTPzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RKhyiE3n;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8CF606A321
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 18:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8CF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RKhyiE3n
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1676387a34.1
        for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 10:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797446780; x=1798051580; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sa64vvLK0D5AV8uHtyGpneWgtmkDSEtPxUpocjpbl5o=;
        b=RKhyiE3n44zaBiy5YsffsYHOvUWrnzlB535s62TJLLOBXQ8wppTQHoOeWEJfBXudfJ
         Jw4KDhJ8rDdwBaB2ZKC9UMr2ww8Dv2Zg8ZT2PZm4s1RhZAaxMAp3YuFTVKSrUMRm0FTu
         wsCvV9Ps7Q2lTti2i7wfF35Hm7xywzvvxNpSX8PpLamETmeLHWdgiZaBZS8fouOer8sf
         36MluqyAuBn2fkh96Vv7MTpk0enGLDiDXlKNtqr4kwpqYRQ5R3CZDuF0NLehLzLpknyO
         V4KQnPQpHEy8H5YtsQ9sTuWwHwSHaEuk2m4ep0/ZdB1wwjQp6rWoqgBrGRT2++YHSWyi
         7FjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446780; x=1798051580;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sa64vvLK0D5AV8uHtyGpneWgtmkDSEtPxUpocjpbl5o=;
        b=fZWzwYOREooj1zplKZyMslFxMhzH7f6BQNApgr+xGl+aSWJcBj03xAKXmoN0+9s4ap
         wPwHtPxoeR5RrQFw8lj9+fEkfcMDZYMJDJKVKPrLKsrWAK2aBop76lycT9wzxvTpaVn6
         nMRbt4YvntV6nciUrLlT875zVITwwEtBZQ45OvyVuY+d6MT9O2RPMrjbbV7zF8dw6Omw
         TKPL8btDeO/S8BSRnyAg3GfbENm61j9UWvlzU0b9O4zekeGJpSthTYr/TjLVvC5vwgXO
         SWdTTB/iH4sHBhDTZEo/tUMveS+80Ou3SzA9bszkWlWJCYNA3iBxFyERqKXxZM/LAemx
         fQDg==
X-Forwarded-Encrypted: i=1; AL+hErEaWtAh3I9Wzo4zxoTycNjpWC5dauGoMgrYYJsGY9Xa3OWV5joGzbdbMkpK8SJT3yBOzLWHBDcwjvPvEdoR@lists.linux.dev
X-Gm-Message-State: AB4q+uG2t1Y6ma0k99BC8MIvnKWSMMLjQS70FENbwyqP+wHaRmOfBekK
	v/Qlqf8L4meY8zgTOsbvCZ8PdzoXQl1zphfGfzA/c94tTDsnlgbN7wmUCtb+w6/hR9g=
X-Gm-Gg: AZFdTZdC55CaKPyV8eBv4yo81l27bSo+WAmN9oAO2/2dXKy6/c9IBEvsT/qAOXF+u8+
	SHPhYp+zn7qrx8T9z4n5ZFXeih9GidI1YfjGVHo/4uUdQvdBdiIM+D8kNBBVuI+jmLnvsxR7T64
	4z4O0ssqEs+/ZF55VYVha+HBCcgy/tsBCr5hX2gAsy/gt+Z9btPgFXGV05mvdb97KIQ93W3X9r7
	IrETP0IQqJewMJRh6oRMSnSTiQG4ctnRAtr0LzX0n+aXbajEXisqW2MBXrMRSdWR+gxgym0pcOP
	IVhpFkdynffRkua/fWF2w5P39RdNJXqpQHO6ewB4x1kj0zvDrguUNxPILttitTMBv7AVfFfqDhX
	vkhAotqgFYKSjXfm5lWp/zBXF+QL5rZAqnE4wpCx2L2CuMcxNzb5rdtkK0S8xeWK4wk9GwXrpjp
	LSQOuPKF4fc1xSi0fVLMnwQQX7PU2XvayZBl7pzmppyZZSCZF0/3WWDBQ3+gfdSdmPhCOyZNjev
	GGl0Ekmfw/w6zmxxO/OM1/z9CxwW8aam9E4K5awEmcMQl9ocn7dxxnwIUKNE21jcn/baEEvpAlL
	7KE4n0Qgp7agDmFRd9qNMgth2vs9nG0ZyrNVNmPZ2TT+0usoX055cwb0BDqDSPbrmcUtK+5RKId
	Owxd/tkQ+nUavKTa99IiqAhzJ+eIxmp6GkZHqzPRX7wt4/293Cfl+u/5iQzqQti14v9SH
X-Received: by 2002:a05:6820:8949:10b0:71b:b214:e09a with SMTP id 006d021491bc7-71ff4d7d8a1mr1948194eaf.61.1797446780356;
        Wed, 16 Dec 2026 10:46:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm5759040eaf.12.2026.12.16.10.46.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:46:19 -0800 (PST)
Message-ID: <2112c537-ed64-4aa0-b93e-bbaad7969c8c@kernel.dk>
Date: Wed, 16 Dec 2026 11:46:18 -0700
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
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
 linux-serial@vger.kernel.org
References: <20261215145420.JNOhxbB4-lkp@intel.com>
 <2026121612-italics-colonial-8e39@gregkh>
 <749267d3-e88e-424b-98c7-b62c130c58dd@kernel.dk>
 <2026121602-snowbird-chunk-35cb@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121602-snowbird-chunk-35cb@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 7:33 AM, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 07:10:00AM -0700, Jens Axboe wrote:
>> On 12/16/26 12:33 AM, Greg Kroah-Hartman wrote:
>>> On Tue, Dec 15, 2026 at 03:03:53PM +0100, kernel test robot wrote:
>>>> Hi Jens,
>>>>
>>>> FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.
>>>>
>>>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
>>>> head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
>>>> commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
>>>> config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
>>>> compiler: sparc64-linux-gcc (GCC) 8.5.0
>>>> smatch: v0.5.0-9187-g5189e3fb
>>>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)
>>>>
>>>> If you fix the issue in a separate patch/commit (i.e. not just a new version of
>>>> the same patch/commit), kindly add following tags
>>>> | Reported-by: kernel test robot <lkp@intel.com>
>>>> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/
>>>>
>>>> All errors (new ones prefixed by >>):
>>>>
>>>>    drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
>>>>>> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
>>>>       if (tty_hung_up_p(file)) {
>>>>                         ^~~~
>>>>    drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in
>>>
>>> Yeah, this is a real breakage, let me go fix it up...
>>
>> Where did the breakage come from? Just curious if it was my end, it was
>> all compiled and tested. But if it was from me, want to ensure I catch
>> it going forward. Or was it a merge time related thing?
> 
> Maybe?  I don't know, there's been lots of changes in the tty tree
> recently.  I just merged the one line fix in with your patch, not a
> problem.

Sounds good, thanks.

-- 
Jens Axboe


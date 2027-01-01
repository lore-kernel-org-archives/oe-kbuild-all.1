Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795620;
	b=4X7oXfGGmFYJb7hIV58B9rnnNb2k9bBtwnAnbhzl9ypUe1kXzkxTCrKeS1rawYT05rBv
	 KEoyPig1VaYmdybvM0XkuS/sc1lei0Vw9ZO0hEaPbG1QALLvvPRnumveVqtGbw2yIj0x+
	 Fs81TMGkZSCYJkFuPRyPJeJYfDlq9iWGhfuOGW5eQUOiYFRdNS2/6dn4haIocwt5nZ30v
	 Mz5X7ic4cjrvIrnKKmsE3OaqSZyeaeP+LNdm25D/YojgFRsgYxnPptW5+mQonRKYXBz1f
	 v8mlj0MavY+zQrDWSxJjctpO8GQH7aSmJbTFb5qp6Mha4+8qQHg+UfVDRPyyzsCasBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qAPDVhd3jmRb1WcvK+UHcVancHT5MXWuCr8yNKQg/UQ=;
	b=m8EMWkzAc9ySP3L8yFRKNOvO9s1cfhMMYqLMBKjUHPMI09qngtSh2lIWgi5C9pMDPds4
	 RB+iPUALjF2DRf/6JDTKMVvoEbrNJcDblGfJBPX5udBouDfy/QYIsfVLj9aBqgAKgAR8g
	 ZFK+CcYsemswiVjRYeLmKZUK8qJLEJkUS/lF/drphgIBtRkhpLCrlWmQDaQfeIXCaOzQe
	 V05ls++kg2wds4EonLLj+qS6qax7ZZ47JRFIK3ALLp8v/YkkUVq5Kdqal61Y6Iy2eYDtR
	 U9uhYBTKxFEQd7Amt1h/tf4hsG2h08GuTp9Z44MfeYaTWZgiZsiecE9ekESKaCl8shw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Oek/RrDA";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B67A606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B67A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Oek/RrDA
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso60836565e9.0
        for <oe-kbuild-all@lists.linux.dev>; Fri, 01 Jan 2027 01:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798795619; x=1799400419; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAPDVhd3jmRb1WcvK+UHcVancHT5MXWuCr8yNKQg/UQ=;
        b=Oek/RrDA9cOpWez2KgpQlSAxFSsoN1DM8vU4mvdeimcX/IrZBObvpT2Tfb3F/Eqk2x
         l3gRnJSUGdr6KD2rSQ93aKU1iRk5OrAhKwjy4deyNwnks+EXKMRCkNkMSHTCaPwVN7Tr
         vAkFgqkqKTRvhcC5t9oRUbLXDbe/0Jj8RK0QL0GDi6ZODE+p6xF/A/XiXIm5GPZr1CKV
         B84vttQp8sv51qb052v98FknRPqcbbiCPQJS8xB+aTwK7M2ZVOUs7J9C5D5257oROalZ
         iSfC2J2WzIsR5jJDQRQMZQ90voxUsgRT3ocKaGGW9Vehg887R0M6/OYFUbSON1sO8K1O
         Yfyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795619; x=1799400419;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAPDVhd3jmRb1WcvK+UHcVancHT5MXWuCr8yNKQg/UQ=;
        b=Oc+I9dFyzZVOfipcVEulsHDOHgL7qV9spbd+KXray08rLooQSHA7SBgXVqSSLBX2qC
         uzrPvGsrjvAArz5dOyHshABchYuIKt3hMPC6fj8skU7uAPow93JU7sAOY8SBm9M8gp9/
         N0b+Sz1L8S/LdwfWF6VmkU8aOtrg6xjZqXgU9A6QU7tDTN4HrcxlV4pmHpNNK+AOWyhA
         3I0AyS68n8AfzQ5bwT5m59gtw0B9LgkvOG/PEnvAJqp9dc22zvMp1z2/orFGhHiB4rgs
         +VXQ2OG+j9lTEnbwo1YQe/8CZDUPAbCuSUbth6nWpeCGIcAjPFn4E8eJECDkWeWcHGnI
         spkg==
X-Gm-Message-State: AB4q+uHApzDbgcm+54hY28rQ0DfBe/+RY3Wou9k8oYOzCP9fJUjXnBvQ
	FivK9yNILpfmUirysGAMnrFBY45WjyR3bVkRBD0HpwAhRsgJYMjPtkH2CikQts+RuJE=
X-Gm-Gg: AZFdTZcAwmhrncHzwsjy/CJpCicJWcSzCg3X46ekGLuZ4/X9fiXt/DPyjMzn5gVghmp
	cWxfs+WQU3FLg/YA74hpvKPoX6BPUQ1KALZ3D37rbiMutS3a3tUK/374+hfftTLyjRTX3WVX9Hc
	dB6pHXMRxFjt1llYTlEcRMtephAmcipRrH7DejvLBrQf6PjbAal3rCJk64tLJIiYkMx48yzHQmO
	Li9xYYdJNXBeuQtyjXdIqQqLEnpCgWY/zK3ggsiwKT8VF/SmK0sGkcCeXQurkhoV1Q/ZIO3X8z5
	t4KvIV/VnIW8QU5UfIfZXMAxxmsAGPzkrO9jRrktxvaafntmEL0DULFSgCO8ThV8IZDAk6ppKnV
	BVzEIVp7xVwyDUAta6i8jT5LKUwx/xFXz26Onp8NrPRie62O8N0PP8/Aarj9zp/RkWbo/R7ziyC
	K2pMM9E3KCKr52s/YIkXZ69MJUcwHLMD9fP2iq3is2nEs54EFe8wEPR1EeaXfAHJIKcRt1pbraM
	R8mv91Pjrn8xdjA2i5SlX311sTLRipbN2bXxO3T1xRVPCIGHDEVVwTYaZ8ScrzkAP1TZLJsCLnt
	Kit9Dex07xUO37KfjfgyAImafzv8eO5pezzxR/C0P78plA7KCldXEu9j2Gq1p7hXY9FVBjDYqyj
	YGo8R
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr422342705e9.0.1798795618884;
        Fri, 01 Jan 2027 01:26:58 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm1007923715e9.12.2027.01.01.01.26.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 01:26:58 -0800 (PST)
Message-ID: <267ed0b7-9c58-4d74-a3e1-b613f89bffa1@clyso.com>
Date: Fri, 1 Jan 2027 10:26:53 +0100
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
Subject: Re: [ceph-client:testing 33/68] fs/ceph/mds_client.c:4629:1-20:
 __session_open_expected() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
To: kernel test robot <lkp@intel.com>,
 Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org
References: <20270101095322.URDu3p1m-lkp@intel.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101095322.URDu3p1m-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 1/1/27 10:02 AM, kernel test robot wrote:
> tree:   https://github.com/ceph/ceph-client.git testing
> head:   127058de295206664fadfb9e80398bc4975ac0f5
> commit: 72908c34c468a9ee51e2b9186254c6b8399967a8 [33/68] ceph: ignore stale OPEN replies
> config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101095322.URDu3p1m-lkp@intel.com/config)
> compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101095322.URDu3p1m-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
>     fs/ceph/mds_client.c:1107:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>>> fs/ceph/mds_client.c:4629:1-20: __session_open_expected() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>     fs/ceph/mds_client.c:1124:1-20: ceph_mdsc_session_alive() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>>> fs/ceph/mds_client.c:4628:1-20: __session_open_expected() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex)
>     fs/ceph/mds_client.c:6585:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>     fs/ceph/mds_client.c:1949:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)
> 
> vim +4629 fs/ceph/mds_client.c
> 
>    4619	
>    4620	/*
>    4621	 * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
>    4622	 * expected, i.e. the session is registered and opening, reconnecting or
>    4623	 * closing.
>    4624	 */
>    4625	static bool __session_open_expected(struct ceph_mds_client *mdsc,
>    4626					    struct ceph_mds_session *s)
>    4627	{
>> 4628		lockdep_assert_held(&s->s_mutex);
>> 4629		lockdep_assert_held(&mdsc->mutex);
>    4630	
>    4631		return (s->s_state == CEPH_MDS_SESSION_OPENING ||
>    4632			s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
>    4633			s->s_state == CEPH_MDS_SESSION_CLOSING) &&
>    4634		       !__verify_registered_session(mdsc, s);
>    4635	}
>    4636	
> 

Hi,

Thanks for the report.  I have fixed this in the testing branch.

Thanks,
Xiubo

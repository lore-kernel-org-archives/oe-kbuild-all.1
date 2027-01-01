Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795609;
	b=jC7oIAiok+Xg42ZOjZd71FFVhndBs8I64fHmZeguvF3u/KmLd3X1jPOH7j1f9Swe3wzV
	 ik3CyoXlv3vSFsomjPRR1OnPeOXnHk2mCImK6qHAKcaDtbLPJhyB4htd4VmoNV+C/nXNL
	 eq1X4YCJFrb5FqTw2mX75PZbTvJqKbtguoTsySKaYXpjivQWbutxBdffARf4XZOkcAccJ
	 Eg7z0Q2xlk1WDFr1foedOR1JUo5+HE/7CSbdWoq+yBedyo8ZdpseAZwA9o/B3WsPMQTsM
	 ZSIghYibstWwtj0dAvNj3dja45N6c+7gosRVGHQqYHU29Y23JdBbNvEfVyZUq779MRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VGO9EYVlhR+LrrT1OR9ktIFwzhS/wvWHBUFaLgDdNkg=;
	b=JxSBjQimcmEjFNn+98qm98SFTGba56CV6/d9TccR4M2fAQZHjJXm0hWAVB0FaSdZB5lS
	 4/e3SPcaqYuZzWVaGA8/0G7Uc9QrVW46U6WETqTUrnW79Yw6A9+K25cRl8b8Yhz5ENZAJ
	 SpJME1zoAZ/e6yWRoHIeoFJ+avp9FkVH3+lyFaiemsvJZp7FV0GaAb1OEIwfqE0q1vsf2
	 VjQ4GfPgZJ/XFxI69321fkG31UUtuIme+LRthw6fbfmOWYzHI6Xern4tFrxK67HiGq6OL
	 /8CsC734wChsZ5/3YehZYaAzuQQLyFdrybeEBcdc7PAa7deVml7phw57fbwiILI2RSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oVPtBzR2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354D2606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 09:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oVPtBzR2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5291144f8f.2
        for <oe-kbuild-all@lists.linux.dev>; Fri, 01 Jan 2027 01:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798795606; x=1799400406; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGO9EYVlhR+LrrT1OR9ktIFwzhS/wvWHBUFaLgDdNkg=;
        b=oVPtBzR2Ia4xvQiW8mIS2A9aJWxWsHqDIkm3WGIUFseTndR+WVz5JFARNKN77JD7yG
         6IJ6xHfH8daQP0RE0diVLGKdAep1M/dcm8rN+382mZ3JmRwZzhArYXqqRjOgOrYyIRD9
         orCLnCCf3UmjQpDNSMm47YV/6IYvpseEsRp6zYnHwkBV9GHTVYO6HZ9sDuDXPLq9c0gX
         vY/y0MsYkeULcMBqYIbE8qJoI17Jc89huMXO1UlHNCHfp9f5boYcSiTEhc9gGDT5e/60
         SkA5qX4rKRq3k/7QD2UoCr84yqZl0y5QDiI2z/Ut0htRFvG1t1zAKIN9L4NKgTNs0Qwh
         vTJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795606; x=1799400406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGO9EYVlhR+LrrT1OR9ktIFwzhS/wvWHBUFaLgDdNkg=;
        b=AAzi9s6vWxS97PhenPvVZpe36Mny2t7AEz3Y7XWC9Q7jhQsvJhadDJl5U5NqT5mET0
         kOUPfl6UT07VON8F5E+DFpm5KGCYsfomChAHebBh3cX0hN0EGEBWGUCTcviTQaW9rV3A
         Nd3JhkV/4+FwMyOlFIo4Xh0bnp0HxvhtiOZthPY1rL7haVOSlyN/jczTlh3oJuvDgDWu
         8kOFtsZlhC4i6vG3Xuu/wgE+fT8FC08I6Xzn6QCK/meckldHmbKqyBQNSUkWH3NexZrr
         MtTbufazX9ZUBcFWnQxcp5iyUEtVvgc7VHOygqrPqstbODD81GJguBpBz22QJcawEuax
         KR/w==
X-Gm-Message-State: AB4q+uHai9CEB1z264sArBGgERlj2azBSyb/+n10wGLZbdkm2xk18g07
	NmsU55r2YaGsISEEUubgo8uZB487OMHc2VZtp8up/rxFGfgPzYLuqpiSclVjE4bs9HM=
X-Gm-Gg: AZFdTZc61b/cWAIajpbeJRkV6T8Y4h0G2GUZ/sgwuzo828B6SK6jO9dTLWLEmYfFXS+
	n3TfQK/4NVySwGYOZdsFUmhsfijQ6lhE59Uyb+s2JlfZmYnexCS3Lkudn+5EuJhycn+mV+657Jn
	GhpHqYpTUlINSqOyLIbA6gs1KSLtMySSxx+jTpkKOlLYPzMrhhsl7ej1uPZX6vH8qfXL2oz+ztd
	56MWm7XQWzq7kHEx59CkhhDYhGlAIBrdshZGnIl1O5mrLSG0QAkawdgrALwLdHEcwOS7CE46pHn
	WpkG1pkHsKiwObRIASLZwA8XGuVSGtW4KTmebTEiS186vUgw0/i8MqETNYvP3R2FtIflREfD6oz
	grfL6Q3WfkvpnJSBiZn70DiFxaUrJOwwJmOWgT9WDZxE8ob5TGcTfX9iWyaBrHUhLoDxIUCC4Dk
	Nijk454Z31+7wMPE7BpsXFplwx/A7CS8NrwnOi5tgGG7FTZ+cgyYyINWclZ7qVkpgQI3bNeX4K5
	zk2u76FoyLzVrlFMtmFd+PNLpClANoOI3kTOvxp7N9Ysev/zaLanpsakqqfmiIwfIcrlJ2HqJBu
	kiO7bwfr7alp7UTGbjOcASvQ3R+Th2jvKtVXERU0nt+gPQbv8EhkWp6JpHWHfH7QkKfjK0DSRYv
	2gpbslr6HzbmHtsqn5iL/QdeSNQ==
X-Received: by 2002:a05:6000:1865:b0:4f1:558a:6508 with SMTP id ffacd0b85a97d-4f178b29b64mr15904989f8f.0.1798795606436;
        Fri, 01 Jan 2027 01:26:46 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f18da294b6sm197265f8f.49.2027.01.01.01.26.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 01:26:46 -0800 (PST)
Message-ID: <f2af1b51-d36d-4a71-83b0-35f6c463d55f@clyso.com>
Date: Fri, 1 Jan 2027 10:26:40 +0100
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
Subject: Re: [ceph-client:testing 7/68] fs/ceph/mds_client.c:1096:1-20:
 __verify_registered_session() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
To: kernel test robot <lkp@intel.com>,
 Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org
References: <20270101083452.2VCrWVMJ-lkp@intel.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101083452.2VCrWVMJ-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 1/1/27 8:37 AM, kernel test robot wrote:
> tree:   https://github.com/ceph/ceph-client.git testing
> head:   127058de295206664fadfb9e80398bc4975ac0f5
> commit: 5ea2c768b117b81a47561acbd7114ff1a9301238 [7/68] ceph: assert mdsc->mutex in __verify_registered_session()
> config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101083452.2VCrWVMJ-lkp@intel.com/config)
> compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101083452.2VCrWVMJ-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
>>> fs/ceph/mds_client.c:1096:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>     fs/ceph/mds_client.c:6495:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>     fs/ceph/mds_client.c:1909:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)
> 
> vim +1096 fs/ceph/mds_client.c
> 
>    1092	
>    1093	static int __verify_registered_session(struct ceph_mds_client *mdsc,
>    1094					       struct ceph_mds_session *s)
>    1095	{
>> 1096		lockdep_assert_held(&mdsc->mutex);
>    1097	
>    1098		if (s->s_mds >= mdsc->max_sessions ||
>    1099		    mdsc->sessions[s->s_mds] != s)
>    1100			return -ENOENT;
>    1101		return 0;
>    1102	}
>    1103	
> 


Hi,

Thanks for the report.  I have fixed this in the testing branch.

Thanks,
Xiubo

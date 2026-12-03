Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289714;
	b=h5UkU6jdEsajjCG7cIeGJuEo/vA9sae5TBgQ8AVcBV5FjBxoHT+yhM8dZc37C/LGN1Jz
	 8ywE/pmDoyPaiIk+ULN6QgUvY8ZL6+JJB26gz+FRKEHSKj8mcRCzISHmTslP6ktlvGjkq
	 LfEt2oyO65MPtiRrxpNx9OjH7j1iNQjftL17++t7T26QoFLUzS4AA95nl5cGeNSD99og+
	 xIOa/w7e6OVuVvL2srAvye8Os2Q6doMZ+QiYKjZRxl8OyVWNDW4+z0/dDMT5ZgOSW/h4r
	 hgXLZlj1N5VdmnTfHn6+5tHkj/b195vnHD2tDaGrIByDO1o7C2L+2cldxMezi/ereDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vvQmvYqRHPa51avgVxRhW5KZPQO0CwUesAnzEOpcFus=;
	b=pvabe+rVtykRIboyHO5wxGNwl9dygFMOA8L3yRbqH8lMRnAFS2vn2zWf4PLdr/762tVk
	 pDX1MfPcbNYdqGkJwIguYWoBVnP8ALeuprCezrgbWBIm9pL0t1WO/FYPq9l5U1Dxbw+dU
	 CHV5dXx6Y1eH6m6HajpDsVcnWEzwjGg0IQIdJ/Z13wAljssIRzVGH1UnRPQZqDur4uXYS
	 osnDVy0yN2iCymYaZy69RHLTZf7JMdMN+g8v+NiUKUYri2yBYYuJbO8vafS1F/1R5fYgJ
	 K+Xk5jFy6ZJOYIkGP4WUfKI/exRMD/jlFJTBw/urGt4jcdxNKSBkX1SbApqyOaLuoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oHIkblhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BTpxg9cT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C086B606A333
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 09:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C086B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oHIkblhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BTpxg9cT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jvUr4058561
	for <oe-kbuild-all@lists.linux.dev>; Thu, 3 Dec 2026 09:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vvQmvYqRHPa51avgVxRhW5KZPQO0CwUesAnzEOpcFus=; b=oHIkblhnTsvLDEKN
	HX9BN1yiPjNXjl+Apg7GRH33W1TFWKv737pXCNLxvIxCTs3oyBXfDuXu1hnaPSBn
	5bYJdgdDhN42wTd2vS75SyTlMOMtxm05arLB02+3iCOYisFY7tu5gWNvozBSSFS4
	MgTww3tqmQpm4era9NnxJi2cXAcSAPhjsT8/HtMt59k/N3051aJeSfqV44ooT4TT
	nuVMCVobweF6ffjawjou1w5vumEUlcKbZk6w/49BncQts1V1KqC1RycOrbRs2am6
	U4vrb2DXocxpcK/CsSW2WQL2EJBYb7/N8Q0nEdx2W9rJ+5B9cODzTNVCaa/21pqf
	/L0iaA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgtf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <oe-kbuild-all@lists.linux.dev>; Thu, 03 Dec 2026 09:21:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f19a986336so3841215ad.2
        for <oe-kbuild-all@lists.linux.dev>; Thu, 03 Dec 2026 01:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796289712; x=1796894512; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vvQmvYqRHPa51avgVxRhW5KZPQO0CwUesAnzEOpcFus=;
        b=BTpxg9cTley0j5OwbO4bVbhZ7yIgtmZZ+9tKqI7+D70/cQdwkS9FuCNxVtRgKlhzDj
         wLPM8mFQembsukvMutG5veJR2yKzrrDNXOud2r+uNvTCViTnkVgRI4OTMooRuJImWTvP
         iSLNSwE2l6Wr0iCinbqAr4RIgtYwU6uM8F1eabpljn6ExnOgTJ1Bg5B4OVRlwDOoDhMR
         PTfaDyWTHrL/Al1on3A2AJyyXfwNE2ZibOUmNsrwfxouhCStLJ4zqkpKKblVkcGzlVU8
         4DueDNe1YnpvGZi8cGCRvIxmmMDf0ZRWS2oUPJagCCEpSe2NQIbyNHHyNtUd6IAfCH+Q
         nvdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289712; x=1796894512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvQmvYqRHPa51avgVxRhW5KZPQO0CwUesAnzEOpcFus=;
        b=HlBhTT+OqJrtN+d1mFO0E1rzEFuJLQjGT4sda1SBisLyhT0aHAEdoWkbiOwZcMS2Fj
         T+DIic1fxTeF54yLc5AaJEnwwSYex1rZcnRYb3hoelIgpLSY/hCHV+juj0ZcFBXg2feZ
         V9WZFBPDLAkPNCcO0Z+1+mqwdxlNhsNoP3Vhdowq3r3dEV5gXr2gzx+1FVJ6GLDnpx0N
         08dicqmGd0mhWYbD7FsJiKYUhAdf4fJIGOnPsfG+FAxJ2lW2adt854Cxxsy6KQMjQ0ay
         ND4FrjstgWnqbRm3DJ9thw+s0Yqbluy+RpDWn9HPMhBeaFJBZ/phP+HhFSyOhwLvjWul
         4z1Q==
X-Gm-Message-State: APuU4Z+qXL/cXAN0aTVrPh1FsJiCZBv0jXAATQ52TKvWjJ+AKjGOgQ1V
	JXf8DyflgQlq0By3HmRW5IGqvmFaaIzPWVLdu9UAJ2KYZBLPeAV6vEHEpR189u4TK89oTfCu8ql
	665jTlQdQtj7ijZWLO8+arHG+tM7lUYaAeV7kYc3cVlmHG1ZrtZzdLx3eiF4PbObjZ1+4
X-Gm-Gg: AZFdTZfAgeutBI4xVbbC0c1uj0ZgPhEckeppM9Rg+zxZNPRLbdJZfi6S8ora2TI0Y1k
	JuHpiBRIqG9QPFgvYsXi+OU8J3sjRTqvltXneMgiWJnxVPw2uj/m/CIR6w3fQyGknxXo4BTtnhO
	prln9OBs0DaUpd1jqrgenrFp+8LlFwAnaI1mJrs3poG8x5gMKaEU9wgX9jbdBKgENQCJlangZbO
	A1by/MyNc589eGjz/gILqtmgkfWvrK6aejp502IdnZl4r5Z2X3Ix33y4O0pCppXHV1SoEm5vH6V
	MCk1NaYod897SEjGlGrv1CMaVNbV2LrH0RIZ583v0A6m7weKqxvzm9GnzIsTrdFdv7Ot2pCcgAa
	oEkEFZJDiSJ5CoB6POjkeZ1Dt8q4ijHSWpHZORejRMSoKcROhsTwT5/ruvsdeUrhmOuyl/KwnqW
	BAoli0Bk2NL+asRX7UvPtVyIlIUmsBG/O/gwXFbon1gwc=
X-Received: by 2002:a17:903:3890:b0:2f0:60c4:9d12 with SMTP id d9443c01a7336-2f060c4a5d7mr441118695ad.17.1796289711534;
        Thu, 03 Dec 2026 01:21:51 -0800 (PST)
X-Received: by 2002:a17:903:3890:b0:2f0:60c4:9d12 with SMTP id d9443c01a7336-2f060c4a5d7mr441118135ad.17.1796289710168;
        Thu, 03 Dec 2026 01:21:50 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm209133075ad.34.2026.12.03.01.21.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:21:49 -0800 (PST)
Message-ID: <be8c015c-87d2-4a22-be36-2efeba2dfceb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 17:21:45 +0800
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
Subject: Re: [linux-next:master 9454/14229]
 kernel/sched/cpufreq_schedutil.c:732:31: sparse: sparse: Initializer entry
 defined twice
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, "Rafael J. Wysocki" <rjw@rjwysocki.net>,
        Christian Loehle <christian.loehle@arm.com>,
        linux-sparse@vger.kernel.org, sparse@chrisli.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203091753.WpTaK2OO-lkp@intel.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203091753.WpTaK2OO-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfX8Fy2o+YDkzYe
 yLTp4fgAdthVcCpPsocdrTFJbrnXyxE4oGeXM1JXGbk21j59fyiN9cFJSA+eYhy3b02Z3FdLxRJ
 Z82K0qdG1LcgSEgWOAlR+L+KAIkKdlS79eRg25RrwKvu4IgiUl7e+4BG8nnHL3PtaC3wNgkzV9h
 hpFEiPEZ9DrP0dcWKQtg3XzNfYR2AmYZnkQcFv9o9xgxZ/8t+fhvlelPSqqvce8NxkwGZ1WJ09m
 7x3KK1DG4Bi7MIWbQv5r5Iu8sMaDpDkQw237q1MbeijK4/o0f6FYPLxFs3GqgoJAA/0hHNZcRL0
 UWXSIonn9IIzpg+Z6Pjhu5tI2iyd73GMC/5qaWOcw65T6f4/giEbECFMXL5ILA/snDMlMH/P8N0
 ldhRQ8VnqlTXOmnZxSI/Ksbvx4Mwbl/gq+2V9OIx64km+20LJ75nyP5SYZP7Bc6aU3nkI+2h4xb
 wwf/ZFXq/1nFp/aLg5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfXxI7vHJSDrQOI
 VEcHmwjdw0qA15+6M5RYfXwjfEFHjzPerE2N3/fxGAQyGA4u7KWmP9J77miqMLVWi1tYyixslDz
 eRF7mXhJyFIKxbv/K+A1DCGqy0+SLG0=
X-Proofpoint-GUID: _angSYv4sdVI467IiqjLB3JLltcUO_-g
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1134b0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=i3X5FwGiAAAA:8 a=QyXUC8HyAAAA:8 a=BhQHXSa7WHs8ePMAHWgA:9
 a=By2SooBdsQjfAmyU:21 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=mmqRlSCDY2ywfjPLJ4af:22
X-Proofpoint-ORIG-GUID: _angSYv4sdVI467IiqjLB3JLltcUO_-g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030037

On 12/3/2026 4:25 PM, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> head:   799dd936553182df5770dde7f38d94c8337df75a
> commit: 4de12ac8db74c2d0a3d519b9f8bcb1a0c9d0af26 [9454/14229] cpufreq: schedutil: Run irq_work in hardirq context on PREEMPT_RT
> config: i386-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203091753.WpTaK2OO-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203091753.WpTaK2OO-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203091753.WpTaK2OO-lkp@intel.com/


Ccing Chris and linux-sparse@vger.kernel.org

This is a pre-existing sparse false positive in
__IRQ_WORK_INIT(), not something introduced by this patch.

With the same sparse(v0.6.5-rc1-94-g0d159c10), config and W=1, the
parent commit already reports the identical warning, just at the header:

   ./include/linux/irq_work.h:34:17: sparse: warning: Initializer entry
defined twice

which is init_irq_work() expanding the same __IRQ_WORK_INIT() macro. The
patch replaces init_irq_work() with IRQ_WORK_INIT_HARD(), so the warning
moves to the call site. Apart from that, the sparse output for
kernel/sched/build_utility.c is identical before and after the patch.

Every IRQ_WORK_INIT*() user warns the same way under W=1, e.g.:

   kernel/irq_work.c:46:9: sparse: warning: Initializer entry defined twice
   kernel/task_work.c:20:9: sparse: warning: Initializer entry defined twice
   kernel/rcu/srcutree.c:267:35: sparse: warning: Initializer entry 
defined twice


> 
> sparse warnings: (new ones prefixed by >>)
>     kernel/sched/topology.c:463:13: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct perf_domain *[assigned] tmp @@     got struct perf_domain [noderef] __rcu *pd @@
>     kernel/sched/topology.c:463:13: sparse:     expected struct perf_domain *[assigned] tmp
>     kernel/sched/topology.c:463:13: sparse:     got struct perf_domain [noderef] __rcu *pd
>     kernel/sched/topology.c:484:19: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct perf_domain *[assigned] pd @@     got struct perf_domain [noderef] __rcu *pd @@
>     kernel/sched/topology.c:484:19: sparse:     expected struct perf_domain *[assigned] pd
>     kernel/sched/topology.c:484:19: sparse:     got struct perf_domain [noderef] __rcu *pd
>     kernel/sched/topology.c:668:49: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain *parent @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:668:49: sparse:     expected struct sched_domain *parent
>     kernel/sched/topology.c:668:49: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:767:50: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain *parent @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:767:50: sparse:     expected struct sched_domain *parent
>     kernel/sched/topology.c:767:50: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:789:55: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain [noderef] __rcu *[noderef] __rcu child @@     got struct sched_domain *[assigned] tmp @@
>     kernel/sched/topology.c:789:55: sparse:     expected struct sched_domain [noderef] __rcu *[noderef] __rcu child
>     kernel/sched/topology.c:789:55: sparse:     got struct sched_domain *[assigned] tmp
>     kernel/sched/topology.c:802:29: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] tmp @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:802:29: sparse:     expected struct sched_domain *[assigned] tmp
>     kernel/sched/topology.c:802:29: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:807:20: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:807:20: sparse:     expected struct sched_domain *sd
>     kernel/sched/topology.c:807:20: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:840:13: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] tmp @@     got struct sched_domain [noderef] __rcu *sd @@
>     kernel/sched/topology.c:840:13: sparse:     expected struct sched_domain *[assigned] tmp
>     kernel/sched/topology.c:840:13: sparse:     got struct sched_domain [noderef] __rcu *sd
>     kernel/sched/topology.c:1087:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain *sdp @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:1087:38: sparse:     expected struct sched_domain *sdp
>     kernel/sched/topology.c:1087:38: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:1094:21: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *sdp @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:1094:21: sparse:     expected struct sched_domain *sdp
>     kernel/sched/topology.c:1094:21: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:1241:70: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sched_domain *sd @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1241:70: sparse:     expected struct sched_domain *sd
>     kernel/sched/topology.c:1241:70: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1270:59: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sched_domain *sd @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1270:59: sparse:     expected struct sched_domain *sd
>     kernel/sched/topology.c:1270:59: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1316:57: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sched_domain *sd @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1316:57: sparse:     expected struct sched_domain *sd
>     kernel/sched/topology.c:1316:57: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1318:25: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *sibling @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1318:25: sparse:     expected struct sched_domain *sibling
>     kernel/sched/topology.c:1318:25: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1326:55: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sched_domain *sd @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1326:55: sparse:     expected struct sched_domain *sd
>     kernel/sched/topology.c:1326:55: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1328:25: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *sibling @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1328:25: sparse:     expected struct sched_domain *sibling
>     kernel/sched/topology.c:1328:25: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1398:62: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sched_domain *sd @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1398:62: sparse:     expected struct sched_domain *sd
>     kernel/sched/topology.c:1398:62: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1502:40: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain *child @@     got struct sched_domain [noderef] __rcu *child @@
>     kernel/sched/topology.c:1502:40: sparse:     expected struct sched_domain *child
>     kernel/sched/topology.c:1502:40: sparse:     got struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:1638:9: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:1638:9: sparse:     expected struct sched_domain *[assigned] sd
>     kernel/sched/topology.c:1638:9: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:1895:52: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:1895:52: sparse:     expected struct sched_domain *[assigned] sd
>     kernel/sched/topology.c:1895:52: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:2009:43: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain [noderef] __rcu *child @@     got struct sched_domain *child @@
>     kernel/sched/topology.c:2009:43: sparse:     expected struct sched_domain [noderef] __rcu *child
>     kernel/sched/topology.c:2009:43: sparse:     got struct sched_domain *child
>     kernel/sched/topology.c:2813:31: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain [noderef] __rcu *parent @@     got struct sched_domain *sd @@
>     kernel/sched/topology.c:2813:31: sparse:     expected struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:2813:31: sparse:     got struct sched_domain *sd
>     kernel/sched/topology.c:2941:16: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *parent @@     got struct sched_domain [noderef] __rcu *[noderef] __rcu parent @@
>     kernel/sched/topology.c:2941:16: sparse:     expected struct sched_domain *parent
>     kernel/sched/topology.c:2941:16: sparse:     got struct sched_domain [noderef] __rcu *[noderef] __rcu parent
>     kernel/sched/topology.c:2943:24: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *parent @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:2943:24: sparse:     expected struct sched_domain *parent
>     kernel/sched/topology.c:2943:24: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:2948:16: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *parent @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:2948:16: sparse:     expected struct sched_domain *parent
>     kernel/sched/topology.c:2948:16: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:2953:24: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *parent @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:2953:24: sparse:     expected struct sched_domain *parent
>     kernel/sched/topology.c:2953:24: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:3030:25: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd_asym @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:3030:25: sparse:     expected struct sched_domain *[assigned] sd_asym
>     kernel/sched/topology.c:3030:25: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:3165:57: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:3165:57: sparse:     expected struct sched_domain *[assigned] sd
>     kernel/sched/topology.c:3165:57: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:3187:28: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:3187:28: sparse:     expected struct sched_domain *[assigned] sd
>     kernel/sched/topology.c:3187:28: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:3213:57: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:3213:57: sparse:     expected struct sched_domain *[assigned] sd
>     kernel/sched/topology.c:3213:57: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/topology.c:3466:44: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
>     kernel/sched/topology.c:3466:44: sparse:     expected struct sched_domain *[assigned] sd
>     kernel/sched/topology.c:3466:44: sparse:     got struct sched_domain [noderef] __rcu *parent
>     kernel/sched/build_utility.c: note: in included file:
>     kernel/sched/core_sched.c:278:37: sparse: sparse: incompatible types in conditional expression (different address spaces):
>     kernel/sched/core_sched.c:278:37: sparse:    struct task_struct *
>     kernel/sched/core_sched.c:278:37: sparse:    struct task_struct [noderef] __rcu *
>     kernel/sched/build_utility.c: note: in included file:
>     kernel/sched/build_utility.c: note: in included file:
>>> kernel/sched/cpufreq_schedutil.c:732:31: sparse: sparse: Initializer entry defined twice
>     kernel/sched/cpufreq_schedutil.c:732:31: sparse:   also defined here
>     kernel/sched/build_utility.c: note: in included file:
>     kernel/sched/sched.h:2520:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
>     kernel/sched/sched.h:2520:25: sparse:    struct task_struct [noderef] __rcu *
>     kernel/sched/sched.h:2520:25: sparse:    struct task_struct *
> 
> vim +732 kernel/sched/cpufreq_schedutil.c
> 
>     684	
>     685	static int sugov_kthread_create(struct sugov_policy *sg_policy)
>     686	{
>     687		struct task_struct *thread;
>     688		struct sched_attr attr = {
>     689			.size		= sizeof(struct sched_attr),
>     690			.sched_policy	= SCHED_DEADLINE,
>     691			.sched_flags	= SCHED_FLAG_SUGOV,
>     692			.sched_nice	= 0,
>     693			.sched_priority	= 0,
>     694			/*
>     695			 * Fake (unused) bandwidth; workaround to "fix"
>     696			 * priority inheritance.
>     697			 */
>     698			.sched_runtime	= NSEC_PER_MSEC,
>     699			.sched_deadline = 10 * NSEC_PER_MSEC,
>     700			.sched_period	= 10 * NSEC_PER_MSEC,
>     701		};
>     702		struct cpufreq_policy *policy = sg_policy->policy;
>     703		int ret;
>     704	
>     705		/* kthread only required for slow path */
>     706		if (policy->fast_switch_enabled)
>     707			return 0;
>     708	
>     709		kthread_init_work(&sg_policy->work, sugov_work);
>     710		kthread_init_worker(&sg_policy->worker);
>     711		thread = kthread_create(kthread_worker_fn, &sg_policy->worker,
>     712					"sugov:%d",
>     713					cpumask_first(policy->related_cpus));
>     714		if (IS_ERR(thread)) {
>     715			pr_err("failed to create sugov thread: %pe\n", thread);
>     716			return PTR_ERR(thread);
>     717		}
>     718	
>     719		ret = sched_setattr_nocheck(thread, &attr);
>     720		if (ret) {
>     721			kthread_stop(thread);
>     722			pr_warn("%s: failed to set SCHED_DEADLINE\n", __func__);
>     723			return ret;
>     724		}
>     725	
>     726		sg_policy->thread = thread;
>     727		if (policy->dvfs_possible_from_any_cpu)
>     728			set_cpus_allowed_ptr(thread, policy->related_cpus);
>     729		else
>     730			kthread_bind_mask(thread, policy->related_cpus);
>     731	
>   > 732		sg_policy->irq_work = IRQ_WORK_INIT_HARD(sugov_irq_work);
>     733		mutex_init(&sg_policy->work_lock);
>     734	
>     735		wake_up_process(thread);
>     736	
>     737		return 0;
>     738	}
>     739	
> 


-- 
Thx and BRs,
Zhongqiu Han

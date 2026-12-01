Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102239;
	b=YSIJmZV3YnykmZgAaty5o0WwlVGmKxgXhbw8tkz6Y+jwrOz5yjl7VxYzAmYJcWFHePUq
	 wToBH7WdKkocPch4Dw2EPDyDp+wessvv7bZxAOwdRa5UPxJ7aBccnQ31sRVUyvoZekoKN
	 FRzurmcBWbhUQZ00J9bG4vooNFpe+QQO5rNbDuFTLCR1pzL5DzCjTSxc8GkHKbqGzYHHQ
	 mzQgKW4r5yljB8HTc6uxhWARSuhi0bIJ96+UaL/RM6RM8oSP9MjJYiWy625qpwRlr5Z5H
	 UUgLOP41TjbTLvXTtSn1MQyavSjY23MeP18QPqbwRXH1cBz870mM1a/FMun4W0aDlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h908sWc8zzigZIntaTWXDboE6ZzzTn3MyMY6ngSX+pE=;
	b=McJyK8jHOxxTQMpHbK457nuxrx0rnqEp4e6Z9uq8zIv1nITo63Fzg5L7InX4HfXzttgf
	 aPFwaUg7KtDuuwACIjD9BaE7OqcDUy7DDS3DD1U3BFFZrpr6cX1SSX+sEOAODnpxyyLek
	 BhP+siUyiWZpRtLstNJY2ahM7toQOaLqzBUTnY3c9THZfuH95xa/g2ChbQTzmqybk6R0t
	 sf158sKC3nSsRjTM0DTmTbYveFwLe157Igb158C31tPVCmwiqNMKcDci+Omkkc047bMuH
	 j/K3mv8aKRTYCCZR9Ii2W5O71/tZugCyQa79PIJHq7w1f924rWsoZpF2QcUFln6XkeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgFaJYSB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ed+tJVJV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88C6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 05:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C88C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgFaJYSB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ed+tJVJV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L44c4081458
	for <oe-kbuild-all@lists.linux.dev>; Tue, 1 Dec 2026 05:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h908sWc8zzigZIntaTWXDboE6ZzzTn3MyMY6ngSX+pE=; b=VgFaJYSBg/zVVvCl
	tfHTJ8geNNOGkXhtCCjA3w/dgPGT6m2m7dWknGnbAWsNbFpGNKSfJx+nL/6MFIYZ
	gGBfWKKFh8RpWr80BJRBoJxNbvXCjxPm3U6iMpKXFdvdj25ys0UX38z92ysSE/m4
	YNGyG3RE5dDB2ZHuMF3sXt+avmnhN+1c2dOVMvciyfmA1ZmL7cPsFsEmygC7DTnB
	0W+mhQkFC0ph3WIt3FvskYB/GsNFWnQUNwkh8o4pkY2ELV6SAkSmIZnonrMBYW7E
	hrkhIStebaIUmV8DHSD/dKGyR3hmT9W1xMv5hVg2jIBtly66MiqlG+RDCNSGS+f1
	co0ZPQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793m5cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <oe-kbuild-all@lists.linux.dev>; Tue, 01 Dec 2026 05:17:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b847ab3fd3so11482859b3a.2
        for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 21:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102237; x=1796707037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h908sWc8zzigZIntaTWXDboE6ZzzTn3MyMY6ngSX+pE=;
        b=Ed+tJVJVKx4BykbpAMRJVL8hsQPhIuznRno36vi8TK3v6/AD4cadJJ6NcZ/+wHOrZ+
         ya11E8p/vcLPydrxfQo1vs8IEl4DaHSBnTUFnBLuqgG3QmKot7UyTKW4XK/NdKCUPKO+
         yXb+npAL4Q0Qu3yZBhJykxUYaq5mZ6hz1cTXZn5kQDM50ukbMNgMdk0MdAfaQ+1UX5/Q
         T3TUIMCFlJ1tfLD3w/TxxLUtmD3lJU2SgcgL1itHbZbGEo2QxRjJm7LYnERLhuim+7NU
         EoWWzBouCy/FeTzErUXfD61HVzyWyqtJJLkD88jEZRdDJxMM0lFV8y8iij0bKxo3FYdX
         s7Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102237; x=1796707037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h908sWc8zzigZIntaTWXDboE6ZzzTn3MyMY6ngSX+pE=;
        b=Ipiiet4YJNI6SLuQza4EzDjZqW6F996KEDd/0JPJ1o9ry2XsQOVixmD+K7JzBl+cfh
         BEyup5epyBgh6rhWgfQTiMsGWL0otbNBvp3i7iLoAo0JQhW7H5+sMghXIKFGusbl4Wwc
         yx3h8sBaDgN8LpUPdsqV/kPqVexVjuREdAcAMZRzw9eorxK8d/9sqYmNltgsLRCYTL2Z
         yzN69I4lUXLeafmoTGRpc53RfNBU1NTfZAvRcXGCVoUY1QcShD+C5A7o5VyvkNuysbpg
         t8yqu2JT7eZz7AN5Js9iWNKvH51XS+QoPVHsI3vAI4+xoWSYudidUE1cjsmRTpzFWnH6
         cKzA==
X-Forwarded-Encrypted: i=1; AL+hErH2TdN/58rYNyKQVaIhaVxFF86Y5M/uqjvdsAG2RZEawN42YJxRoECyA0nCmrzJMuTriaUPxCzoilwYCH47@lists.linux.dev
X-Gm-Message-State: APuU4Z9FcDOz3OmbF7ISTIxFjBMVdQ+pi0/KwM05nX3tCdNCwDoBR1Yw
	00yX7X7z1TRMyJzZvXlsdaKQ2xU7lX51Ys49WaEr2xZoHpdBykbCqg/4L77mP+I2k9Z3dYv9eur
	Ahcq5iFpZ2aI108EdojNHpo66EQP9G/TjF2NVhXZbhuEkZXWRHxVgpmfjw92flth4rxYZG8YpAa
	aN
X-Gm-Gg: AZFdTZcKwJPvhAgYMTKfIhxs1dy8u6xtGgU8bZ58+p0uOncoQzY4jL2uoAz0aI9KY30
	LDy92eAi4iHs8cnhellfmYM9odAU7hR2YSyPhijDwZb1LY/p2x2OQ4GhBAeMhqXVrQuqp6HjFlu
	V1QcVQNlACsONhZB3lGVJ7oIZHuIZjDNh/3LNwzZsoIgc77gwarjHWdyHv6rehERCwv7JM9DIjl
	vaPWfNxUO/1bsgI8bW/zvsnS+FATNVR2WO/xQBDdgWN4asVMsGBCuL5/SLL0a8unIh4m+2V2T9l
	l2iN+MMsgOB6pmF62R6qVoJarKy+qemwFPbcJK4/xqOO9SUPXMKj9B/fik+6nwlaZXWWR01ElSW
	+APLI9XOQhjIg7WqeO7V9zaagOzGhNrmej0w+rQJ9HZxKXqVUfw/4PWT9y2ishMN0JBe4Or5NJI
	ya0g==
X-Received: by 2002:a05:6a00:460e:b0:8b5:7fc8:867a with SMTP id d2e1a72fcca58-8c87ce31324mr33225204b3a.36.1796102236513;
        Mon, 30 Nov 2026 21:17:16 -0800 (PST)
X-Received: by 2002:a05:6a00:460e:b0:8b5:7fc8:867a with SMTP id d2e1a72fcca58-8c87ce31324mr33225182b3a.36.1796102236010;
        Mon, 30 Nov 2026 21:17:16 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm18539295b3a.26.2026.11.30.21.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:17:15 -0800 (PST)
Message-ID: <168f3e56-a8e9-454c-a466-470b3ba9ce6a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:47:11 +0530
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
Subject: Re: [linux-next:master 12487/13037]
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000
 (qcom,shikra-qce): 'clocks' is a required property
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Bjorn Andersson <andersson@kernel.org>, kernel test robot
 <lkp@intel.com>,
        oe-kbuild-all@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261128123056.jdS3jO2X-lkp@intel.com>
 <bece1b5b-537b-4213-bb16-3b6ffb39a2fa@oss.qualcomm.com>
 <aw0G2WD8wfl2zbI-@gondor.apana.org.au>
 <9e0e80ae-8f4b-454e-8c78-513dc66e5297@oss.qualcomm.com>
 <aw5Np_E24z1D0Wmr@gondor.apana.org.au>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <aw5Np_E24z1D0Wmr@gondor.apana.org.au>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX+zin9EOIxZNm
 eBvdg/v7eSXBdrfcPWeUyuhBAzNJ4vExvuBiThY1tg6zUaUdxSeGr3qkba79Anf6gDHkJXnihT/
 aO9NqKmxZxfeT014xrfzWSSrPUAYRrE=
X-Proofpoint-ORIG-GUID: zhaNhPcdkka3HAg3T9WK9FQ0IN1JFEZR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX1eMHwHtSjP2E
 FWKHFuLwH8t3nJqL14XmkpgyIV2weuUuzfouVYvGXstLmrztAiiVN2BJ4rr2EUpHSdwpMh+zkVq
 I5fyNLsgLuv+VYWIpoR1+0/J26FVzLi6/OQLY1iV+UO9DbvLwaheiVzlg+hU1UN3nZvSMYTW7RL
 4qsE2UV05RX1KzNoOtRkY+sGZMKNQtIB3onVWF08j6Pv3T/8K0LvTVgW6r1Qeu7RaDkBrRBgut6
 XNJDglawC6JCv+a9221GKwAuM/Is/05YT9ULSQryfPcmUVww25TOkJqBeNfWv7tTJTd5cqe9D0K
 U2dtF6sIF19l3bxuJMMt1T27TCHGW+CTsCD7zrqyYOJIwEKWpXI0etcWEG1mFop++TiJsXBzNL2
 UfeQQ+9ieEaSawtHsEjpK1XRrwgVke19enR5LKCYn5OfLfO4eZMSnohmol/BpVHsYuy8E1TJKT4
 ICvEpt1p9yoZPzpfykg==
X-Proofpoint-GUID: zhaNhPcdkka3HAg3T9WK9FQ0IN1JFEZR
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e585d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=CFX2G1uBuGL0OV0SZ8cA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010020

On 01-12-2026 10:01, Herbert Xu wrote:
> On Mon, Nov 30, 2026 at 10:57:53AM +0530, Kuldeep Singh wrote:
>>
>> Actually both dt-binding and dts change should go from same tree[1] to
>> avoid dtbs failures. Kindly check the cover letter also once.
>>
>> Patch 2/2 of the series is also reviewed, so will you pick both?
>> or should be picked by bjorn only from soc tree?
> 
> I think it should go in via the soc tree if there are dependencies.

Makes sense. Let me ask Bjorn again to pick both.

-- 
Regards
Kuldeep


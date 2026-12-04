Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.183.30.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352260;
	b=angptUYdmawom2kW/Lmq7ZvI7IkGqG+PFQfXq3T8yTQTz+vGAVjDR6GknBC2qbonf8cf
	 iqcCtMQdsxGnrOREMVfE7yqQMhFPr8xLCpBXhZvCkXnvXLCxYCLnKmxE1zgtrliBUqjye
	 28mAkCR9TQFy+sFBnjEqshZYXZ6xS5VD5EibEJJw/axqiKkKKeLYfBHmpMVTQiZKOyIkQ
	 v8oEGcyLvNnZvu2ZnRWMAfZymibmovz94teCgHoicSAVtf5SeCHPZT6eDofYAicvoSYAW
	 FiihxXUboj8a5KpW+Zkhjsk0wVVNsACm0M9AYZri6Bp37t1v5fMwjoR8MEGi76btB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Sony-BusinessRelay-GUID:
	 X-Proofpoint-Virus-Version:X-Sony-EdgeRelay-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Sony-Outbound-GUID:
	 X-Proofpoint-Virus-Version;
	bh=+S/3M2g2u7GHjvuYbYQ2xIjP+uMPnPHAl0DiQ71eFGA=;
	b=f5Scl7UFwLtJj9SO6/KCgsiSt7UD0mM2uPykovyabHpSDw10mAKbL5KvOe+ReDOFKm88
	 9qq2KIfpDAHa2vn0AMv7WebxdiYuwLwPKyof4a/9/xkk+DoNZr0KQ6u8LPotvk4pErukP
	 kzc9gxT4N++wV0Q8LLzQff84UEaolXskhN0Z6kyu/KAkXV99asLQ57YoTWSud21Nii4eq
	 QqL2DadJleRTd7ThE2Yn6lUEstcYrG3A+zItoVsqzsgo+MsZvkzUMYw23n4s84HviQhK/
	 fxuxmIZ2PiZoEZ4Qzugr1/y93aL3FvAbGyp9mY71JravCtYJozcpMZApaLcLKDhZ3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sony.com;
	spf=pass smtp.mailfrom=sony.com;
	dkim=pass header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=p1 header.b=qjjVipjh;
	arc=none smtp.remote-ip=185.183.30.70
Received: from mx08-001d1705.pphosted.com (mx08-001d1705.pphosted.com [185.183.30.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C8B606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 02:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sony.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sony.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=p1 header.b=qjjVipjh
Received: from pps.filterd (m0209318.ppops.net [127.0.0.1])
	by mx08-001d1705.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40o27D2964665;
	Fri, 4 Dec 2026 02:43:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sony.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=p1; bh=+S/3M2g
	2u7GHjvuYbYQ2xIjP+uMPnPHAl0DiQ71eFGA=; b=qjjVipjhBMVzbPQzyWyQ2Pm
	nOL6JJ11oKAFFAoa8tTLVwg7HSGy6L2Q+YWyicr0RWCrtBiB3Npvi67eRCLbgEi5
	0UATN83+xCZ9G4HsR/3nhpOSS2hYbXhkV6fYTwAQ9dxGh59f0ANZd9K1P26SpQIR
	TK+m8ybk2OapfaIXkZQNIyhda+oHpYwdlBTHSAQ/g7PgltRfe/FkDrEH9NrHS5gR
	fOjIOhhcgqg5MmGao/TSecDSWK418oM+XW0apNj7plQeB9HPSkrVS0kYDIZ3v2qn
	q2P/rc1sB5rgkxU3/hwnIXopJ4xMtCcmFHfJPNdr2ghtPtQKO16Z6cXK6BIcd5w=
	=
Received: from ppe0a02.dcjp.sony.co.jp ([137.153.60.34])
	by mx08-001d1705.pphosted.com (PPS) with ESMTPS id 4jbg34ga0r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 04 Dec 2026 02:43:59 +0000 (GMT)
Received: from pps.filterd (ppe0a02.dcjp.sony.co.jp [127.0.0.1])
	by ppe0a02.dcjp.sony.co.jp (8.18.1.11/8.18.1.11) with ESMTP id 6B42TQlr2009651;
	Fri, 4 Dec 2026 02:43:55 GMT
Received: from usculxsntmt01v.am.sony.com ([137.153.79.152])
	by ppe0a02.dcjp.sony.co.jp (PPS) with ESMTPS id 4jbbffth3c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 02:43:55 +0000 (GMT)
Received: from pps.filterd (ppb0a04.dcjp.sony.co.jp [127.0.0.1])
	by USCULXSNTMT01v.am.sony.com (8.18.1.11/8.18.1.11) with ESMTP id 6B42YLk1047036;
	Fri, 4 Dec 2026 02:43:30 GMT
Received: from [43.3.252.247] ([43.2.208.251])
	by ppb0a04.dcjp.sony.co.jp (PPS) with ESMTPS id 4jbbef1arj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT);
	Fri, 04 Dec 2026 02:43:30 +0000 (GMT)
Message-ID: <a8041291-ded3-4042-a960-7aff3cf1c0d8@sony.com>
Date: Fri, 4 Dec 2026 11:43:56 +0900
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
Subject: Re: [linux-next:master 5015/14229] drivers/media/i2c/imx908.c:1142:9:
 sparse: sparse: Initializer entry defined twice
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
        Sakari Ailus
 <sakari.ailus@linux.intel.com>,
        Jai Luthra <jai.luthra@ideasonboard.com>
References: <20261203130615.auFEmXkI-lkp@intel.com>
Content-Language: en-US
From: Lachlan Michael <Lachlan.Michael@sony.com>
Organization: Sony Semiconductor Solutions Corporation
In-Reply-To: <20261203130615.auFEmXkI-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Sony-BusinessRelay-GUID: tB7A8gimSFtyD1BIGKBjz_ovyL2UiMxh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Sony-EdgeRelay-GUID: geto0TJMjlBTd14E2uAKyJ3Oi0IDWTxu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-ORIG-GUID: JvH64181cv8lyA75nvMiQWB2yy6AdJ86
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxMCBTYWx0ZWRfXwfev9oADlj2N
 vuMDSOCfX9FHuXxkfTx3k4CVRQgKe94BSmNWa3j4LPgu7KPKgWl9/g0e6sYu3Bjy4oUyUvf7wB8
 6ieXPT8zsgtkaOb+K2cBLlcOupR+rLlhX2hsGBk6QMrsbfjpRmeZvgfnX6xlvie5kunkGGcEZHu
 TVj0qUHX9nprdYfByQKOLQnmlzkR+O9zC9llevTmdMXhAn/rso0k4xWvGbe/rK6U+oZ3Lx73YxC
 t3cg/XFB/PvNthtMTzOLdESdxLhQlmlj20jqItYBe52jicBSV6UvUAXxRW9FP/v1Xv59tARB/Em
 EkfzIfy68iJGNfwYrJAp7yOcl3Dx0+S2Co+fUEyOwZ1miPNfXrJzWgHIQfunhK2ruv+WnpqX9Ad
 HuzH4jHUJyG25GWRGwc0hujyO5MJ5GfI0SUvJXMvCTSN3IoEeuxhUHEF+9QgQq/OBdxLclivho/
 A9V1zhTrNIi5jBou8bA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxMCBTYWx0ZWRfX/AfdYKCuMekD
 3LMMjU01yw4jYBaT4M5w47SWlHinE+Cwppnoxih73NuJBdp5dZNzw/ox8Cwqehmou3+8uJ4xUVq
 0bU37CcIWaxK5+Nd6m+4yPXqgYPRUQmlFxeurDRgLXED5SM4xPTr
X-Authority-Analysis: v=2.4 cv=cokOAF4i c=1 sm=1 tr=0 ts=6b1228ef cx=c_pps
 a=1V6Le3iOSQYKU2CDAoXDjw==:117 a=1V6Le3iOSQYKU2CDAoXDjw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=KAb5x4SsHD3PzxGk7EmX:22 a=XGr2FpfLDd2dUKU_94WB:22 a=rbJwSpOD0tTwxC52_LsA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: JvH64181cv8lyA75nvMiQWB2yy6AdJ86
X-Sony-Outbound-GUID: JvH64181cv8lyA75nvMiQWB2yy6AdJ86
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01

Hi All,

On 12/3/2026 9:07 PM, kernel test robot wrote:
> sparse warnings: (new ones prefixed by >>)
>>> drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined twice
>     drivers/media/i2c/imx908.c:1143:9: sparse:   also defined here
> 
> vim +1142 drivers/media/i2c/imx908.c
> 
>    1140	
>    1141	static const struct of_device_id imx908_of_ids[] = {
>> 1142		{ .compatible = "sony,imx908" },
>    1143		{ /* sentinel */ }
>    1144	};
>    1145	MODULE_DEVICE_TABLE(of, imx908_of_ids);
>    1146	
> 

I believe this is a sparse false positive. Lines 1142 and 1143 are two 
separate array elements (the match entry and the sentinel) of a standard 
OF match table, with no duplicated designators.

Please let me know if I'm missing something.

Best Regards,

Lachlan

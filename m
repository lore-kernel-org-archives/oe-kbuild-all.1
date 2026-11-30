Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016479;
	b=rGS5cB4D6ZPBtZexs+NPG9f73wYk3KoCWzSjkUKe8mjCY0IhAqMfsIeuhTzjK0jFYC3I
	 yEiK/uCp4Xp8UKg6DaQVuy60cpXop2LO6td98oS15S3O87oA8xGaWVQ4xNY4HAqzBEicy
	 ShT7R7ns4sfoYsIUsRdNU4ec8GHX/PcVZAhSy+/9Eo0Va7xZskneKoJJaGp7RNB4XOLrP
	 JFDlF5DTPvFnL7FQgLvP62bwwEKOfhDtWKLJ6EFnfMOG1svZ5Mj0lFbbKMPn4lX8pE5cm
	 MN7YNYwKCP8Kkb0nxNNTE4NveGIM0XAMRJWcqgi8w0rQC4fsYtzMNvQhFrOpd+Zk4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e4eEeEohvU+F00EBlb7hHmrv/NMCMGOvDwRtkhmx0To=;
	b=H2KNiVrft5WI0poRd6VgpppWSLbTowiugvxGFQBjRNcGXkWtUvYXXabfVk1AXUUz+dSK
	 FZ7PyIralop4+ka1rIlNLbp6HNN9H/iFPM/yHHd/mVomkhRYmmPTwCoNUzj6NBe35wTzm
	 kKNbByZvL9mZNLyspOqCJWeJnT69poOCNTBeVM/oAzxVLrkzBpKOv/EgxESgKgoAP+Fb1
	 KDoz79uzfHPgW9SDqALYrB5PY7/SlxSaKa7CkRUAf3nNhDcZKECg1riu8xD7gzWIL4OUx
	 uf+oiHp91dX7TwMxtFM8og1/Rps1OofEjfVKKIrh36/BVyg3fojqTUqI7mX/i6YDefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8RAKIbK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y02URH2f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C906606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C906606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8RAKIbK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y02URH2f
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GaaW1152387
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:27:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e4eEeEohvU+F00EBlb7hHmrv/NMCMGOvDwRtkhmx0To=; b=Z8RAKIbKV0Vu/Mbn
	eCOn0Yxn2ACicYv/NWxO7BD6KO3CN7AQ8twxJUjoskpx6slUf/pLEPDxWqlIJ9fS
	Q0k5OVIPnLEZPUbIHFoLhUDQ3k+dc37s+7lYSIVnMg364tZ/EgTE4aSeu++1fx5t
	IswJtpP85ApNbZ+qVW3hV5omN5z7zy73gaxnN+Y0Xxqc+UjRBOeoLw5difwnXT3T
	KN2BpzbSci6E3fy6kPBo3RtE86A83M15hwc2K4g9feT+nLWBTPktdD7DkFuVk+Fj
	NXQyTSVXkeDAlR8AZWCIK8CtDO97oaC0v8SvFPYHpX1PJPeXdPdwlnqTMjK2xlub
	A4RMKQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqemqne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:27:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so7098260a91.1
        for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 21:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796016477; x=1796621277; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4eEeEohvU+F00EBlb7hHmrv/NMCMGOvDwRtkhmx0To=;
        b=Y02URH2fmB1P02TaQIIW/qgD94+Ycj8AbAeM5QuQyk7Ek4JiD2NrpcwSzoD8IjG2W1
         3GZmmhX6w65tG+60LBaFDHmgliYWDYbwHrsnPq7bA5h7YrjFZu0ov6gNQy3KJYQCrBTP
         pWUy5CT9unpcehM8vQ2TfA+chogTw+lEtLBjADzBorfs9jUGUhd9BiVoVi9gwYzI8AOy
         YbcrO1SSsESw8lyeOXJhD+eA9e+HAuF5fgZ6WtauR7w00bbNaBbYWzuqolfwerTw7kHv
         7RZ+lzFXoKh9eBy1KF3DmHsmqTYSTr7xSidnprB9fw2xMWEogLPfMz6gWU3WH8z4aQTp
         jNOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796016477; x=1796621277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4eEeEohvU+F00EBlb7hHmrv/NMCMGOvDwRtkhmx0To=;
        b=IO/mE1EA0cNNrk5jG03r1yJ8IhiI+W6AMuF8g0EBVn688A0PlznKrcXzAOf2CphLqS
         gu43LfmBNFTjaw5UDeIRfkPDpoIKFi5wlJbvilhAQAISEFxhBHzSP3VwVdzzZ/7kw3T5
         1QCtXpsOTnWmrmhLJPlp45NdIp/dbxLJA8i9qgxp662J3aer31MV/QvNa2KSsVilAldT
         PNJ8YpBweqHTT5qzJLsR+cSX/1gP6ntnnOuPuiTPJ5rVPLfsOGE6YlMVCkTtdVKlolFg
         yEyyFiYbv+31ywnLPBsLDKsQ0RdF2jiQ53jkdb06Zt0JY+lF/8kH1067WO1NcXRdBwWI
         Q/Hw==
X-Forwarded-Encrypted: i=1; AL+hErG/zNVE97sSVOq3FbvnufBj47mXOxJEWOonMxLLY5AMwGtyaathsu2lU7MynwB9EEnQFPSc/ZEow+TFOwM9@lists.linux.dev
X-Gm-Message-State: APuU4Z9LqxNPv3daiG4QXyTFyin8tIR2umvupJCJzBsYpOFzm13XeWsm
	w7h8c505yeIXmXtTh5uQwaH9sS41RQ1JPbXs6nnBrkN7SaFmjv+m7y+OeUUQOTSjM/6RMR9sI2M
	MJiTIWFMW8Y3Sl7xzTkLc4GvAdi/04jK5pAM667ZlPjPztDNSXKlYam/JP9T8DtPKekKi
X-Gm-Gg: AZFdTZeSOer1AzJOLioXf1acdLZyXLq+8My8Mb9LmZ2SRmtobn0jYUMLJoUz/ePnjrY
	LH0OBi9Kg4Jz0AQrfGM3aTX9cTpN+4QvaixGqUD12UbaTPNCyTlcNYAjvznGrjzl1JVbSE7KIfH
	0dH+meeHyHe2tFaaVqX/F5P+Uu9UcWkvLPwprYY1aKc1q+ZRUgdWynNfhzJfRbAxnSCOV56XjUs
	QTYeN9v6Yh6kLyZ8QIlJ3EyZAL4V7Fvbht98zn+vvD8p4rsdiZoWMf6Dx6+UD+nFmvS/mLCzfur
	gwMJ94m88HyF32BtYmYQqGeWHr/Dkn/NzxALtZbHyb+HPhZoLi6QmU9aTWNN7zOOskwq79T9/kI
	h8aGYmd7RR+UG9H30hLHlZQKFugcHCvcJrTzWIl9Zv3tQ1y/0Ahov/5ww+ZLc5gGoVDd6KwpGQg
	Beaz8=
X-Received: by 2002:a17:90b:2652:b0:3b5:7d57:11ca with SMTP id 98e67ed59e1d1-3b57d571bfdmr1868364a91.37.1796016477563;
        Sun, 29 Nov 2026 21:27:57 -0800 (PST)
X-Received: by 2002:a17:90b:2652:b0:3b5:7d57:11ca with SMTP id 98e67ed59e1d1-3b57d571bfdmr1868348a91.37.1796016477165;
        Sun, 29 Nov 2026 21:27:57 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm17021913a12.5.2026.11.29.21.27.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:27:56 -0800 (PST)
Message-ID: <9e0e80ae-8f4b-454e-8c78-513dc66e5297@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:57:53 +0530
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
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261128123056.jdS3jO2X-lkp@intel.com>
 <bece1b5b-537b-4213-bb16-3b6ffb39a2fa@oss.qualcomm.com>
 <aw0G2WD8wfl2zbI-@gondor.apana.org.au>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <aw0G2WD8wfl2zbI-@gondor.apana.org.au>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YdhE-4HtT005PV0nLYYou3cGYXmnB1zj
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d095e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6Ux6nGuXDTGK8lFvAs4A:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: YdhE-4HtT005PV0nLYYou3cGYXmnB1zj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMSBTYWx0ZWRfX8MJlMJ67nYWp
 uDxHAnrjaRSs3Wg5m1pAxrHaLRVgiGwgfVkcx1Y+VIBSKWD8OdXVmRabpIAfhsZ36JMwr0uWuCg
 aphvt7VbA0478J+c3Pnv2xcP+vSD7lgmOGE2wLkQTtcIh2oKfpSiQqzJwZT73sEGdcxBIta7JjV
 r9spEvQSnhGghF9gtMgQjvP+xF98C2qK7SX+/RujGbEQ1EWp3hvXl2wqipO5xia1VDKqoYDJ5Oz
 XtJosV7MthKH5qszzPIkHIbAOf5BuxXH3Nn6T6HBGaVbRBMHi851Joilk8NmKiGfkWO8ANEzz+y
 LrvDBK1kolNFdj9/IF1GvNZWCu3m8c6gUP3QM6PQiPt5drh8+i/ULDHJUiSDPUyG7GHmKzl9rnL
 q8tKzvMHWtxyJb9AH5snpIes61ZAT23N6tuJmNEQeO+hA9qao13G7Xoy4xgspS8gylLQ/QriH3V
 uv8b581HxR9kheR823Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMSBTYWx0ZWRfX2T8Kkn2uib8Z
 Eet+jvLnSfz12OMhgK31nspJb8bGBrfbW/GMJx//gw2CRJnvD1e0g0l9REyYJkn2jZLrm9R2jvn
 w03CqPr2C+YeBoZlFOFos9XY2pSgVzs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300021

On 30-11-2026 10:47, Herbert Xu wrote:
> On Mon, Nov 30, 2026 at 10:33:38AM +0530, Kuldeep Singh wrote:
>>
>> The issue fix[1] i.e dts change was already sent alongwith dt-binding
>> change should be enough to fix dtbs checker.
>>
>> [1]
>> https://lore.kernel.org/all/20261120-shikra_qce_fix-v4-2-5249e31394ce@oss.qualcomm.com/
> 
> I've backed this patch out for now.

Hi Herbert,

Actually both dt-binding and dts change should go from same tree[1] to
avoid dtbs failures. Kindly check the cover letter also once.

Patch 2/2 of the series is also reviewed, so will you pick both?
or should be picked by bjorn only from soc tree?

[1]
https://lore.kernel.org/all/20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com/

-- 
Regards
Kuldeep


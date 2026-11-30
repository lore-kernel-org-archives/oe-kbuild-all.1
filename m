Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015025;
	b=L1Bd7uVGCEjXKkIwmRcrzklVzOr0HWNN9NTwfChP3YWEL8PZbdi9fA7OIiZTsyYyVnOm
	 TlyCh1ZwDyf8w9bp82FSiZ4MzT3x1iThPDMabOZ7cqx/rjGB7wosqXH8IaZLhSRiDv+/Q
	 ViUnIGrN2VJ1DCXhOsXyrku7WjbQhi/6plgn5zLrEOoLWRCeTt3o6mzbg3OICdGpMwycV
	 vXZjo3FyYqCpfhn1e9RkQ4gcDbLGdcsi56IXxh/OqvJrK8Jcj4PuzQhcFNRcKQPLvd0ca
	 AbCK//FQXBdeWre0xYGRvVdkC3wUQfdet1XwiNqbTxzM6oF8EcFtj/tCQCBZ/s6okkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uy0cfvgPNeYQfltDId4c7AR23TKTlfq6rUqvaZ0dA3M=;
	b=wkLHS0/zWswwmXiw5yJy6JjKX3gLNcdswcSBhIjFXbPcBY99zIbQRKuwRAjkM7buZlI8
	 2/L57lXLvf1FHtYKgBQ6ntzS4xcG/Tx5/LfXFtDrXnJQWxFDLs9mXBfEPXqlYDi3w4i9V
	 FwE67bLVql6J5dO+AZ6B8DpZ+8FVcgvgVeDszpsNdotUxEkQjstwAtaefBauNiHbLiZs7
	 Mhsf0+MLaxAETZYTpkNbXRblBI4r3Qkod7cZ0igxSu9j1DIhYZbgj2rh2YSJ5kDly9+Wb
	 Eu94CYGvc06359HRiao3CaJQ6vJ9VTNc2CP7otYtkU1hh2HpgyOK/OwSBHTCxL791JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cteKoEAi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsyR9LaI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAD4606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAD4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cteKoEAi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsyR9LaI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kPwn2080846
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:03:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uy0cfvgPNeYQfltDId4c7AR23TKTlfq6rUqvaZ0dA3M=; b=cteKoEAigJwRHzDB
	KjgwSQKNk3Mfn/7lYVaD9zhIUsJG9hxOiWhcmzbuVqe1gyQbXvFF4mGBovms4aKG
	i7T7s/fXUB/5Le8nobN0vMmx0cfjUK9Ky0AWPUik2q0a0PrZqQWzftG3Y3pkzgHx
	tin6ghMoPwacEAiRMDzoty49NUxZMc/aGQyzeLUoXTni7D9JV1wuL3B4rkjhBcmW
	fPQ7+KiNpkwcpoqe/uZMuQN7h4maclv1MUDTw5jFmzRN5Bu9rmijysSN+33W5Noh
	8b3Tye/jTBQhXvj+vG8SVtx+TZHtrgQt6XKSm1sscnnAd67OLqG75UpKs7KwKdMr
	6h6zXA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnen0dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 05:03:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso369944a91.1
        for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 21:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015023; x=1796619823; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uy0cfvgPNeYQfltDId4c7AR23TKTlfq6rUqvaZ0dA3M=;
        b=LsyR9LaIM/h8zgRBkYiqeKMxQqnmRuv7Y//qe3yxxAR7mec8lSzvxxHEf7ytoLrRdD
         isr2AZ+HsMT1hInrbmbtDd3BwNnSHLC3xJ9/4ljNPuZAtlWquDmlWNWQGJReVd5QySk6
         RS6TOzimnFhKGtuPcaUZYqOqfVx3HeIm5xSDtYPLxP/9+O6yB/DFDRqyHKS+agqg6cxJ
         eCGjhWMGJ9MGCz+EfvZ359luLmSYrcjo4quXhSFN3qTiuLjo1BX7d8ZEZe6Hmz/y/xUI
         pPOEEKEB/zzAYVsdBu2fO1g+tFEq9lzeL0KeFzxIL2+Lz7lpzvhzUju1SdW0PIjm0S7A
         it9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015023; x=1796619823;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uy0cfvgPNeYQfltDId4c7AR23TKTlfq6rUqvaZ0dA3M=;
        b=O14r/lasfC6W3q5LvXs8yi3YzDuW501aYl/PIAfKgpcX1onnFA2vw2Ln2xq/1n5oAE
         PloPGNzxQCWLIgmkdz8pk1dtILQeww2gf4+huQT5D5CdVPJYBdTn0wxfutj34MzpdSwz
         SJxjvtNKrQQ8yWGzz3t1IZhsLdgFoPtBp8CCDxWHxMDoYhsMiT/2j3uy24W9U/4Tj4OB
         3bc0uJdysyWz/KqiW7lUUB93VuWW0FXu+9u6z1788LFCY8c0hOdrVZCeHqHhEDjFmEtQ
         tXP1MFPhC83znGyepElcvkpmJvXIKjOoBwLptrFsQvVMohbDX/JIevwTSjedakIF1mX3
         tGZA==
X-Gm-Message-State: APuU4Z/6nGp0J9LVGBjxhd4tLOuzs+g9YbwxyAFewIHbQZvUuz300YI5
	/Nd9MC4XApTAeXR3jl2OvhpZoVeru+p/c9g65v4IHFWgxJmcfICZs7VVfWZTx4m7RVXIYjnZ6BA
	fNFxcTdDUuFqBJ3SNBrRDgyBoq2j9KVr0kfi5hTyjHoALlJP7frJV39O0sveaVfO4dHhD
X-Gm-Gg: AZFdTZdu0+cb2C+YHW4CqlaI6aUM3/hOKoi5IC9PgfdjIs8CBwBNyXZn7YTIsgdM0Rt
	FaPT/eUCbKNyjZf6D/MK1RuuqxcFqPyb6HE1tNii6FwHxhIilchwKZnTh4lOFXzSuYcAZytkfdA
	HHOgQackp6aUtwmFRwQ06gw/EmRrNZB5ibk8L9vtI5jEXs/lGl3v1JZga9AlvQEUfHE4XW/8534
	0M30wQXlpLJQEgAdif1ngoTZVBR2N4fRsP9CUpJ2u7agqIod4FsY/6Ik7wH37rb4JCzNkHPulF1
	QxJNPfr6njnV53HMbDCckaEJe5NxAa4e1H6CghtcW9Kic1yRzh9ZVuS23UdY4RLf9f4TIKyjVf5
	kRAr8D+brlHsL7mB/gFhvP8ROTlbI1UkmtK9x+qPEBTCO21miRKEFAFQaRsAC6W5c8MxJOAysjN
	Ak8KMK
X-Received: by 2002:a17:90b:2683:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b5348b9341mr10460446a91.30.1796015023356;
        Sun, 29 Nov 2026 21:03:43 -0800 (PST)
X-Received: by 2002:a17:90b:2683:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b5348b9341mr10460417a91.30.1796015022836;
        Sun, 29 Nov 2026 21:03:42 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm35076924a91.14.2026.11.29.21.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:03:42 -0800 (PST)
Message-ID: <bece1b5b-537b-4213-bb16-3b6ffb39a2fa@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:33:38 +0530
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
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, Herbert Xu <herbert@gondor.apana.org.au>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261128123056.jdS3jO2X-lkp@intel.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261128123056.jdS3jO2X-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: cA7XXvHhDSC2q49RlsZvxsYMw_YvOTHf
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d03b0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=i3X5FwGiAAAA:8 a=QyXUC8HyAAAA:8 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=wMwlnethSmr24YgGj_UA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=mmqRlSCDY2ywfjPLJ4af:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfX6oydjO7E/eU2
 oD3Ehq+0zOQWCKWJIb5M6+XuQMeGNreJaOQ7qyDvneqaGxFHZMQhhSeOiLbwC7WFE681Cr2DeJR
 qAsYyJgiljv9vfMcIN+ujJzce0jwt/npIAeWdvF5rxULpFuRmBB6oB+a/mUSPGv+o9maVe+HC1a
 vnF0Z6wRRhBrUG2kiK0dgP+DarnrtGEkFDrtjrFGLb6v8xWjgEs93KDRlGVQJxslGkahRhQQ4qg
 eoW/PcWyHuNTNupKIgFsYWy8WEXe5/eb9BvHdOVICJfp3po7lq9VRmrhqWB8AHg5er3irxFBuY6
 Q5SCi/WwT65BssPq/gwnovuavuFMi45YSY77a3agoqdss/tOaLVyh0BYOAj0So7U6M9U+dyA1mT
 lBqRJvKLX9FGb2U5vPtFtHhmbcB1Iq69bS5t1yuKa//WM8WGqb0OpTBWfYo+Isv3ACIpXdEJW91
 6yIaF/EOSQufIe0zRDw==
X-Proofpoint-GUID: cA7XXvHhDSC2q49RlsZvxsYMw_YvOTHf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfX0P4v3NEWzqZT
 ewR/0dmsnlJBoM7QUfNkUBTH5CbMxA/AEBarJ0bU1eaM2OC8fqr7UEyMoNbLSFEkrelI6pXo4lx
 cRhIOFd/IHo/WXr13HyGXUiZpUxKU4A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300019

On 28-11-2026 17:07, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> head:   e5aad2bdbbee783611d32599f89cea3f12f9593d
> commit: 7957c2884f761ad0503dba6b2517535b1b06a2b2 [12487/13037] dt-bindings: crypto: Correct Shikra QCE compatible hierarchy
> config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261128/20261128123056.jdS3jO2X-lkp@intel.com/config)
> compiler: aarch64-linux-gcc (GCC) 16.2.0
> dtschema: 2026.10.dev9+g7453fd0b0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261128/20261128123056.jdS3jO2X-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261128123056.jdS3jO2X-lkp@intel.com/
> 
> dtcheck warnings: (new ones prefixed by >>)
>    arch/arm64/boot/dts/qcom/pm8005.dtsi:61.23-70.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@1c40000/pmic@5: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>>> arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clocks' is a required property
>    	from schema $id: http://devicetree.org/schemas/crypto/qcom-qce.yaml
>>> arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): 'clock-names' is a required property
>    	from schema $id: http://devicetree.org/schemas/crypto/qcom-qce.yaml
>>> arch/arm64/boot/dts/qcom/shikra-cqm-evk.dtb: crypto@1b3a000 (qcom,shikra-qce): compatible: 'oneOf' conditional failed, one must be fixed:
>    	['qcom,shikra-qce', 'qcom,sm8150-qce', 'qcom,qce'] is too long
>    	'qcom,crypto-v5.1' was expected
>    	'qcom,crypto-v5.4' was expected
>    	'qcom,shikra-qce' is not one of ['qcom,ipq4019-qce', 'qcom,sm8150-qce']
>    	'qcom,shikra-qce' is not one of ['qcom,eliza-qce', 'qcom,glymur-qce', 'qcom,kaanapali-qce', 'qcom,milos-qce', 'qcom,nord-qce', 'qcom,qcs615-qce', 'qcom,qcs8300-qce', 'qcom,sa8775p-qce', 'qcom,sc7280-qce', 'qcom,sm6350-qce', 'qcom,sm8250-qce', 'qcom,sm8350-qce', 'qcom,sm8450-qce', 'qcom,sm8550-qce', 'qcom,sm8650-qce', 'qcom,sm8750-qce', 'qcom,x1e80100-qce']
>    	'qcom,qce' was expected
>    	'qcom,ipq4019-qce' was expected
>    	from schema $id: http://devicetree.org/schemas/crypto/qcom-qce.yaml

+Bjorn too.

The issue fix[1] i.e dts change was already sent alongwith dt-binding
change should be enough to fix dtbs checker.

[1]
https://lore.kernel.org/all/20261120-shikra_qce_fix-v4-2-5249e31394ce@oss.qualcomm.com/

-- 
Regards
Kuldeep


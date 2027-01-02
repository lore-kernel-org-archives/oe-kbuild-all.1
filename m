Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798859711;
	b=xijD5dQgjafFgxnPlB0BpzjLeocGrqnE+yOs3j7UFTvb3USO2v6U449S3GivgFKaTWcV
	 rzZFELOZuH5lTfK1W8UvpBIxhFDeW7+wmLzEqhlDtXwRmToZIcgTnN7OJLf26c0JQ7UUZ
	 twR0q97fo0BWiK8/12UqJSld5mlEp8KrhJ/0hprtdhtL4+Lw1UO8mtAgzA46XJGpMxG0c
	 6RuHzpbGGsHSz5YnIfrTG/fVbqo85VvkGEahA69JGdLkP6Xb9HdipMWRHVJsN+an8acle
	 1gN2s1HqMvMNuipKsjzPES+BMyyJzsRGadabl0TiUFMa1dMfrrWvTkUllyprDZAve3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859711;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=L2jNjZSlZVnB+ZG95N7R9Mw0gVHws87ir8pzjDcMYGg=;
	b=uq6bRczXFb/bGPpw2doS/9LFReB1pE2dN5ua6mIE+6i+di8bG94rdNUP9fxKle3fZZrp
	 Y7JQZ9KYQqa7qyglE0NQvFBvmLtwMMUTKaAN1Eg+p+6m10NXwMrf0mO6UoFxMSyPB25jA
	 UDU6P3R5krJELRN24t+WE/suqIDXdWLE8nn5Gqw/xi/H/zdwlKg/HMq5JYlfXn0L5Wpl8
	 IYsbE2/jdyCRNSKTBkGyG04ia68zmUGMo0KSTC90hYKSzDixzXnrguaVJj5Anm8IVJrkV
	 phHnr4Wunv80IT+NIii3EzYKp3+nhlAmoWFmorpEbMfvWTrg55e8ym+zUp4JGkgTROA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nV/88ols";
	arc=fail smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30083606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 03:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30083606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nV/88ols
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798859711; x=1830395711;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=kGMLvXxEMlk3b2JiPT9Lf5asXa6M00oh8yXrQdRcEs0=;
  b=nV/88olsS/dTzTFe1uZIsLLynrHPziQRXzWYb7uhyhlpVTTzQ7sifsYx
   q3Y6Ut6PPwSTXlUxV5ZHaN5V1IEzLKWKtLgBAfTbSF5oev/ptH6FSVVrE
   ogmbzU8wBTTgxdcAGKF5kh8z44Oe67fZCBsLlyS3dJyNrCWlhpHTY+GD2
   OE5cqcyUMVIVhIvLLePv7JOi+KaKyr3HowQVTBdHaorW4GhYnq1qTgu4L
   ARQR6aSRbzPwCzv1VOiI8agwEdIxW5yL6JCcvFq2Hk/vaVm31278+3I4O
   9FaTIMpfSW6lk8CdfA3rx5ZpwzQIwLopaSYil/06N3zThPB2xSZ9zglg3
   A==;
X-CSE-ConnectionGUID: /60Lnb0IQ42zbln+TOgA9A==
X-CSE-MsgGUID: b94cYUEqTmm8IdJq+7X5Cg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1347578"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="1347578"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:15:11 -0800
X-CSE-ConnectionGUID: X2+cBWZHQuKVW5Xr/ch8lA==
X-CSE-MsgGUID: 98tmDobFTMqzZ6vcYD1Djw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21002547"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:15:11 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 1 Jan 2027 19:15:09 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 1 Jan 2027 19:15:09 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 1 Jan 2027 19:15:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o3QNwO1wa4lsJaJhWDz7TVGuI4m1ItSlTmkzc8Gjg09ALM8l7lITMX1i/nmeU9WoIa/VlHKLG0YNakH+D0YBZRWgTH4jq4APm04UapO+pRbNVKQ9su7njlq7ohF43oBLJS/2+pOSBQUcBOwFTukL8MCzN/OXaIcSjIniqzA80amISFnkkZtX6xwNew6Uo6ed0y1kxJCqDIBHmS/TogquXqjPKIwg33z9e7rOINyvZpaDwl9LUBsr2p2QwkD7sbQdET465JrU+5E3VwXhLHnND7Du6d8TQcpRCNFl5SmxqXs1EWyfNid593vHSzNI06bjA8ic4uPTb7Jeqoj/Ch5qRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iPvfJLd2NJXBBZwGMc4ZI7r0/xDZeGXoxuwntF5wN/Q=;
 b=NwRHMFZvFwUucCFV6dOwBsrnRA3uyeDCdMAeFxZGC6Lg8tM+/gSV/248o9yb39cW9owzSi0plpaBF8vhWLCTz2O0W/ScJUT5LXb0EIGCFfD8C+S//2w2f8ZJzMScCL/da85Zx109Inplu/BXYsJYUKB4NT46e83UaBUC/HGOqw4gf07BZyRyTHM/0gOEqkuCeRrIzYcsZgT7Fba43fGtOQKswNBuZ/ud6/Fnp0PXas/wgGaw6JhOhulPspLJBaS6T27Gl1lxfs03WI9GuPCK3ThPb1pMn7SgcU6v98jaSHa9q7TuO1VpmmIKjf+/lLR0VkAK0Y2MXnfqaIEHJnrFWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by PH7PR11MB6905.namprd11.prod.outlook.com (2603:10b6:510:201::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Sat, 2 Jan
 2027 03:15:04 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%4]) with mapi id 15.21.0779.008; Sat, 2 Jan 2027
 03:15:03 +0000
Date: Sat, 2 Jan 2027 11:14:54 +0800
From: Philip Li <philip.li@intel.com>
To: Stefan =?iso-8859-1?Q?D=F6singer?= <stefandoesinger@gmail.com>
CC: Julia Lawall <julia.lawall@inria.fr>, <oe-kbuild-all@lists.linux.dev>
Subject: Re: [stefandoesinger-zx297520:dlink 113/150]
 drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops:
 .read() and .write() have stream semantic; safe to change nonseekable_open
 -> stream_open. (fwd)
Message-ID: <azhrrirZpMF9sZPt@rli9-mobl>
References: <d6fb4b9-f683-5782-f0b7-cb653bcccff1@inria.fr>
 <OTmDGbIPRXetE_V-gIFcbA@gmail.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <OTmDGbIPRXetE_V-gIFcbA@gmail.com>
X-ClientProxiedBy: SGAP274CA0012.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::24)
 To DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|PH7PR11MB6905:EE_
X-MS-Office365-Filtering-Correlation-Id: 9014d947-4f4c-43e8-2b0c-08df687e9808
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|261223233116899003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ifhCMR7Hlv4qj8eHAHDGt8BZexgACZAHYrbOKuP7jrnnaM37jKScasIRDmsG/RA8YqnkoHqliJpFCh18jp5fVf+72OV1EbaZgqsZziNncxTdORlfSM6HEli+2BZ7Iby2KNrqotanhpiMHuAd3di7huMpA34h5MuYPXFRA9mFkXuJgpqKDzOitnIsVbeqTEOKFeZSrVLXb1WsdiKfermq81JZ6FAivxZ/xdNSgeii8pdtM7udqAlVLFi2eUh4nsG4XRgS9986e0az4OTQj2FUSgeHjwMkFotmGm3UpzHCaS3IQd47dCPaynCaNoDRBsAzghKKLTG+GimgruXnQsVxBoJmuZKJycktlAlMcLy2d5DzkWreNYvDgR8hMBK3N8oBAOUSuv44wGLYQMlfP2l4Qgwg4R8SMILLup2RBKRSZN72Tc5vtIpP48qWS9CIyXgqdVNbMHnLzwJemsrQLqiXDMfPboXPCS7pa35htq56E4/E6OrHE6X5f60aXujSv5FMuw4x6AYIGi6wI0CNxX3+Zb+RYqh2BAM5XLS2wOMqIB1N1E98wSm+40PnsItR6+rVwmkDzEWJ9GiIAvrnnUxPYh4Hk9EegQTO10HeJ7vwRwfNwOpkmJWX5UQhkXVMQ+ZG
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?uxEDd/UuZw7q3RoYNyiOY+HdGAtpNzSZk5v4J7tcUCIM/7NRSQJPSHhGhj?=
 =?iso-8859-1?Q?5BBb3hK9aOMsbljQBgbALFZG4r3IZDEO2tP9ZdgyhLkDCeDARe6jf/X/eV?=
 =?iso-8859-1?Q?PWRVWRBBoCunxy8misYj/VUfqdpWno5K9U8Zzxu0DUFaCZ//jcuwYybH9e?=
 =?iso-8859-1?Q?7pOfPPKqpQ/0F+S4PYUPWqeLJENI1HK6Yq0NKf3taeksZvojt/NXOPNhfV?=
 =?iso-8859-1?Q?y+cR7Dryg1HCLd6KE7RNM21h2/mNQAnyi2IW/p2AznqZEwI8Xb9WpuQskL?=
 =?iso-8859-1?Q?76N+saZ2Yfe0rbUBYxwt8xY5tuGuOW/sraUG0VuA2wn1FfozyVU7UkBxBt?=
 =?iso-8859-1?Q?2xt5+QL3YOLQ8qQqqgLTa4TO15F3TQMB2OMVKbOtNMVZmsGwL8Qolzsn2z?=
 =?iso-8859-1?Q?jAm2ilXHwpIbgNP0bKF1YKoylkULNERhFTIVZJLguyuN/mLui0XNJv7deW?=
 =?iso-8859-1?Q?qlhVK5fkhASwezfUq0I5xLUdPPL/y2ZrM4IPfWI1IHA3+KmKdfSZEN+72T?=
 =?iso-8859-1?Q?So5C6uH5fJdYfP65SZ4XPg2DllOEx5qA4y7TV341Im+Ptb8Fhb0TiOxIlv?=
 =?iso-8859-1?Q?fQVFYh0EPWcen/v2EkzUSkbDR3wPfmyBJu8KANdG3C1vTf5Y0pzPyCYkhZ?=
 =?iso-8859-1?Q?COR7awAvnQWUSP2VZQkt+Z24LY9FXWRMChuF6UU85fNu7eiDUlVhZ+XKEf?=
 =?iso-8859-1?Q?50p11ogaNBLBLZagVD/Tar+u9n2oWxwh4R5gln98nOpGnk7v7/cLZyFSxm?=
 =?iso-8859-1?Q?ob2TViYwZL0wJsGvWzogQmZVRqgZElv9j6H+rQ+TsHd5d4qthKPclguyyl?=
 =?iso-8859-1?Q?pD0BkNOkSchB5ma3udV2kT9iHMKj6rgrJKwMNAGxa3jkmAzgjkIGBuWIXg?=
 =?iso-8859-1?Q?LntrIX2r0Og8yfR+1YnaMa6/hNvrnprM5d+hmvgU5MSr8OY53L8DVUezEC?=
 =?iso-8859-1?Q?7K+8QHJMW6AcsMzBxAwMbQ63cAam0Mi2XZoSfew7NbLpnRfUJ+3RDKqzL8?=
 =?iso-8859-1?Q?f/CGBa8YKvDUcV6mAzgijyqsX5Oi/+a/oEj/KCMYwaJzWRj5qViGi5Otr+?=
 =?iso-8859-1?Q?A7HXMyWOkvB6Vht+S/cHLxqSbgEYaXX9bj3VXgwrHcgxvORmsj5xaZhREh?=
 =?iso-8859-1?Q?gzK1LmCyMmxAzyuebB+GXmr8Gwrv0gyM9RNyFODx4ypdymOxe1fSN+ktR2?=
 =?iso-8859-1?Q?b8GI6TG2SjXmEldNnhJMyHa/eE4865mVoI/xW1zLRa8LqA0D33H6LnSXoL?=
 =?iso-8859-1?Q?yD+tlEgetw3iHQnLYwLO4AJF0xQNeD5L+vhwt6B1Zpe+CkzFJr74PHrUYP?=
 =?iso-8859-1?Q?4FQ8zIlZ3yl/VBFF2idHhY0Uw3qRGUZvnoWMnpuyVGdmRQmsNtHQZib0N/?=
 =?iso-8859-1?Q?K7VhNEfy8w68oqx23Pn6O3y/M1dkDzHtc5dZ3ssl30VpTaYDc/N+fInA2w?=
 =?iso-8859-1?Q?9UDiSZc8xxGr3FqI+lorGpJcFBTamrAotAJpKky5/U7Vf7ec35Etcf6K7X?=
 =?iso-8859-1?Q?Sh1zSylz//jetCw6mVoxv1SOx2z9q56ogjBzeOdf8Dx8JqVivJYYmRHx7y?=
 =?iso-8859-1?Q?Z+88+hH77Y3DwIqZaYzPOkiKaChSvliaHYq8AthBwzen9Ldrm+YrSmDrmM?=
 =?iso-8859-1?Q?uHgH2MQaRK/no98Rj/yjNmcSqy03Oi3doqAJNROGLW42CkGUnoyXrkuKEu?=
 =?iso-8859-1?Q?cmxxs2f09ntglUYmv7fOLblAcqspsZc3ldMOCMVr6G8a4Jjd0dGDcNndba?=
 =?iso-8859-1?Q?PtudYh6bWYN9ziup24IRHnhGJTzlZeMxutPpJrF56UZ3Sf8uMtRGdfXAop?=
 =?iso-8859-1?Q?J3J7HHclHQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: DNbqC0hbttT7sgHzO9Fz2GwSag+HryvwTiIHJ9XOBqnsZw9hz+DWTIdVKTqqkNuZl84ix2nnv1dnAMAO8bVR3ZKtYQQ45XIC83zoe++joW11IieY84YSa0JToSBALPSiFSn1239xEEUBugrAwZZoxiAHQh1AbKcXJmRceElqLKyFe4K/OMPpQUfzsw8vnDKT2W8j3w9ixbC8EgkTyCLZBM/sCZrcPB1wXbiBhvL6dhvMbETkUzG31hGoOwoXcs8luSKC25Cg+KWgHS8cfkvAmULytbqXlc+KHpz+sFJDWRkmfpyhYP07CJSAKiKGJQYKB25buMCwEDD6MVBMyAoomQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9014d947-4f4c-43e8-2b0c-08df687e9808
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 03:15:03.8530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rQLzQ1n2RKjiOU9FIBV/zmUVK1sqHG3ns9ONA6/kZ6qqXaByhH5UtrXZPYXOmvGG22Uuumq8Qw42p/ttVkPOtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6905
X-OriginatorOrg: intel.com

On Fri, Jan 01, 2027 at 11:02:39PM +0300, Stefan Dösinger wrote:
> Hi Julia,
> 
> I thought these E-mails are only sent to me. The branch in question is my 
> tinkering branch, most of what is in there is far far away from upstream-able.
> 
> Is there a way I can opt in/out of of the automated review of some of those 
> branches, or is the better way to have a separate git repository?

Hi Stefan, sorry for bothering that the initial test reports are generated by
0-day test bot [1] that do shift left testing for kernel repos of the community.

It supports to exclude branches (by pattern) or only include certain branches
as well. For example.

	branch_denylist: .*-release|.*-mr.*|android-4.14-q|android-mainline-track.*|deprecated/.*|android-4.14-stable

	branch_allowlist: header_cleanup|master|bcachefs-testing|.*for-bot|fix_missing_include

Can you kindly share which branches you want to opt in or out?

[1] https://github.com/intel/lkp-tests/tree/master/repo/linux

Thanks

> 
> Stefan
> 
> Am Mittwoch, 30. Dezember 2026, 13:32:55 Ostafrikanische Zeit schrieb Julia 
> Lawall:
> > Forwarding in case it's useful.  I don't know the issues involved.
> > 
> > julia
> > 
> > ---------- Forwarded message ----------
> > Date: Wed, 30 Dec 2026 11:22:00 +0100
> > From: kernel test robot <lkp@intel.com>
> > To: oe-kbuild@lists.linux.dev
> > Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> > Subject: [stefandoesinger-zx297520:dlink 113/150]
> >     drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops:
> >     .read() and .write() have stream semantic; safe to change
> > nonseekable_open -> stream_open.
> > 
> > BCC: lkp@intel.com
> > CC: oe-kbuild-all@lists.linux.dev
> > TO: "Stefan Dösinger" <stefandoesinger@gmail.com>
> > 
> > tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
> > head:   425b4e73e8e091251c49e475d54264206744e624
> > commit: f88db17ce93d59c3ab61440192fc27a9657f5edf [113/150] start usim driver
> > :::::: branch date: 2 hours ago
> > :::::: commit date: 17 hours ago
> > 
> > config: csky-randconfig-r2104-20261230
> > (https://download.01.org/0day-ci/archive/20261230/20261230111850.h2NiYQZw-l
> > kp@intel.com/config) compiler: csky-linux-gcc (GCC) 16.2.0
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version
> > of the same patch/commit), kindly add following tags
> > 
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> > | Closes: https://lore.kernel.org/r/20261230111850.h2NiYQZw-lkp@intel.com/
> > 
> > cocci warnings: (new ones prefixed by >>)
> > 
> > >> drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops:
> > >> .read() and .write() have stream semantic; safe to change
> > >> nonseekable_open -> stream_open.
> > vim +394 drivers/misc/cardreader/infineon_usim.c
> > 
> > f88db17ce93d59c Stefan Dösinger 2026-08-30  384
> > f88db17ce93d59c Stefan Dösinger 2026-08-30  385  static int usim_open(struct
> > inode *inode, struct file *file) f88db17ce93d59c Stefan Dösinger 2026-08-30
> >  386  {
> > f88db17ce93d59c Stefan Dösinger 2026-08-30  387  	struct miscdevice *miscdev
> > = file->private_data; f88db17ce93d59c Stefan Dösinger 2026-08-30  388 
> > 	struct usim_drv *usim; f88db17ce93d59c Stefan Dösinger 2026-08-30  
> 389
> > f88db17ce93d59c Stefan Dösinger 2026-08-30  390  	usim =
> > container_of(miscdev, struct usim_drv, miscdev); f88db17ce93d59c Stefan
> > Dösinger 2026-08-30  391  	file->private_data = usim; f88db17ce93d59c
> > Stefan Dösinger 2026-08-30  392  	dev_dbg(usim->dev, "Hello usim 
> open\n");
> > f88db17ce93d59c Stefan Dösinger 2026-08-30  393
> > f88db17ce93d59c Stefan Dösinger 2026-08-30 @394  	return
> > nonseekable_open(inode, file); f88db17ce93d59c Stefan Dösinger 2026-08-30 
> > 395  }
> > f88db17ce93d59c Stefan Dösinger 2026-08-30  396
> > 
> > --
> > 0-DAY CI Kernel Test Service
> > https://github.com/intel/lkp-tests/wiki
> 



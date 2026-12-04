Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388723;
	b=2z2wL6EILI9nj0LdYYbwMLQLMkr0ilCpApj9MHGUBYv9buYr6vkIZSze/p8hgtFXug0P
	 w8MrrMfIS0cryRhx3YpnIwwT7iVLctQjQZCqVmiWYygpuOvzE29LVNvdKdLcWPTPO9D4i
	 M7GXNFlJW2jN8iRZdgjmDRQ5aPOS7OOIuoXBevUaME6hdpMWs3YqVuezpjnQQgPx2of1D
	 +XaR2uHPcUKAoK10YXHuqW6U4ko4n8dlmABuuuXTi0sTyihbGdbwff8/tnLfg6s9WB5vr
	 6lgwLWpXNQMs2J11xlL+t7myENJNpIlTKR7jGigB+2BEUmEDvkaLgoRrcfmq0SvJnEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388723;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=Aaou71ohGylTK5gIHJtbZzrd5ZP623Y7Ye6dlbsOVRM=;
	b=r+T3pnQgURP5yJ+amPnHmFdEF4BWAgIIP4Q1F08PfaHrmR3VVbRyLXUTcquYh/qyrHq4
	 H+iOu8RAH4LsUkNHuJsvqE5YB3uIzoCB65mpxtAhbMd2NQVSUPYZ3gfR7ZoQh24ga6gTr
	 SeK33NGe984g9LioqYnQsf8yXdgeSeMLMlM9VZ7gYty6NKSDcpnj7EtG8a2FZbC9FZAfb
	 ScVWx0FUIZo2SEt3q7AzII0Eo0Cskb6HJ5RKPB8aZ3i30WcpHyYEBaFBwsvK8BBoBvH21
	 CnVLITeRF3PGZfDT8L8NfxbMOxVI4sRQOdUknkCzas0dzDAaAZl5MNLS3w8feu0P2Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fS7DqWw7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE21606A33E
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 12:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE21606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fS7DqWw7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388723; x=1827924723;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Aaou71ohGylTK5gIHJtbZzrd5ZP623Y7Ye6dlbsOVRM=;
  b=fS7DqWw7pzY5nI6+/RvKCad7NsIZs2UVebMrU1rdqp9OYVEXCPZDc1tW
   5+LyT02y9Cn/eL8babJuBQp1+XWW8dMD4SAjv64fYVOBR48lf7ApWa7CL
   81a3ppGxxNBT73TQZZrk3Oc2NG7kkTa9ZbZXTMFk2TkJZdzJYycHPHE3P
   2XjIjkbtqgT7L8EqzF0R2rXrKKRIiQwtBzqRpMOQc/Hsui7lD4xLLQHRu
   87xZQDIXH8iI3WUHxT0Ca5qqxT7DHqd1uSaB3holfbhzAdwmEoYJqJ/zB
   MgZtYF9YNqJY7qt+j7ALFQeXYLAcmuTo8ADaNDvxfXnpEllqfq36FWGys
   g==;
X-CSE-ConnectionGUID: E6Mo4CNBRQyPA8QG+VpuyA==
X-CSE-MsgGUID: SvCL47NATXeJKiYt+j8DVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5292017"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5292017"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:52:03 -0800
X-CSE-ConnectionGUID: Wl7AdLOsSomm6HParsI1dw==
X-CSE-MsgGUID: /OnXlokuT1iMMb4sEVZbaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14278045"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:52:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:52:01 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:52:01 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.30) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:52:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agLEKFNSIe5KD9MjkISxf/KLMoo571GjgSh3WX1+o24iQpW7FqbwSMEgYSJ4jI/3h9tl0BUp/PgJWH9iDbZgpsN7RIGMGmeUT9e/pCzu+aBOYiybURDswniT2+WOv9g/GVUXkHsdagznzhV/PNXamnuymJkX5NcpyJjrRp2av+9BoVs1IfPx4P27MknwEJUUFzZkFcKi+mT/JrX0Q9UTyGX1VBFgAeLAZRIDC5XKr9JKEhTKobxinL/XR3AOvA501tAG6l1G/XlW2mvTpCadt/We4vC11nbaeUQjA5DI1Q6c6ZTrTHsr4Fp7YjvWbvj+hxG/jLTUEalI4BHv+19OIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Aaou71ohGylTK5gIHJtbZzrd5ZP623Y7Ye6dlbsOVRM=;
 b=v5Nu22PBkarYUpttch7GLh6lugOkMYIRH8ng1QbCZ0a5GHAulNHRBjgLxPHA7er3DM6fMcOWkPSpMFERrOTq8bJYqszryyx9A7g89JH4sUgXu9m1fLsn0EcwDOeShGE0KUAdeWaAp+WOgeXvmHpDgsC0WBppowuqD9Q6wsjFZQbXLBGtEKWtRKXMnR/MvuBLoDq2Yhb9izobki4RA35wdRpJlfljonH6wYpu+N7BsoVEf2gpysYWWPFOWcHBo2veHw4ln6MqXdWnCdBJ9dAtskNTx7kxOLpC1oOTice+72zi6ZmwAih9GtrL4IyrMPnlPm2HwKlsKaqgmMHBCDCYdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by DS6PR11MB183042.namprd11.prod.outlook.com (2603:10b6:8:530::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:51:52 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:51:52 +0000
Date: Fri, 4 Dec 2026 20:51:45 +0800
From: Philip Li <philip.li@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: Lachlan Michael <Lachlan.Michael@sony.com>, kernel test robot
	<lkp@intel.com>, <oe-kbuild-all@lists.linux.dev>, Jai Luthra
	<jai.luthra@ideasonboard.com>, Ricardo Ribalda <ribalda@chromium.org>
Subject: Re: [linux-next:master 5015/14229]
 drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <axK3YaEgLbj5MlkX@rli9-mobl>
References: <20261203130615.auFEmXkI-lkp@intel.com>
 <a8041291-ded3-4042-a960-7aff3cf1c0d8@sony.com>
 <axKEmHTnWYal8Co2@kekkonen.localdomain>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKEmHTnWYal8Co2@kekkonen.localdomain>
X-ClientProxiedBy: PH7P220CA0014.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::28) To DS6PR11MB362586.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::14)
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
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|DS6PR11MB183042:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ddcf8d0-c2fe-4439-5499-08df52055e9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: aSEL9BWm3iqmQ0GQnAzK03Y/B85ievHHz0x9T/daOEfAxhKwCpxAyobeLO/XZleCdvmUGOiOdqgwaMp/D1SThN2bDNmqYZBTgcqLTpNO8aselQoHazsMxi6OmDGjiRtIm6aGmdeEVA05fjK7uKe7D9S36qZfCFM8eIXNt92KIEvVI5VbUz28+wj0qcm7U/vGcg8pq744Y+kpCHHYjhVXAkwKYzedEDyref9RN1NRc8vNvgb42zHbZ70jiQSZw586Jj9Bp3fBYITQmZ3fFM7DE85Kc89AYfveOyRYV4Bzx8ViXOrlc35vaIfuhFYJDllAGliIu0zDGeL0XZibjexcgkZOLJq9wBm57qQCRoddrHCySneCMJGecETpJCk9SjdTaxMchW7Ol06e3IdGseUZf/F5uJ6SmRp4znPAQaX8VbHbbZniIy0p5Qgkjt+Bg2qVa93ws78Nky0qnDBW5TCK14Oc9y+XtglBEq5j65TFWgevev6D5L+M6lYl9oXKzDpURcFpLrOgTq4/guNlyLdle3P99R7segGuJfyqWaaHRTw1nrOJOicET+4WgfoMn0fzwO1m1P6VYcM2X3fxVfgud+tC8fHILY8AxOMzjWhJCZ/GvvXHmGAxzk6gR68qXijS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Krd1hY8meQ100Rx1bE5q76gt1QPNSShGPr53JVdoYxXyNOCCOzBMLhueS3hA?=
 =?us-ascii?Q?SZqg8COS1ygpbg2KvOJo4OU/jIOgYritv79/Uk7URJ5tFbUJarNEjsSi/sWB?=
 =?us-ascii?Q?kl24TVFAjt0dGymky5B0/dYudqti5/03FXJ8PkjyRbnjt5DkCkf0YzBEAtrS?=
 =?us-ascii?Q?htCOgxLkSCNFzIVVKczYOT+uD1+z0z7JBW5BqxStnsZoFHtwbcNulxeUWim5?=
 =?us-ascii?Q?db61Wmnly2ciEot8HLEw/gi74zyDyFgs/Wra4ohhLmVss9/UACkeKJUQID4t?=
 =?us-ascii?Q?W4gYG4+4PAbgU4xeYZ4QbhBWyXPHq2ipxaGSIPaHl+glYkhreHiLVWZTXls4?=
 =?us-ascii?Q?yWeRHdVhF8/SMqUemgJhuIRgMXtAnuqTEJ51b/6EmwF2DsB1O2QhwnmT1XVQ?=
 =?us-ascii?Q?LqAz+vFJmqsCZc1SSJs0u/VcAd1SyD/ZmG2zpQTjkEZkMJhsa1D95Y4Wjp9x?=
 =?us-ascii?Q?SyVLYou0uYbGNArH+udeiI+VCdaCs4zOjpIbCCk0BYThLUNm3a410umpgyvB?=
 =?us-ascii?Q?QgZJx1l5mMHPfiNx+DcQO4cFIKZuzOxuGxubKNQvu1QXuECxofuQXDPm/F5w?=
 =?us-ascii?Q?mWSQPqb2Hrw2jiQusedYDRfa+mTzksxINtN8WTYvFRYCdq76fJXgg1zRWW5q?=
 =?us-ascii?Q?M5hQaPg0mU3VyxPkpn6VEIw+vfgIiKdDDju6oixQAR3SShangiRBlSLGLQB7?=
 =?us-ascii?Q?THi1zz8NvmowZOlXgb72VTSDrasI6uWBlD9yxFKsnL2OKj52CsS0hB7OB2O7?=
 =?us-ascii?Q?GkEZcjZHVHh01Rqj6XkV2xoT3PxHshKC1056FrbEyEMB3Sl3iG2MjOTwsgGX?=
 =?us-ascii?Q?ZTW5kly+OiPLMj67HpxGjpN3+x6iUhidILVJr1ZMqCC+u9PeSSk/ZNQ7nutR?=
 =?us-ascii?Q?MhCd4frDTmYTLwUcbijwOtmbsf/Bevv8UY+KxhXbRn+BiD6p8IFx7bbFZJct?=
 =?us-ascii?Q?ytn54KTPabX+74E7shqkwV2DhH6LeaQHSqKPOj72P7v0loi7b7jkicfFCI3B?=
 =?us-ascii?Q?Rs2aLSCsH/h4o4LxDYwROCj4LO4FkheUAqz9w+7kOI7P7f8qW4jXOQnn2mPv?=
 =?us-ascii?Q?aC96u21/EWUsVz5+kqwPbC3CJ1zcs6vwdpX15XTyYOfWs5UBsbfYK7a1vc1j?=
 =?us-ascii?Q?mTyrER7rkockZQO3esmayIYbFqDaadhLJgu5QBUAj3sBZOiOq0CsxcKMmJBF?=
 =?us-ascii?Q?Ta8RmNMRbiSbUJippIbD63rcFt+f+Jw3JXiPsTp40bhR0n2breMRDrst87Dq?=
 =?us-ascii?Q?jdEGYWT7V1Uj7WdWciQbv2NMOTQmmcqh/kPeyZyHHerly+SJxBnWNsrxgPXY?=
 =?us-ascii?Q?fKHQyPINOw9G+21IBS+ZhwTwd75983ShhnhrP3XP35HTOsSS6nrpZ36IVK3+?=
 =?us-ascii?Q?nrHICdqeDUSn1z5XAD6zQlVQW5DuR1/msGIV+pE7JraQU67f1GDpDcJKxbX9?=
 =?us-ascii?Q?p6zfhHng+kC2zDxPEUNAay3ztRTaWTPsTR5T5ShIRgW3ZfQFHXl30GmFOGSM?=
 =?us-ascii?Q?f6K+VWLq05gdzTh12vCy2Er3O3rYnteXwz5rrYb4wcGSG1k9P6z2uISkD0As?=
 =?us-ascii?Q?dRp/s3t02ZqWjWbBermgjWXz/IC+m1aEbPP+yJPLR/sw+gHW+JFG28VA4AMQ?=
 =?us-ascii?Q?J4M5MhXmGGQTXQxJWpoPe0DHvqRyEQMl/rHpb5ZwvxTtsHHtH13v5n8T2Dgz?=
 =?us-ascii?Q?MKZ6id671BXyBwY9QOdhFKHktR+11+7bdeAo91/oYti18ejsZiRM/WuUC4ue?=
 =?us-ascii?Q?4+HCFZ0cwA=3D=3D?=
X-Exchange-RoutingPolicyChecked: iiFFHnvzdtp65yUqyLtQsDS+OgHvks4neGHtp/6d/sxKQDcSoRbL7HpTd7X6kmSIYTEx4UkKZ19w6OmR/iECsKw7XLHhZeMH94Xl4sj6dJFgHtuEEnm3SWz+lhIEdO3D5+wIt8jxLGYHtwcj0j3MubjjfR4eiHAJkWSnl451WUTlZBR0nBqg4MF2kIDrTVguSfLUMDV6VdqF+mSHCemzOeEv3x76maRkqFkxsqhvaEjCuAocQffgx4Tlf+Bh5O+6Rf0xfgGbiA/3mNFX/saLIduTueQfRaDZuFLZzNtshqOhdHxkSGu2eXzKgRJwzECzuw3KjIaMg90PKO7tTLw9kQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ddcf8d0-c2fe-4439-5499-08df52055e9e
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:51:52.6520
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D8xH8BfT/xJsynR4RdCWpQvzENzKyZIfseFS8frKA+YsZuB5wBBFtwAkgNDLtaf8yFl2pdq0DgPY2zMsnCoe7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB183042
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 11:15:04AM +0200, Sakari Ailus wrote:
> Hi Lachlan,
> 
> On Fri, Dec 04, 2026 at 11:43:56AM +0900, Lachlan Michael wrote:
> > Hi All,
> > 
> > On 12/3/2026 9:07 PM, kernel test robot wrote:
> > > sparse warnings: (new ones prefixed by >>)
> > > > > drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined twice
> > >     drivers/media/i2c/imx908.c:1143:9: sparse:   also defined here
> > > 
> > > vim +1142 drivers/media/i2c/imx908.c
> > > 
> > >    1140	
> > >    1141	static const struct of_device_id imx908_of_ids[] = {
> > > > 1142		{ .compatible = "sony,imx908" },
> > >    1143		{ /* sentinel */ }
> > >    1144	};
> > >    1145	MODULE_DEVICE_TABLE(of, imx908_of_ids);
> > >    1146	
> > > 
> > 
> > I believe this is a sparse false positive. Lines 1142 and 1143 are two
> > separate array elements (the match entry and the sentinel) of a standard OF
> > match table, with no duplicated designators.
> 
> I was wondering, too, where that warning came from. I guess we can ignore
> it for now.

Sorry for the false positive, this looks like a sparse issue and under fix [1].
Meanwhile I will update the bot to avoid sending out such reports.

[1] https://lore.kernel.org/oe-kbuild-all/f9fbbbb9-feed-4932-a725-7e63a5c0a53a@acm.org/

> 
> Also cc Ricardo.
> 
> -- 
> Regards,
> 
> Sakari Ailus
> 

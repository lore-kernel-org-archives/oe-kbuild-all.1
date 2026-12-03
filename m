Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264922;
	b=l2bg8CrEJBtzFupD7Uk+vPs8NtryxtB9uDKelktHbw0uwV3LORfpP0SmvuwJlYWOZIdP
	 +GRG/WPvBryJatXXh0LoDx7l/WflNL8cE5iBgB7i7QSrTjT+U4r1mRXXCmqFslVQb4RFV
	 tlpYLvmriTDL0qVS+ZPEwasOkAXYKdfMeK3Nt80xmrsTnA3lNgOnf/BBdaPNkLDYoZHbd
	 /gYiorvh1Yv1XtduOksI/9to9L0tmfR5NMEgWq6wmdfOZiMzje5goTD0ggt8vZgNHJivF
	 CB69lkjuSBwxBXqcpKg/wT//B8WoITK2/Pa3/R3qD/Ftk0Xu5Y0Nzk98/z/OWbEoNtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264922;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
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
	bh=1RH95MFI7PPrFIy6nUnfST0t6v/dhc6mysQ55FXI+mU=;
	b=5r4+ZwwMp08k74IG5UlP6ordeYszT2P7IkHTQbyGQY0X2ew56kQvMStH/5asjePfNGac
	 e75ZI1oy8YNjN9TWIZzQ2BvELU8aitfn+q6zpztEPn5j/JzA0pu5jP8oVOn6qcBLMGdpj
	 Kk+36Ol7EzlefZ9Me4t8SjTXKFrpYNLlJV4ljjRnkI/+m3q6B10BmzFr92hM/yMFEZ7Gu
	 H0cKjbimaP8BK2T26um9ecCuReYbx4FAo2CWy2dX3ucM30RMD8ioXhDH8mm8r9o+mQ0tb
	 dnkVlkOO9QuocOmC1l6TtcAE4h9EBj3v3Ji3Cld5VYNfDaJngJkY5BJULIHZJbFkcgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HdxKrtTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60863606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 02:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60863606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HdxKrtTm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796264921; x=1827800921;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=1RH95MFI7PPrFIy6nUnfST0t6v/dhc6mysQ55FXI+mU=;
  b=HdxKrtTmBJreCaD89Rmle9/Tm8qdC19187C1zboh/eOH6zVFQVogUmgD
   zBS+1dfOpOtYdUFHUygo7IbgqZmcuyhb3ydydXuApzwUzdYXxkXIgRKX2
   7mvDVtiXLwoWo3y2vknDyX0wx/69LYzXIdsD9lUFylyX9vAOVRMOA4xQl
   aKu53/+91OSrLY4xUncI48sRRhd/BHWTsD23lgacI6LvnQAB/SISuiDTo
   N2dz9xfoD33fs4j5zzDLuUOUpwlMDX3S8fzNqE2vw2e8w5LsFHWmlP8qu
   rEYhWpW87I9Mgdb4+Abwy64cFC6vapEeuKjuPOaeWFbUqPD3fA3XES4Oc
   Q==;
X-CSE-ConnectionGUID: dmUz3eUsSiq1My24DZ2+cg==
X-CSE-MsgGUID: e9ZxjVTsSCmsRPkYjW7eVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5123712"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5123712"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:28:41 -0800
X-CSE-ConnectionGUID: HLj0/MuJRba/x6l0X8Powg==
X-CSE-MsgGUID: gxkJhs4YTUmKMaiwxOepMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13932105"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:28:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:28:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:28:40 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:28:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DBpiYaWYySPAOv4Ze3ySLd73OsXjQW7NF7IEqCWvSvb/rzzJC7M22iOyncK8w4gSa3/HDvN2lg9sUg8BNvlMTf5CKymll8OsE2BXeCMf2VmyLLRJudEGwze5xsdtqUzHC1wwTybcSaFRjUxxYPH3sCo8PC48PbwoLZEUWbp/KOddshFVGNcRwXFPXJg4JpJ6vTVWuN+7q+R8mxogvyUkL+pdtvGYzlTJKUjrxjcyCacw7eCEPQsOUO7BeYPKAzMMfXRCfvSNDA6q190DEsnbLhMB+MrDYGeGpqMHL03jckhyvcuHpY03xWrd5y7M1/I6hb1fRmo973dNEeO2VPwzQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1RH95MFI7PPrFIy6nUnfST0t6v/dhc6mysQ55FXI+mU=;
 b=ZA2INBqPqDAowDuTm7sZe6+E79c9EZfzHvTnErJBs4spaKkKoMrzDVBHD09KfK9s0s/23kB/ILfTIhUEPRt9cys3LumqZ182vgaX7QdPxg4dsJXXwemT1UvD4GicCadmqK1HLDv0DxHXTzcGWfim8OT/Obso4lzSq8wFCHC8E4O0Htuy4WFPvuNEYMpaCnMt56fmoK+yBEwE9lTDq5ilvGNjBaTzfJr/dXgm7QavU3Y5RMyfDEcNReBs4yINw57xUDaTILblO5BBmZ+LEF0SVQj99efQm0+G40fuQcaUIu8AsFIiCDhFusnhIS4x/ZG2/SibRSjFaj95LUuJMj2T2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 02:28:36 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:28:36 +0000
Date: Thu, 3 Dec 2026 10:28:28 +0800
From: kernel test robot <lkp@intel.com>
To: <cros-kernel-buildreports@googlegroups.com>
CC: <oe-kbuild-all@lists.linux.dev>
Subject: [android-common:android17-6.18-2026-06 2/2]
 lib/crypto/tests/sha256_kunit.c:37:21: sparse: warning: Initializer entry
 defined twice
Message-ID: <axDTzByu1KteYU9I@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SI2PR02CA0028.apcprd02.prod.outlook.com
 (2603:1096:4:195::8) To DS6PR11MB362586.namprd11.prod.outlook.com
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
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|CO1PR11MB4867:EE_
X-MS-Office365-Filtering-Correlation-Id: 6896b507-0839-4020-7614-08df50e52237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|56012099006|261026121527099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: A8U++KC+h26itKxFnwgklRkVNcuwlkm89OQVokc1fMzOgc/S0vcW4BWLPrDiLDIsZtKBGCupR8IWDjPZtPK5YbO7i5lLWzyUtGZ/wvAeT0TjildJEuhjbd4255AlFW3RkoLB1LRESVlwAxAlYHkYCUvYHsslGsgFBCblkNLRgCVo0tXVV+nEH3HzghnFNh4OmLnJkPvxN03K0BSkBzguuIEsc4H86gDqVNx9vA2PBvvdWu4sLJutJhF2daQ2cbI5nNZZelnCEVoa84c3S5knFk0JybMKttUt2XJo9jVDwXLWNol6MirHdBMYT2uLfg1C5VbQ+kw/j9Me7ACqtcmyOLEN+y3IfJlUHFtcL2+p3fPBKdE62UMwHtREUTxgsAzwzx5KoAKnhUPVejXVv4pjd1MXRL54J9uHzhFcGbaY0ENy2qm89HR54RoaOhgPbofpsEBEFht7Sd+1SH2KGOPoWbAnK5WabnbpRampGyacm7ZFm4jzE8+sNgmg/zEvyX83+Tq9/dmU261GYe2KjvrRTZq45e8UDAVH50uO61NEP9NXi15xd2p4GrCaEnlmV/lt5PQSy52mlC4mararmRyh0ToaigLnjAwSrZ4HuDdgI5ihE5iLQbshgUsgk4k5cS6l
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qzzwd95qwgQkAF9+aQm2xyygQVb3D5mzAk98y5dc2Ra1epZqnlOe+W9gdC7J?=
 =?us-ascii?Q?3WjX/f6JDs/ZDcl1UAK7j0El6YaZ7rhfbPGiswBJx6o4uqN5cF7joe3S0u2Z?=
 =?us-ascii?Q?Bj9Px9BnbyniIANGdIIHnJJFKMa7E8n7AwduQMTVJ4TWh97us3A9A77pT3EZ?=
 =?us-ascii?Q?XzVclJnStEGJMMgQRZUxAJcdZ6v90AdrJxLyB2cycdJwQKTjrHU83aYK+vpB?=
 =?us-ascii?Q?jmJAzuLvQJmuKpZjCLWQtIoZ+PpVmvjz97DdeZt/RKG9bd48bPxkkmk+vIZ5?=
 =?us-ascii?Q?VBefB/MPTocTRtUKaXRpTgfG4kO4ZgthBh6ckQ/65iRYHTFbgsR6tewktBC8?=
 =?us-ascii?Q?nS5P+MIRoDpsuJ60kiDbX6Drnh+KggtS+uf2BgI2WxY77aDJ2X0+Pe2xC7s4?=
 =?us-ascii?Q?atmWXHHMHPApkus8o+OsrNco8W1uDNVLeQIbF+JBKuFkfh/P+07sBB0dAJq7?=
 =?us-ascii?Q?3t/fedpDTJJrNd6XP7UXmf9qREls4TVVO4ICSDskTvY9JsxoGSGMBcq/1y87?=
 =?us-ascii?Q?hruTGCdK1lnF89vTd45ALMNpM+3/G8FW5MAiLpNhIn98ayCkYzlGmt57bgdN?=
 =?us-ascii?Q?oF+Uj9FkeDIj7OeqiCHJvP9VWNahiEPKNzPYyLYi+frZEuYCYsrplIYYNn9r?=
 =?us-ascii?Q?bDC+9VCd+nLwGg5mub2rpmX11bFWNMB7exStQvYLul9pyYjNcC9r+p1JjaQc?=
 =?us-ascii?Q?N0tHI96jI1RnPo/3Jqw88qfpKCWyCyiGgh3QUP6UOqR9sykDxCp9S4pkwPSq?=
 =?us-ascii?Q?t5p03xPusECFHZp5WdrzQIW74PBQeHN9HZ5rOy6CB3Z2r33G5ek5cGe1cjEN?=
 =?us-ascii?Q?6NWNwPp8eJ8LALHn6xxOWwWzvvevGsQ9BZnlF1AC3P/XsoWPiyNEjlILJQ90?=
 =?us-ascii?Q?AUYHr3d5KlUctXegNdTA2ozzxxSeyh2A2/JTv1/Pq3SnY1vhA3Rh5PLnKpkM?=
 =?us-ascii?Q?olac3Lgx2li8IsDQt4LIjl3aJ+vEvgz0XX9eI+KtSdfFprthdM14FViS3yHY?=
 =?us-ascii?Q?uKj1pJpesuuWv9GxesTObUAsziCNcy26DpV0qiOUcW9lMR1DguFVE4n5fwdX?=
 =?us-ascii?Q?R114nDvVr4++MbR6RNDrHXAWFj+gk1SNtnOGvU7v02Gpeqsgt0aThA0Qyh7J?=
 =?us-ascii?Q?oKBeS3garCIa2CgU+XqAPxmL3RgvIpwXOc6EV2Cs+7Ee6GmkEwOyzVsOI9gx?=
 =?us-ascii?Q?DHoIeAUyJo/CnAnSX1UGUO8EoA15KHpdS+Dz2+9arJ2y1198AAK4cLFeNybr?=
 =?us-ascii?Q?Tnb8oOyDRU38INoNe0UK5BU8i8nEPIID2DQoCXWC/SIi3y7EuiYQ6FAXlP+c?=
 =?us-ascii?Q?askWuOqFDHcDKAHciy8GfSGDGa1Wl8nEDQWDkpPjgous9gq49Dol+hAEs9M7?=
 =?us-ascii?Q?OAO6rqrYRJikVWsWZDShdYeK/mEUCTQY0/7pqE3c7qvSOsZklI9SI4lQw2WS?=
 =?us-ascii?Q?uxyFdYbnjusJBFuGvL4qurNKvMjFnap3sYqIBC7p0VQpXg+vNaZEqMFF2VDt?=
 =?us-ascii?Q?VX2SpjQ9B0zaQZH8xiBvJWtXROWSvgAIpXVLGHD/HtxuVEwboYC3d90s7gKf?=
 =?us-ascii?Q?9cg5wkPo5SpKft6+SLXcueX+AROPGTCJx1SyqoF+EshUupsAZKNSbuf4upHQ?=
 =?us-ascii?Q?0U+1iFJ5fEi1oJHP4vpWZx/uR0757QemkzYe8Gc/vj8lkGFnsbrqO9Hy4sdU?=
 =?us-ascii?Q?GI9MpPTws74El3sa5Cy/rwwB8gPI6OtWxLAwLZ+Nl5BOYtSkxwG/id0Zpax2?=
 =?us-ascii?Q?R4RCsZggoQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: cKsmKWe7gfzuvf8H7PO70Jb7DF2U+B9CbpHnL+69EbH0UmBTTVvhORI4jkMtaFRhEqtUGFeQYSQyzs8dd4hB/+HM2hsAVxZGs+LUbzPxyV+GlTWh2pa5zxNFFTLL6wIduKPjGJypAwflb2eLJ/1cN6k//ek+bp7KUyAsYod5Hm0D887IDd7b89/sweTk91ucffJh8HpYV02UNWGsYPdJVZVlCOevSDJyOvwZs6QUENwpd+xZ7KO9jdztPP67WF7xB7rCLPd9wko1R403omza2Ep8m+jqD22MBegHfE/BQmcPwiz62bRAZ5/Buaa9OTiNIvNCheshuVnDvZLEVNTUeA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6896b507-0839-4020-7614-08df50e52237
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:28:36.4373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qkIqPH/paS49rg6QYLQyL7YGp3nk96Y2g9oLLLbqOxJYeYO27fODiiLTgwomkQsMMvKQX/0P+H/PHvwlwf6x0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
X-OriginatorOrg: intel.com

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-06
head:   20722089a295c92da5cb2a54c07bfc667f5b5427
commit: 6733968be7cb0ce559c755f639c41629fa11761e [2/2] lib/crypto: tests: Add tests and benchmark for sha256_finup_2x()
config: i386-randconfig-r2309-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202203848.vP83RjCx-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202203848.vP83RjCx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6733968be7cb ("lib/crypto: tests: Add tests and benchmark for sha256_finup_2x()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202203848.vP83RjCx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/crypto/tests/sha256_kunit.c: note: in included file:
   lib/crypto/tests/hash-test-template.h:85:25: sparse: warning: Initializer entry defined twice
   lib/crypto/tests/hash-test-template.h:85:25: sparse:   also defined here
>> lib/crypto/tests/sha256_kunit.c:37:21: sparse: warning: Initializer entry defined twice
   lib/crypto/tests/sha256_kunit.c:37:21: sparse:   also defined here

vim +37 lib/crypto/tests/sha256_kunit.c

6733968be7cb0c Eric Biggers 2025-09-15  29  
6733968be7cb0c Eric Biggers 2025-09-15  30  /*
6733968be7cb0c Eric Biggers 2025-09-15  31   * Allocate a KUnit-managed buffer that has length @len bytes immediately
6733968be7cb0c Eric Biggers 2025-09-15  32   * followed by an unmapped page, and assert that the allocation succeeds.
6733968be7cb0c Eric Biggers 2025-09-15  33   */
6733968be7cb0c Eric Biggers 2025-09-15  34  static void *alloc_guarded_buf(struct kunit *test, size_t len)
6733968be7cb0c Eric Biggers 2025-09-15  35  {
6733968be7cb0c Eric Biggers 2025-09-15  36  	size_t full_len = round_up(len, PAGE_SIZE);
6733968be7cb0c Eric Biggers 2025-09-15 @37  	void *buf = vmalloc(full_len);
6733968be7cb0c Eric Biggers 2025-09-15  38  
6733968be7cb0c Eric Biggers 2025-09-15  39  	KUNIT_ASSERT_NOT_NULL(test, buf);
6733968be7cb0c Eric Biggers 2025-09-15  40  	KUNIT_ASSERT_EQ(test, 0,
6733968be7cb0c Eric Biggers 2025-09-15  41  			kunit_add_action_or_reset(test, free_guarded_buf, buf));
6733968be7cb0c Eric Biggers 2025-09-15  42  	return buf + full_len - len;
6733968be7cb0c Eric Biggers 2025-09-15  43  }
6733968be7cb0c Eric Biggers 2025-09-15  44  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


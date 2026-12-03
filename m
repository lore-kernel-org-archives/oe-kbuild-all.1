Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265236;
	b=QnDJZTcUkUWBr3gK9OrA65DyX32Ai6RoHY0q4wj2ycYaxHTN7E673PGonnBQ2wba+oW0
	 3rVn1ej812tY3axN1OwmIWyXr6nIgM6aDsyReXsUVMyOd/JoiOrsoY2FgFnor4sWa8flD
	 dYcjVmSI6oqgXK/6Dw7ZRi3YKjZddmYsMiMhPs07sysLfvkodIWfQitSgj0WxJIP+MdhB
	 capGYD+N+t0ARAi99TQSgb1ZYVqnfYlz/E8pSo0bFHB6Pjwi/uevYW02ycbpjWO2a3IYb
	 bkAij3YDekLnYXxlJskHqcWRVCR9CXpC9CSWALG3PQwil9YSN0in9Cx8HElWKDWYrUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265236;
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
	bh=pnLpU1WSf0Xwd8xCPXrW5a7cUu3SiWutve5Fa4ej37s=;
	b=DO1Xr0xrR5t8OduOrBi2hZ0JXnL8st/+6FS50eZVfTyLM8aDYaYcXmQd50O4cUhA7+aC
	 lvTRSSQCoGdT8RQ8TdPxE3wQr4RDMvPLSKBGuhC7PRVYQtTQpqR95kqZCJJRwEuBAP8pl
	 salemsxoGOrbzCcFhSAzUwLSuvs5XgWx03eqPGqp+PcL5prTKZYMPso7hUIReVoHZUsnF
	 od6cTPjQW36bPlVuqSqsgFU++X7nlfkeJw59uzRsYUG5RXLpRpFjsgGKD4wIvC7ucSE5h
	 DSKd7FSP84eZEtP3wrcE01orq2u97dNzQfuexghWUoD1yTWG2FTS5XIzCmeJQ+opNUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lf6Dqgcl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F194606A32F
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 02:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F194606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lf6Dqgcl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796265236; x=1827801236;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=pnLpU1WSf0Xwd8xCPXrW5a7cUu3SiWutve5Fa4ej37s=;
  b=Lf6DqgclMY3VUD3PHiZHl082ZIqOm7LrYGsC2AkpYVwF7sXvDmUS2GTw
   WEE5X98XGnVRhxLpvQoSUWvgn6thRj+1x+lEbdUaJB5tgqTW+gBdRudKy
   uu2TfHHXOIsTRbDNSm5St0xd+utBXYMsAkqoJDWnDcpD3ZDlmU7x6w6vV
   hydoEb/J8PYMJX57shlGMwmvOaFyh+sUn9mrNqrcdkb897qVGyrdiXtRR
   fUVVlIRQWq360Gu5x/edRB76v0qZAU9ICMbvDN/FLS1QdcmC8zyLkbcb7
   sIeHaJrJ6MXAXh+KLrG39YMauuPRLyrduppSLEN7gVDbPAOoUaxRkouXY
   Q==;
X-CSE-ConnectionGUID: 4b+dDU3LT7uUO0B3ahSI+w==
X-CSE-MsgGUID: M/Mto6ICSUmqriUMkf9FbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5127269"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5127269"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:33:55 -0800
X-CSE-ConnectionGUID: lcQqB0OHSyuD/MFKFyxwKA==
X-CSE-MsgGUID: dBewFdKQQ/+fi9Uo6dcXZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15426084"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:33:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:33:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:33:54 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.24) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:33:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YFj31iwY1wJOk4wVVuEMFfuEjN1HFK4HhFWsQqtUGq/kslqej6ImoOkM8vcriLUkSzmkg34GYG3serQyPhQHQeyGQSxtjN8RmMber6rdy8bmy7LG1l5+W9IFc0jpazoZxTh7nAWw7kBPeb6PRWvhxtpZMQZ/7Fx/Qtp9P8cqVNdLDmYE+RC+hE8uAu36BPkieMKCmiHM+1lrd6t/0j/rx4L5QUa52jEb/K+cHjsrY9GgqVjUUK4qBm30209nIs7Pfyn+MYFp0k1EsDRIgt1AGnjb9b9ablm2aenVScAX6uvfuT3xBZf0BnL2FXLNb7DtGwv8jKSlAADcO773GnRdnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pnLpU1WSf0Xwd8xCPXrW5a7cUu3SiWutve5Fa4ej37s=;
 b=nWWgKq1iNKlpKUw3jRJIp/wJRGBUKvtF62XUqVl8+Awn1BXETUZBSbaMHc6H0svKQ/Wn/olg6ztwj3bZCzQ8zBYraFjlsqo8THHCrhO6+ZM54ksQTKVI+JPBzFuwIPIPkm/MmYVcrq4cDOTGx6xGyClQi1QPED+UfqTaey1z5va9Aplo2j8bkZyPS4K5TvXSa8rDyogYPvhwmG9BHeGIHNBbM229Vzy0q+XkbDBo5gRNUUQieo/wRt0vLhCtCMFIt0KIg7GsUte+ZZROvaxdlF1qYis53IPHM8evBKbAu5ihNMfDrBNeCg/joITkdZZyiSnz/wBx0E8DignIPh687A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by SJ0PR11MB6768.namprd11.prod.outlook.com (2603:10b6:a03:47f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:33:51 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:33:51 +0000
Date: Thu, 3 Dec 2026 10:33:41 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
CC: <oe-kbuild-all@lists.linux.dev>, Florian Fainelli
	<florian.fainelli@broadcom.com>, Dom Cobley <popcornmix@gmail.com>, "Phil
 Elwell" <phil@raspberrypi.com>, Alexander Winkowski
	<dereference23@outlook.com>, Kieran Bingham
	<kieran.bingham@ideasonboard.com>, Juerg Haefliger
	<juerg.haefliger@canonical.com>, Jai Luthra <jai.luthra@ideasonboard.com>
Subject: [linux-next:master 6045/13776]
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c:511:59: sparse:
 warning: Using plain integer as NULL pointer
Message-ID: <axDVBU7dXybhKVB6@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SI6PR03CA0006.apcprd03.prod.outlook.com
 (2603:1096:4:285::11) To DS6PR11MB362586.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|SJ0PR11MB6768:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c3787c6-ef58-4d30-22f2-08df50e5de05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 8UJ6eULJ0/els7bDwPS0ubxoSHlMa4n+A6VwJqwJcEC8sGFdFN6sesK61GRKBUMIQ++cbZ8pjMAkxjiuW4khYZY4Neykhs7lPd4OmI0TSWtDGm/dwQjyrJ9pLo3Xsg92MwvxtPcE43Pmo4JHl9e295OAYI4MjTR9gfsLPlRuoL3FYbicPYCssorjnmZu7dYfgQtDtckoufCJzKrgwFwAGm/v2OhkOkg/WCp5YrX8bc5G/qc+jOuHTvOKqkjXmiFL/JxQgsLYxIdaJo5qjfcPIZhb50fwvK/rBzc5/3DORIorFdvTYe97TkYrE2YRmQMeUFGder0Au+ctELAbLDUQurdL4Ia+5mBwD2fX/16sTALLeRHeBwhHSPizRc+pPkR5FMACvsnMcH+984ThTpOdF9loYd27tJ80C7qcUCKM2CdtZtFWyNcZsA3yjG3lMrGXqefhUA8Ja57WkVIWDEpvIhNjQhhr0xa1ZTRBsbuMA6sORdeEw1wdLC7XcdxbyZT53EGa06N12T8uIEIdl4+SG88C86Em/3zwAp0qVr1Mw6ya7XJg0B0NZyutiLAadmO2cKJhPcFFegEbgokJkZCC65XgVlab5sandEaK8+0FtSw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3QuO9r/fLtNTmv7jvyuH10lK3+p6qKa6tH0ILh2rgVyBp5MWmwN/NbR+YqrX?=
 =?us-ascii?Q?NMLATUQ5K7xI3ANf34yGWRKZlOq074tLxuOZ+OnhygvaM7ejlutTopKY6Mxc?=
 =?us-ascii?Q?VvpEgG3DmBPG/dtVJP6IBj9hXAqq70kYehvm7XXrkgaxtpMj9BEtji44nAmD?=
 =?us-ascii?Q?OBZmzkoZheUUdK1zAMK7viGQSM2U1ob4BNeyqAqoEXALF0/qe6IT+XjMOqtO?=
 =?us-ascii?Q?rvoXdP1SZpjhVuOtME1SqT406QNcDIbabK3gwNbCaNiVc6ghYiekIjHXT1TY?=
 =?us-ascii?Q?/BstQFmOjT9vQMZMGeENdH350i8fKeSpfnzIZwQFch4SY2H1kGn0NkWJTps/?=
 =?us-ascii?Q?PgSuusb/1CYdHmFUATHs3rXoyDrV/bH5SXGCG+f0A/8A78FX9ujH/cSt0f97?=
 =?us-ascii?Q?YKO5ls+3roGurXY+wYI2mzdhMHl2Hu/thmhkbwm3dm6C4Y9DoqxYEpA8xkgy?=
 =?us-ascii?Q?YIYFirEgxe7zNXeNtEKr2DMft9EYiw9LBQn5h99UneWtVEjiG9ImRB5FdrDR?=
 =?us-ascii?Q?Z4yDmgDaRWTELnKRsk+LpPGypy1hnGiJS45cS4MPeUbEOESD4YvwyarGrEAO?=
 =?us-ascii?Q?SKOPLJSWRYoWgHBaUWwe/LuMOoMBxokImA1KWF3vAtWn3IaiURSuuM0t6ne5?=
 =?us-ascii?Q?myo+e6xKDKshue9lKhbrcwKb+pxaIlfSvPC0Jz/It0PuK6fAw393cHMzcPwQ?=
 =?us-ascii?Q?piixUzlGsAg6lR8WB9XsiPFb1uz4ml7jl0Mb/dxnLelKRePHkKrz5brGNn4w?=
 =?us-ascii?Q?eOjF0YfkOKuRFYlJwt0xP2YzWgUps+FgZVTt5bHACsECs27v1HERh+9mPlvB?=
 =?us-ascii?Q?Hsxf6QIzp88iIQ0zgD4Hi8yGjI4S2vGrWDzjI6a9MJmJQ3uZ/VuxIQGOBs8f?=
 =?us-ascii?Q?+4SN2gumFfOpjuT6A6RBZx9Hp/Fdg5vUJlplCkFB/8zgWwk7fgt51ZvwhknW?=
 =?us-ascii?Q?NmbM9d/F68V6CEbajQNp4g0fYS+kxBcjIypIaDsf8R6fMCtNWKA035UtXs9s?=
 =?us-ascii?Q?Tme1fjB/xzgYyuwidWU2lN/nT1o0psedKCQOo+8WFw/DaUPyQ8MV1eo6/xWL?=
 =?us-ascii?Q?tCyt0WqIYlV+KWZEtnlPiyLOm8PYqa9P0PkyfSNrgvU1wOTSaoISeM/w1ZTL?=
 =?us-ascii?Q?zHqVSkuu8KiwOJilLAx/UnpMu+9rSIXjBYm0Z6YRl93zTDL1+aPkKY7H7Stb?=
 =?us-ascii?Q?LzIpOEfJsTA+4YxO0FFEpOXGOGX4I8MnW8oZgJM4PeW7d071SPLhNhaL9iDq?=
 =?us-ascii?Q?iFJ7ZLNAS6SLjTOlrojucrpPE2IPVvJS3+nBTcVk3w73KHgqE458fdO/vEC9?=
 =?us-ascii?Q?o+Me7h34k1Vw64ZC+IykdjnwNhw/g1Zs8o11MwY/NABP+DdpDAMSlAkyaOyW?=
 =?us-ascii?Q?2s+Kq4TLtWRD1yCTae5xFIRwjTm+YQxwkVYtQJXVuG2ZshGA3ASu7KN/4c1Q?=
 =?us-ascii?Q?npFLEtBelGlzWOYhQdzdRLJ/STzpESPupi8SjrV4LUbbrVPs1I21tAoyyWZr?=
 =?us-ascii?Q?l5HMl6SbwDuaFhk2lY3QyBcJGmDT/eT7T8SeV1f9tSyR0SDxWEQRRIpgKyf9?=
 =?us-ascii?Q?GgSbBvBElmyNAmJJ6RCsHk3HaACJpkFnEnc+4Sy00elVMj+fpMWLgmzEtobz?=
 =?us-ascii?Q?RFk17dO+N9fvDgPrIU8sqYdtpbZcP5RoyvppA179RadWHhGjI9MwU0e3lBGJ?=
 =?us-ascii?Q?mB1cPXEka3SYNdYLVFodWcecKtO0rAkeR3G5hJsC9Yn5kst+wVAJQSFPG/sD?=
 =?us-ascii?Q?F4JLipr1uA=3D=3D?=
X-Exchange-RoutingPolicyChecked: W6oO8v+N+Pu7nLBpNQ7yCsvvHrtckiFHpjLZkpweJwITgRvldaPZrHbHhivojp4PsOfZOVS+t/07ZMcD/3TUVQXLq5twsQlQqEFgU5peQUCAdO6jv3pB88o+OA89lkshQF7Tj6dv0SNyET5NtCTLrRO+1YVQ4S/8cMRqnW1vlHQlzGERPhfUpYxqvJv48eNHzoWjSnHStkNW+MfztbUvy1FEbdZtd6sLcSYpMnsQ0oUBwjb22AbR4EeLI+7Xb5tk4OO1jS3BHAdL1X0AIk8EkuAVfaFDC4nxOZI/rDLdFB1xI8+utgwtUZr+ZxhNcpsHKijIC2gp5zst2W4HRmgc2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c3787c6-ef58-4d30-22f2-08df50e5de05
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:33:51.3336
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vEPeahBJ7xtY5GOGYmhp2i5e8EsiAo+DmmmiTwSvd5hNs9hGprmFfhEZVrABPVTwxbGAaS1QtylYTv5XU8KRKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6768
X-OriginatorOrg: intel.com

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 6e0a8f1a83473ae9f2a61d5696239464668abc3a [6045/13776] platform/raspberrypi: Add VideoCore shared memory support
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202053807.uwQze16e-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202053807.uwQze16e-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202053807.uwQze16e-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c:511:59: sparse: warning: Using plain integer as NULL pointer

vim +511 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c

6e0a8f1a83473a Dave Stevenson 2026-11-12  504  
6e0a8f1a83473a Dave Stevenson 2026-11-12  505  int vc_sm_vchi_client_vc_mem_req_reply(struct sm_instance *handle,
6e0a8f1a83473a Dave Stevenson 2026-11-12  506  				       struct vc_sm_vc_mem_request_result *msg,
6e0a8f1a83473a Dave Stevenson 2026-11-12  507  				       uint32_t *cur_trans_id)
6e0a8f1a83473a Dave Stevenson 2026-11-12  508  {
6e0a8f1a83473a Dave Stevenson 2026-11-12  509  	return vc_sm_cma_vchi_send_msg(handle,
6e0a8f1a83473a Dave Stevenson 2026-11-12  510  				       VC_SM_MSG_TYPE_VC_MEM_REQUEST_REPLY,
6e0a8f1a83473a Dave Stevenson 2026-11-12 @511  				       msg, sizeof(*msg), 0, 0, cur_trans_id,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


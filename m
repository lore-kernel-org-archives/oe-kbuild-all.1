Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265361;
	b=khuzk6dfHwxbjpHQXW+jevCS38i0dgk41bd3bXdirLAjh4864BkYXef2pJ6mtlHzgP+s
	 q60p+9NgZAtZgjMZNGhlOkcV3A4Ivv/HQDoxQzIMSeP6Pp9X6dKDjlPX13ZknUFTVRYZo
	 UBw5RKFPDWymjWQWrw01Sp9I59BXJWBUT6srT0nFBaZmv9VBaOB/QWN7DpZnxkfOULqwU
	 +xkci2Zb8404ASUEdxCnPw8WOf8ZU22c0XjC2R+BzNRpEFBYnaAwCrGuXYcNzxFttvFJJ
	 zj97Mpwzh0vGFfQ/vaCaPkZro1CQ9zrJdgKkqnx0nSFiVGyLPBGuKubXqeFedXikKPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265361;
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
	bh=JgdVhYngTjsrR5V+cRyGlmHPn6jjvkkjo60wVoUtKQc=;
	b=MD8qmRrl5i3JkzvSobd9/xeZcPEa+s9897mQxb2X4FFwEnQ9rl9WimUMKnrhdhOyOGyf
	 aLv7MFSJuMXNP6B2u+iAulZF2ArDOTKunX79F6pBTt/nnkK/VLVDeFar7tjdzgnKMuBwy
	 x8iNTedRUntgf4Ktbg3MxdS4xJFsUkmj3qYmHNS+GaUAyKI9HEAkVtuI0LdaNC8DEsUbp
	 EavA+XSmx5alqQ4wBEWilPmrDBGiWviKvqs3MqOIFLoPwEPv7kGtYETwZhx5c1slHDh6J
	 Z8MtKUm7IOl4KSXP7HabhOqzv+EPkhvC9sk9yYBIs5BzOjazZNyRfhUCP4D/qvhnidQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QjJTnraW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D60606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 02:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D60606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QjJTnraW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796265361; x=1827801361;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=JgdVhYngTjsrR5V+cRyGlmHPn6jjvkkjo60wVoUtKQc=;
  b=QjJTnraWDpo5JN5fVKbBQ49IcZ3pfXmVgx5IL3xkdIqOtwFcdknC8X9+
   rdia7H+bO3pKK7Shrghi5HQVycK0iJWjVibI2QefKsyStK/VvA8uGzHaN
   kHvtxCEBHgvQ8EP7427ffuS0xhpK3mTz0jVZXB7eU9UhjSCXyw433Gkh+
   yZbjv06mC6M0VGTw+yHtfEW1On6MF20i9bmGOWmmiwLIc/xysTMlEoLoV
   Pc0FTWkHb9LpqWhf7YljzSq/yZZJl50RfdjHliZhRE/RHC8gJeHozxgoA
   5U5QYk7iDbViJUztSKgs35/5UOcfLQYbRsBQMhLf1YCbSbKgtvNGG5xxF
   g==;
X-CSE-ConnectionGUID: IfcO3sdHRfmRzVfsunAYxg==
X-CSE-MsgGUID: uhc/LJ0vQW+N6UqG1pgU4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5127460"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5127460"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:35:58 -0800
X-CSE-ConnectionGUID: vCBJmc3wQby4DXQ/B3hxaw==
X-CSE-MsgGUID: nGLgTcPCSpW5uNK0elWqBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15426685"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:35:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:35:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:35:57 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.43) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:35:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ssq4Nf1YDR04dO2MHEeXD3xIoPrGJSYXWAIELZWoSMWr6YcPjjJhn3cxNosEbMj5Xu6bINscrsJTJyGOkVcyFQQ6WXhUwWlEtOgGuQhe6s0iSZE7KA2KMXAm5+qj2v31qeFPDgs6ceqmj/UE2lNl94BwYULcTwQRZnkn3QyQPuZy7yiAljlNd3wcSty88q3vT8A00swnpOV5F+KdOtlpixHbKt1yIx5WZu0HGdDZ0ZELhwXq7Ql4TJ8O6POdKONn6K0SnQeCowV3y9uGBT4FloR2e3RzivKWHFX6gUbEKKX38HG86pmdoVXKbOAkCM06FbJC7OQLPoETqBr0NORscg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JgdVhYngTjsrR5V+cRyGlmHPn6jjvkkjo60wVoUtKQc=;
 b=nQcZ1tthulYcIigWydZODwjJQ9SpBd5FQaobNSvetjbmHPG+fQgE+NJuTdjYYxvpPU8vzwkfkJt/8IhDhZxNTQSRsgQ4eMX9FZR24w5ij+KfnogDE/u0segC6EldgGFYHvbaYPM140yQM4q/Me0dyg70PXrRlbwsCc8i8MP/+ZeBKBu4ZVv+kAAm8PVdsfaFvzimBp0qrivmkMfQaYzgw0C4HP+9hFcsuQAZvHuyMT56ZoR6qMVcccSd6zOFptOKv+A5QrPKZtM7Pfd+1noTvzZcHektEFtcSVYMPBv/ye/2lpheJj+1vTdEIM5XTSajRAOC2clB4tdL8ZbscvVQqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by IA6PR11MB087122.namprd11.prod.outlook.com (2603:10b6:208:601::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:35:53 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:35:53 +0000
Date: Thu, 3 Dec 2026 10:35:45 +0800
From: kernel test robot <lkp@intel.com>
To: <cros-kernel-buildreports@googlegroups.com>
CC: <oe-kbuild-all@lists.linux.dev>
Subject: [android-common:android15-6.6 2/2] fs/f2fs/data.c:1211:13: sparse:
 error: symbol 'f2fs_get_read_data_page' redeclared with different type
 (incompatible argument 3 (different base types)):
Message-ID: <axDVgdDh7VAO8djY@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SG2P153CA0053.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::22)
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
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|IA6PR11MB087122:EE_
X-MS-Office365-Filtering-Correlation-Id: e32ea869-fb72-4ae1-b146-08df50e626ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|261009221727099003|261009223027099003|261009223327099003|261009220027099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info: Fg+bdZe+xH45eySXRdAIjemlPoLUf/FKJ3ylUkwHT9q3lwbQWCQtIiNlUhnVn3BhihVyWnWnjUZ4CKIOyPLqlYR/hlPTuh7F+ifnYoX2Vw+T+1EJpNDmxBgVoTSkvgUSEYSyAp9MLcxFSXjU9XOyBlCwuowulA0YFEWOTJ4HjKAeMfPdfeIpNaTwG7wRHslWfep3FKpL1CPRL8QZyi3eQq1GWcf/1ylt4qM4ejtIcsYYlRGacRSX6w4SXsvg3ZBR6WplDRR44JOgqr7H+8ZN5GOAWFQXdtqsQFwgMUEZxq5dt3zhcBzRDAO06covFSgDBlJwVZJArZTy6xBgSlEF7yT6nBzuCWVh24XdJFSHL6RHV4zDB2FFjuFv5L2SLl/85SDaLmeW0E5VNhwu7+ohI5CmjNooMe/lJ138xTPt0p8bmKxitbL9YXiLj2SvSUCQtiUVU0DjZuQw55xHHvJnJy1jQbc49e5HDcnMwJy8jS2ueXXArjUfJ/ULtV2W/YsWbQN7jcFIplHPzgjJ1bbyBewch/Atjnr3iBxg5GgkNUDoynDVBAfBohMG8ewBe4PpGXSHHlKzC6uFHU9dM6WHL+NIkOvR2oh1GoVrVLw5XxQ0UeP+f6rqlmVJdjgrB0Ll
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4c8WkiXxiqOhgvLSLC1Xmf9i0b4hTHEP5ABxZg4haMjwmliQauE9CAblfZa2?=
 =?us-ascii?Q?XU9+gkU7BLPJYDpHP1CB1kbUm9/GuUy2HZtJOAwIJP4PwxvAiyY2wa/MOc/y?=
 =?us-ascii?Q?yGsGNSGMGG3ggJfbRCtn+GoZKrjmiomOt0xNMd2zBD/7tXn3VR5H6BMKvwI8?=
 =?us-ascii?Q?4h+Asy2AKGNI6dlSWkK8Kaxji/dNiUj4CDsFJYlu2nwB8pLeoN6iDtZcDRr5?=
 =?us-ascii?Q?zFcHBbJJsSgT5O/NFZBb7DtwXWX3hn+NdmWx7Qjyts28mzvwD0404uf0ohPN?=
 =?us-ascii?Q?ZZg9R5IPBJzVXc37dfF0mMgeZXv2S3L4jC3Dli27UWoSPWYIImq0+nWSNamW?=
 =?us-ascii?Q?ifWJ9dSlnUkRoY3qCYK+sz++f48G0dbdAX5QOYh/N4AjilS09tpDca/AhRFq?=
 =?us-ascii?Q?Wgl0T4iei0k5PMShr+c9njMHnDXCP+QOWG/Vmxq2DsPTvqPGwyb4yMAKkth0?=
 =?us-ascii?Q?iQEYHJY1hor14qRGg6cPqrPMjkoG4a448OYZu7AMGgQ6wMbJi2dhWE5EOtkS?=
 =?us-ascii?Q?2Av7enF1NeHyr499w4KK2dEfYq33+B44nBtO1weybMD4I71454Ob9wGjCvAI?=
 =?us-ascii?Q?8w4Ch4mTLtGMVR+zYV1QLz9uINbSJwFY+tnIob5VPOtJs9m2lSRyvTQlSV7w?=
 =?us-ascii?Q?IgC8FA51DK4A+ZohFqskYfnFG8kmlEElIgsg1/jskyTVN+Xhc5ZqoPEZaSt7?=
 =?us-ascii?Q?KdYTynaVaeZXLehv/0IFpizCEBzwBZ94AqdahJ1GJo4RxSS6rXAJvA6nrHaj?=
 =?us-ascii?Q?zgtzRIF4AR8JyC8GTZFD7gEyLjLob4SnJNUJoIO5+PLofpuwVwyOQ935/R75?=
 =?us-ascii?Q?Uj5624EIU7zz34zFUfC9Acsz/Ccdv9Sac0SygJEgy0C3puGgJkFOe+/mHH8T?=
 =?us-ascii?Q?DUee1/ytHvn4cZu7Ruzgj/EWlGoQb6gyQG2+4LYjKYw7gSBTqUxGuFbTgMzE?=
 =?us-ascii?Q?5sI+ZZBiDforWd4WtkOsZ6wfIdokUKvu25jZ3EXiMek+oDjubsrW/uDsvLa3?=
 =?us-ascii?Q?u0oIqFfP/Ao467siIbv61P1PFTtOaZU9QYDrhBB55PPEYeuCF/FXC6quzBam?=
 =?us-ascii?Q?hpqjViIvpDJnymrvT9+eFGEqCou0tYAUGNNGc7lsY22wg+EcB0AO3FR3WgNw?=
 =?us-ascii?Q?v0kTiHk9fcyKNPbXlnpCjV6j2ONf98m2V6dcVJ/E+NHH6eDaa9mKZ7xK+Kk8?=
 =?us-ascii?Q?/0rf8XewH7AKJI1EdrugS25/RdnTwYwBwVCOzjd6KQpF0Rf7NtfethFuBSKj?=
 =?us-ascii?Q?zxfPSvFQv+nL0xep84s0vNIvV+Ir0tZkQklKdvd0rDF1yF3NEfbdbJ+KkHwh?=
 =?us-ascii?Q?pEHw/vH/ArPx4VrzEFTViEMIPlSlfH7Qn6Svm/3bQ6Ea1AME02wwAhysZvXq?=
 =?us-ascii?Q?dTJU/693JwT6vc1H4XflLCrq+sjeotktFB195+UYeU/aHmOikVpyQ9PSc1KQ?=
 =?us-ascii?Q?m5w08+Pt2TCO4CQNdJ6L/cF0fCmBOb1RiCzWW0MVlCY5hcOHMZKzfz+u3FhG?=
 =?us-ascii?Q?aovFqiNQoqW5Z2H38I6lwuMlyPWVwhb+Z+Dmx1+v3c9MSBxBz4Icrf5sVW2f?=
 =?us-ascii?Q?ygQrcWrcdKe+Z2TZkN79gN/vhh6qQzIcWs5L2uzCLrlxPgfsBStRncXp++GB?=
 =?us-ascii?Q?Ib7k0KI3p2EPLNIEoHeQNoR1E2Wloxn4s3BS68+e0Vr+hb3+g2QgR+uAOVbQ?=
 =?us-ascii?Q?DMP4d6bTjLVlF7d0aDp6IGLp6LmWf8AsTi4R1UAfF3mrcV7Wh+K1CB/F4SNb?=
 =?us-ascii?Q?+qSutOUCsg=3D=3D?=
X-Exchange-RoutingPolicyChecked: UYUcIE4sR2aDzoi/c0X62kQ6nXLfhdFY9Ao5QkUFlN/rt6HcVqlcT+0cVdwKvXqMyN7nzUB1O6dQfEuE6JOfziLXThAa2aLwMdRqpfg6mYlZd+9MqUpUahVqxvbFjraDSSwyVexhvaIElsYiGzUOU8vxcf+mnXWnzaODTYx33xfUbzSG+zIrQIuJCW4nO40PsfwLNj1tABQLPQ2jSZXelFCVxgzW+f78ST+LxPoo9OvXOj1qLRUzbHL/gViC8Q5MOT2DTIsiG3dCnkS3gnO9U4rExe3lWdS0taQPLEf5iamsjpJAA3DWKm6Obby3AR74OcpmfWVqdGzwY/jM0iy/XA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e32ea869-fb72-4ae1-b146-08df50e626ac
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:35:53.4169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h4CXVK524s6m/vrGje0X7SurVqLvAchHaix24pIWRYcSI7wwdFKMkI1FH/EgtPw057g/XHaN8HH7HFLcJOghhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB087122
X-OriginatorOrg: intel.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   373fb9f1fde0edfbe47d53bd35c048c9721a1199
commit: d2a7ba068de10173fffaa2a7288991429d44d031 [2/2] ANDROID: vendor_hooks: add vendor hooks for readahead bio
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201150551.9lFccm8Z-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201150551.9lFccm8Z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201150551.9lFccm8Z-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/f2fs/data.c: note: in included file:
   include/trace/hooks/blk.h:31:25: sparse: error: symbol 'blk_opf_t' redeclared with different type (different base types):
   include/trace/hooks/blk.h:31:25: sparse:    restricted blk_opf_t [usertype] blk_opf_t
   fs/f2fs/data.c: note: in included file (through include/linux/buffer_head.h):
   include/linux/blk_types.h:258:25: sparse: note: previously declared as:
   include/linux/blk_types.h:258:25: sparse:    restricted blk_opf_t [usertype] blk_opf_t
>> fs/f2fs/data.c:1211:13: sparse: error: symbol 'f2fs_get_read_data_page' redeclared with different type (incompatible argument 3 (different base types)):
   fs/f2fs/data.c:1211:13: sparse:    struct page *extern [addressable] [toplevel] f2fs_get_read_data_page( ... )
   fs/f2fs/data.c: note: in included file:
   fs/f2fs/f2fs.h:3850:13: sparse: note: previously declared as:
   fs/f2fs/f2fs.h:3850:13: sparse:    struct page *extern [addressable] [toplevel] f2fs_get_read_data_page( ... )

vim +/f2fs_get_read_data_page +1211 fs/f2fs/data.c

b600965c43f969 Huajun Li          2013-11-10  1210  
4d57b86dd86404 Chao Yu            2018-05-30 @1211  struct page *f2fs_get_read_data_page(struct inode *inode, pgoff_t index,
59237a21776f70 Chao Yu            2022-11-08  1212  				     blk_opf_t op_flags, bool for_write,
59237a21776f70 Chao Yu            2022-11-08  1213  				     pgoff_t *next_pgofs)
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1214  {
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1215  	struct address_space *mapping = inode->i_mapping;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1216  	struct dnode_of_data dn;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1217  	struct page *page;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1218  	int err;
4375a33664de17 Jaegeuk Kim        2015-04-23  1219  
a56c7c6fb3c608 Jaegeuk Kim        2015-10-09  1220  	page = f2fs_grab_cache_page(mapping, index, for_write);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1221  	if (!page)
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1222  		return ERR_PTR(-ENOMEM);
b7f204cca4b715 Jaegeuk Kim        2015-02-25  1223  
04a91ab0168474 Christoph Hellwig  2022-11-28  1224  	if (f2fs_lookup_read_extent_cache_block(inode, index,
04a91ab0168474 Christoph Hellwig  2022-11-28  1225  						&dn.data_blkaddr)) {
93770ab7a6e963 Chao Yu            2019-04-15  1226  		if (!f2fs_is_valid_blkaddr(F2FS_I_SB(inode), dn.data_blkaddr,
93770ab7a6e963 Chao Yu            2019-04-15  1227  						DATA_GENERIC_ENHANCE_READ)) {
10f966bbf521bb Chao Yu            2019-06-20  1228  			err = -EFSCORRUPTED;
93770ab7a6e963 Chao Yu            2019-04-15  1229  			goto put_err;
93770ab7a6e963 Chao Yu            2019-04-15  1230  		}
cb3bc9ee06f708 Chao Yu            2015-02-05  1231  		goto got_it;
cb3bc9ee06f708 Chao Yu            2015-02-05  1232  	}
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1233  
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1234  	set_new_dnode(&dn, inode, NULL, NULL, 0);
4d57b86dd86404 Chao Yu            2018-05-30  1235  	err = f2fs_get_dnode_of_data(&dn, index, LOOKUP_NODE);
59237a21776f70 Chao Yu            2022-11-08  1236  	if (err) {
59237a21776f70 Chao Yu            2022-11-08  1237  		if (err == -ENOENT && next_pgofs)
59237a21776f70 Chao Yu            2022-11-08  1238  			*next_pgofs = f2fs_get_next_page_offset(&dn, index);
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1239  		goto put_err;
59237a21776f70 Chao Yu            2022-11-08  1240  	}
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1241  	f2fs_put_dnode(&dn);
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1242  
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1243  	if (unlikely(dn.data_blkaddr == NULL_ADDR)) {
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1244  		err = -ENOENT;
59237a21776f70 Chao Yu            2022-11-08  1245  		if (next_pgofs)
59237a21776f70 Chao Yu            2022-11-08  1246  			*next_pgofs = index + 1;
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1247  		goto put_err;
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1248  	}
93770ab7a6e963 Chao Yu            2019-04-15  1249  	if (dn.data_blkaddr != NEW_ADDR &&
93770ab7a6e963 Chao Yu            2019-04-15  1250  			!f2fs_is_valid_blkaddr(F2FS_I_SB(inode),
93770ab7a6e963 Chao Yu            2019-04-15  1251  						dn.data_blkaddr,
93770ab7a6e963 Chao Yu            2019-04-15  1252  						DATA_GENERIC_ENHANCE)) {
10f966bbf521bb Chao Yu            2019-06-20  1253  		err = -EFSCORRUPTED;
93770ab7a6e963 Chao Yu            2019-04-15  1254  		goto put_err;
93770ab7a6e963 Chao Yu            2019-04-15  1255  	}
cb3bc9ee06f708 Chao Yu            2015-02-05  1256  got_it:
393ff91f57c87d Jaegeuk Kim        2013-03-08  1257  	if (PageUptodate(page)) {
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1258  		unlock_page(page);
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1259  		return page;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1260  	}
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1261  
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1262  	/*
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1263  	 * A new dentry page is allocated but not able to be written, since its
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1264  	 * new inode page couldn't be allocated due to -ENOSPC.
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1265  	 * In such the case, its blkaddr can be remained as NEW_ADDR.
4d57b86dd86404 Chao Yu            2018-05-30  1266  	 * see, f2fs_add_link -> f2fs_get_new_data_page ->
4d57b86dd86404 Chao Yu            2018-05-30  1267  	 * f2fs_init_inode_metadata.
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1268  	 */
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1269  	if (dn.data_blkaddr == NEW_ADDR) {
09cbfeaf1a5a67 Kirill A. Shutemov 2016-04-01  1270  		zero_user_segment(page, 0, PAGE_SIZE);
237c0790e54020 Jaegeuk Kim        2016-06-30  1271  		if (!PageUptodate(page))
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1272  			SetPageUptodate(page);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1273  		unlock_page(page);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1274  		return page;
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1275  	}
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1276  
b7973091f0b205 Jia Yang           2020-07-01  1277  	err = f2fs_submit_page_read(inode, page, dn.data_blkaddr,
b7973091f0b205 Jia Yang           2020-07-01  1278  						op_flags, for_write);
1069bbf7b963d3 Chao Yu            2013-11-28  1279  	if (err)
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1280  		goto put_err;
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1281  	return page;
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1282  
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1283  put_err:
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1284  	f2fs_put_page(page, 1);
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1285  	return ERR_PTR(err);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1286  }
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1287  

:::::: The code at line 1211 was first introduced by commit
:::::: 4d57b86dd86404fd8bb4f87d277d5a86a7fe537e f2fs: clean up symbol namespace

:::::: TO: Chao Yu <yuchao0@huawei.com>
:::::: CC: Jaegeuk Kim <jaegeuk@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


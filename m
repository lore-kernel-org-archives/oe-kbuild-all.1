Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503237;
	b=RiN5xks609OLpq2BJllU14XAdAZEXiOId88JBU0pMPZbx+gHSaMNtGdfMWvBh2trWjwq
	 tJbV2W4RvXUq75MH/GElCa2ZXPSzp0fxn1o9pRKS9pdY2OKJ1fETboH6Scl2sxUV8tm4W
	 32vezBvtNeHQckzUd0UtJgn2EZs1PGUM3z6Nlsm0eAPwvBUUfm1FLdOWU6HN8ZKtZHhKZ
	 HrymXwz2lxuEuPKT7jhHy5QucYwVHmmuhf3alxk7do6mFjC7+aQvuMRKAKB9VAZPLEQhw
	 vzkk2UzWHQ8suURk4O3eOHX8lVAT7eLpMJq5SdpgPzPqR5PRMy0tYfw99RgHTlVgMBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503237;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YAfvfvkHToqTq4Da6ERiLovFumgmjtebD30Op5KYS38=;
	b=hkfw6XEWKyv3hPMD79h9ItPOsl4H6x9UPeTr5G/2aYRgRdJHRBDn9IdHOh1wyWqk5HI0
	 CoFJJudJ1FH8X9ENHbD/Ogvja1kYn7fTMPu8wuH0D09yb3MyrdVG5DdGLts6mLqZL0WKe
	 JCu/g/EvLZCyiyyIhx75/Wexzjz6sIJnYsmgHb7iVOdvew4PC2m72orCaQ+TUNcKRDvhz
	 1qZInivkMJh3EkIY8vyxyJ9SIV+ORZrS10nWvlJ8Pwpwvry+lh/oVLws0zSgTauE6xAr6
	 MZjlGGZEmdhVtTZH1IIp1fkJCGyj1lCnOCA+cu1uGQnQxsLhXLOwbdOHjStqaTp53Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Sc/VGIRI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013014.outbound.protection.outlook.com [40.93.196.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A1B606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 10:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Sc/VGIRI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kzHjdPuo7/sJaI2e7KGGBMUzqO0o8ibuqTh9oPAxCFXPVmp/FSVu0sdcRD4sV9Rhtjo2C+K/njZjzMO6Oq829+2sZXOeNDTgiEtrq/shlqTRrm7A138A8JRxMVOIklqvrkBbnCgow8jv4HXK+rHrNMgR7id3BBXMoxXwLvlk9Vii83kEBf7mITz4wHsHp7sESieVXqKSuoQ4UCIRCoh23gT9f3MGS3y0NTpQqowUnlThdfyyMezcSBaZM3z2dtrBYhiqt2cShxtk4BZBOWNh91bmOXJr3HivO+Q/P9Vw086mgNBidYQbxyFYtRVz4UXBDLfBktUcVJbWhQGAdAQ93g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YAfvfvkHToqTq4Da6ERiLovFumgmjtebD30Op5KYS38=;
 b=guI0pezEzdn12P6W6zRx18vnceKXLQ63dabXTMB4KLPQXN8kV2YkYrndOsSuBAcCSxz6t0RPqgNhG08ESNTQ5SM85rAV8biFFtWjVaGQgCeWmEtf/unt1gW7wWIaAeiomrE/SgfSaVRlQhAZIQyc3quFJHGboe3Q0NB+g8rTKVIAzoavEZ5uvBFrPuHtOO8ZUJYTJkFK8BliZ51Ig4K0sf8fLCMSs9fY9G3EvwmGd1BY6NyIVBx2u92ZHqZKau3qoXr4AId6dOorrwpdUUFx6qtNQLvsvpN6Qe+CJUtK13Y7HuipeeuY9HrvNpk2lwEjpgCGwRMRjPLdCE3l3C8ZeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YAfvfvkHToqTq4Da6ERiLovFumgmjtebD30Op5KYS38=;
 b=Sc/VGIRIgbvI/94jsj08pDR4LhWbQOUsjOn692UE4CJ4dZS+4Vf0P3ZsaGGFH8jDpIlf2AKZ5HDosgLpoLtiizhaYU93MdQ7bs0gvPAv25mGSctFRTSRy/NIQlEHKmtsy4pH4dMiWQuAmttfamjgnkXd/uYoF0QiT5q76rb0vc0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by CY3PR12MB9703.namprd12.prod.outlook.com (2603:10b6:930:102::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:27:12 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 10:27:12 +0000
Message-ID: <8f945817-97ad-4404-a2fa-2cd65eac98d0@amd.com>
Date: Thu, 17 Dec 2026 15:57:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [linux-next:master 13674/22156]
 drivers/iommu/amd/iommu.c:1082:34: sparse: sparse: incorrect type in
 assignment (different modifiers)
To: kernel test robot <lkp@intel.com>, Li RongQing <lirongqing@baidu.com>
Cc: oe-kbuild-all@lists.linux.dev, Joerg Roedel <joerg.roedel@amd.com>
References: <20261217063026.k4XRpJWO-lkp@intel.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261217063026.k4XRpJWO-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0241.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::6) To BL4PR12MB9505.namprd12.prod.outlook.com
 (2603:10b6:208:591::16)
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|CY3PR12MB9703:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b8bbdd3-570f-4a93-e7a0-08df5c285047
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|22082099003|18002099003|261022075727099003|261026121527099003|261009223027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8WhRHNtymM7TkFQieu/a4BrMxPPfN834udNsaKnVuhehSF2QqVakz3xQab/+vkNvT6bJf4Hi/7/IA5BzhrYPJ3vVCL9busdv1LKdADJVWtnnHCQFbKH3NotzH/7rFBk3ksw6hYdDGfzCMuBZUPG4XjixtYMT0y//d5VFtKx2kqlmlMuF31e//gEXGuXHwgianc3Ax11xN14Lt4D0RMh+IQWI28LHM3mm5CxKHtBjxHAx+vbPYPb/jhJoQOLbjMEvkojajtGsAtQWP6WKd11RFJ9aZgDr13+UDq+Ys+ecxQb8FSIe0War0Jf7GUP6gOSMn30lawVNx10/pd7MBkraLQgQUA4oBzulx5Ivnt/pWoolUBRsZs8MSMlAQtQPb7IYoCGru57/Om6je8v8ql016RPucQsDDEccoV+xbw2jBtji2KW8uXo+uboHxfYXhUSUuudk9WsrBPJcWM0NfZo8EnZLoXqe4zJQK4Hj2yL/40AEQi0bUZpmy9QtTG10kW8XfB30ddNdcoqefL8gC1dABsUP3YG8TfUbuof/7FQ+Mq1f/MAENxR/TVuxDMkf2tWvF8YojlPOTnNbyvEQ3o9Hqca9PRWUNckMcLpT5liEPIyHJbPgBbVhOB4+z7HTJIgw
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261009223027099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enBDN20weFdCWFg2TEk2QndkUVJVY0pGWnhYVTQzTUNlK2xSVkplMVQyVXBn?=
 =?utf-8?B?TEhkN1NjUzd0SDYxYS9SRER2Mk03MndsRExoZERBRlhCempYZHd5KzM3UVFL?=
 =?utf-8?B?alRqL2t3MFdOL3FBQU5FUGI4Ly93NFA1ajVoR0Z4VDM1WnljOE4zZzEzbGRz?=
 =?utf-8?B?RzhzVzBuSlFjMjg1L1ZJZFVNbktua3JpZk5CQUdaSEZiVHloQXZXZDJQNGYx?=
 =?utf-8?B?K2RYNHRFYThxdkhqS0d4ZVhReFJXazBpNFh6cXRYeTlFMTJqbmVWSWN6a1BV?=
 =?utf-8?B?dE1kcVp2ZFhWVW15QmYrSHhuNDh5eFNRNHRRRHY2UEZGS3p1akNNQlR5eVk1?=
 =?utf-8?B?REFyMWtFQmVmM0pTUmpFejJicnZnZG5xdXl2ZTNDQ2RDUHh6ZUhpaWp5bXll?=
 =?utf-8?B?VkRvRDcxclJQUHVXRlJ0U2h6SnRwMURtOVk2amtZM2JoTU1YNXEyeVFnaHA5?=
 =?utf-8?B?TGQyMnkyeWh1TnNiYVlpQnNlUXordHJUZlZIdXJlckpGUnk0SU5UUWVTQTRK?=
 =?utf-8?B?OXdiZ3l1azBscFZvZjZUbm03clpobGN4b0xTcXhSaGs3UkcyMlh5Kzl0T3lQ?=
 =?utf-8?B?R3VZSjU4MitMVExrQ21ZSllkbG51bWMzVVEyN1RKZHZrK2R5aitZcnh5ZVRX?=
 =?utf-8?B?NHkxVFV5QnNMNEZtYWtjeDRCY05Qc2pGbC9uVHRBMDRvNStNOXVHaHlMckJa?=
 =?utf-8?B?NDRQYTgrL1V0dXV0OWlDcFBTNjhzNHh1Vnp4aEcwczRtUzlicDJCenFhZXVL?=
 =?utf-8?B?djdZLyttcFNzdlBjaXFneTlycXBQZlBGSUxsekRwNU1vTS9sMnMrQkpod3lT?=
 =?utf-8?B?OE41elYwdzVGTU45czFRdndYWld2ZzlJNkUrL2w5ZHU2M0E0QUhxdWloMUJ5?=
 =?utf-8?B?aVBjQjBjVWhmYjVEU2paNEUyRlJsNnlCRTM0cUlmS3VPUFdRa3JNem5PbXdC?=
 =?utf-8?B?WkpFR1pNTUVuY00xYmQ0OVdDSWJEN05MUEtMUDdMcE1mcHlPSm5YdkRvVG1u?=
 =?utf-8?B?aHNUZGtxcld0eVNHWFRDZnVNZDZoN1lPQU1DbmM2RTlxMjEyekEwWXJPN2hQ?=
 =?utf-8?B?bEZnRUs4NnFxSnpjV1pmbjNmMEMvUXpmckZqaDlPM213enVOVmxsOHYyN0JB?=
 =?utf-8?B?aGRKV2JQc0orQ0tVdml4TE9jS2Zha2lRQWlZUmw2b0ZYQ1F6cVhxUEx0cEhs?=
 =?utf-8?B?Sm1laDRGa2JqSEFDbG5DZGtTYjZhb3UvSmUyRTFFTXZWTmdpNUdZb2FEeU5t?=
 =?utf-8?B?Zko2L1lRbld6ZTVrVVFiL0NkNW92Vy9UbTJxNFd2UjFJd09ZOVA4TjdJN1gr?=
 =?utf-8?B?cUQwVjJGa2RtQ1FPTjl5N3lCRklCOUtiWnplZGdtK3VtdWthUmpTZWNJbTJV?=
 =?utf-8?B?anIrS3pUcUgwN3ZmVFBGSUdUby9heEdJSnN2Tkh1Y2F2NkhjUGpRUWtqd0g2?=
 =?utf-8?B?djdsOU5vSEpkVEpPRjRhc3ZEakhTcW5qTU9xaXZCSkk2ZVVMU2NaZkpUWFZC?=
 =?utf-8?B?NWxVdm9UMzAxRHlyRnJ6VFA1b3pqbVJGRGZka3ZTWFJGc3N5MFZiQzJqR3FK?=
 =?utf-8?B?d3U4M1pMQkxTUEVOZG1HcmxzUHpoSllabUF1ODlIV3I2MXpUZDZ2clpneGJT?=
 =?utf-8?B?K2dUWjVYbGRmNWt5SFdsWlY2a09qQUdRdml2SHIrY0pHb2lWVVVUWjFhWEc5?=
 =?utf-8?B?UnR1UVBQSXB2ZjJqYU5ybGM5NFptRmxEbjV3MVF2djR2cGJMd2JqZUpRd0Jm?=
 =?utf-8?B?K2NXZlcrRC91bmZXY0NUbi9JUkhpTnFWbm55VStLTmUrVFEwWU13SXM1R3JS?=
 =?utf-8?B?clZpM281aWhmMkNPQU5ZcW45T09Pb1V0U0RmQmNiTnhBU1Q3NzlZdGpwUWho?=
 =?utf-8?B?YU9hTkkvWU9kTWFTNWdqeEl3SzUxOHN5UGQzV1hSMEcrVHBVeldlUXE4OWpT?=
 =?utf-8?B?U254aGY0eWY4SkN1YlV0Um1NcHlDUzRPY01YNjYyc05WT0NiOWJRdTJkcE9r?=
 =?utf-8?B?cDhFTnpSeGZCekJFMHM5dnZ1SHR1SUNHZ3FMaGxNZ2kycm9GckxwM2JXZmFH?=
 =?utf-8?B?bk5DNTRxZkdxcWM2R2wvV2dWc09MNXJVOTh6dXdCdmFOTTJ6cDcxMjJGbHkz?=
 =?utf-8?B?bUxzZzRHR056d0ZYS1h4eTdCN3NOc05mQ1hkcDFYcDVET1pFcnlEcTl2QklQ?=
 =?utf-8?B?RFI2cHRlcmZ3T1g2Skdubmd2L0lUeTJLamQ3REd5ZVdWMC8zb25FeGpLM1JD?=
 =?utf-8?B?SHJ0cE1BUktLallrZkdZeXhLSStkeHFxL0E2aHNyRzl5b2ljbXVQdkVSUzJ4?=
 =?utf-8?B?TStuajA4YUtCTGxvNnNWR28zK1N6Y3ZlRm9WVEF6Qlhhd0kxOWZkQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b8bbdd3-570f-4a93-e7a0-08df5c285047
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:27:12.7499
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NKwQL9mtFqQl9guF8JBWL+A457UjVK2Ez5OqoZtIggyhLrwXjY0dKKtY2i1Czogob+OrVMV7vQeNuQfKtD48Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9703



On 12/17/2026 11:03 AM, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> head:   7689e5ba871e9f586cf016f475187f3a31f645bd
> commit: 7b97eb55d71c47c290fc9093cad70fa82a462821 [13674/22156] iommu/amd: RCU-protect iommu_ga_log_notifier
> config: x86_64-randconfig-2301-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217063026.k4XRpJWO-lkp@intel.com/config)
> compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217063026.k4XRpJWO-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261217063026.k4XRpJWO-lkp@intel.com/

Thanks for the report. Posted patch to fix this issue

https://lore.kernel.org/linux-iommu/20261217095455.140439-1-vasant.hegde@amd.com/T/#u

-Vasant



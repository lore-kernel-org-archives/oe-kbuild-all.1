Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798714001;
	b=rhjmaucv+qHWvfpe+rXQbz1JnSZI6wadoX8QQ79YGvRJFyuKAG1Ey3/xOCzJR2Sv/XAE
	 a7wTf/QbirWT1md6eiR1iaflMHG4C6zrkWY21eVjmpGy/nMBvOfvXIW/mZbCCELxIOGlh
	 JbfwdPSrBnv/qJKQHvTPFBbKKVQCd55w/roRJd524BibB57xkr+CJWM7xsODSpwLthBNO
	 jAU8NtH51hWucdJ85bVplOgl5OPw/79jj8ftC5ctD+V05gm1zReQVSMqZNgSiGG3a2fnO
	 Dm1OkAlFVx6Gg7m6AfOH16brPXmD5YjpNFZZkS6q3sDdc5TjAelOtyUF+0d67Ba64dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=iVUscCONQnU5fPqLPXo70o50RunT/Aunkd2hmYKR1+E=;
	b=efMkFyW+hGg7MS3KtD32UX3yLH6oN0hyMUqGJ+3Yix8eWlu+XATuRzSA9zJppjQE+1UE
	 eZANfiACSCDDSfp4MHrZ2ugWx7QdRo8e7qUKYfRVUjkz+iQKb0mRqW1stqU0iAUm96nVk
	 An2Ziwouukq9Y/WIxvjxr+B36I7QPnN0X0+qTuMcjiIOvi1Nftve3sq5dGA9S/pDM9sWc
	 NJp73CCNVXbGQaUJlU07Ymz46JUsNonBwPQyWGEP+lDtMHqIhq2JXHqZ/yFdZ6y6I2sgz
	 op4rxsZG7D2ntm+cuUANoWh8VGCT05C/fgsyApeQoOoCYAwiH36v3tDygOHeUYaDQkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=vGVMRjCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012008.outbound.protection.outlook.com [52.103.32.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F64606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 10:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=vGVMRjCz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZkPwHFPrOGSUJ16I2Ry2I6qS0njYpUQJZRdIERkPh9OlwA4HBR+Mc1hjVhvK4TIqE9l5RLPooZOuE4O+D7Vzg5+pZQ3LscCwFpiFzmg9jISBge0r8cn0ILLkGQZ+JqIBvIdXNFTj027rA8HvCDqRF7hyWgsTcKz7UOwcPo/8SSRhIZylsI52ccGVlotd5c7D9FQhZVSg4+/e7sVZ4ST1HltrP5FFE0gBOLvCKVf/kkNaJ02Bt8H7WQDqC5jdlBIiX/OEr0jdhnP3r75OindKiAA7wl2HPS2gKbexnHPvV++vf6pC72lEqYivQfmRoPfFwxv966YgyQNFKxSN7IO65A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iVUscCONQnU5fPqLPXo70o50RunT/Aunkd2hmYKR1+E=;
 b=mA4D4sKGoCpOt893hleC8JWM0NF/9EO0+cV3qmqKtWdMcCJWbmq5m7fFdx5Lc/8JE1FC+UuLWbxg+XEV0oj3GnMe7dU2shM6+zr+BFQ5uLmu2ipHIEkIyGRco2pUMZK0YhXIe/V+SBhpYvubm7gFkPWjj1Gglvn/nseWs4YSBXaFm4fWKzEn6FGwRgLNpVI5lrHoge9BJOM/metVASCjbuY64I2QXF28SfAiP556jFZ6CBx0rjFnuMVfOBzckSh+cuPMDoaVuIa+f7MjL9X+xksVvuUG9OOzIQxWZNyd2wmlPI6hx10c5BR1fHE3AEz+CLzmN24JXfn0WqfH5BpwoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iVUscCONQnU5fPqLPXo70o50RunT/Aunkd2hmYKR1+E=;
 b=vGVMRjCz785RtQebqEjJiSIABNtJTZH83d/pIrMpmdYYMasOIAo83xaH4vryofYjzq+OaF17Ez3iyEr3uGHxwcrHhcMX77ia0gSUkuvpVWuchvdoyqGfCCoaR1m82YtrG1tH1nmyCVxvsLEPBxuDXBv+cSL/OxkcRXYaJ37x1NHbiXuXx53uwO2DNHLpgjm2j2b/Y6cuhl5JMINc86PZtSPl5hj3kOmN0T2KJn8za8PGGgCsZbRazH33f6gcHza/oQFnUJMAUSjLjsysfLyEIqh+dD/jmBSECGgbCsMiMKfAfpJht/3i+0MMPfoRElPC+6c7w5bu1h/a0zlyH77k2Q==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by GVXP191MB694363.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec
 2026 10:46:38 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 10:46:38 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: kernel test robot <lkp@intel.com>
CC: "oe-kbuild-all@lists.linux.dev" <oe-kbuild-all@lists.linux.dev>, Max
 Filippov <jcmvbkbc@gmail.com>, Randy Dunlap <rdunlap@infradead.org>,
	Christoph Hellwig <hch@lst.de>
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
Thread-Topic: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
Thread-Index: AQHdmRQ2LzMkFyGZB02m6inExh5ZIQ==
Date: Thu, 31 Dec 2026 10:46:38 +0000
Message-ID: <179871387521.951.7548217638597297709@petv11.hotmail.com>
References: <20261207171941.O8nx8vgR-lkp@intel.com>
 <20261211161348.GA26527@lst.de>
In-Reply-To: <20261211161348.GA26527@lst.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|GVXP191MB694363:EE_
x-ms-publictraffictype: Email
client-request-id: 3eedef23-47d6-4a94-913c-54a6f80fcb7e
request-id: a9a00fb7-8aee-4978-916b-08df672b58e0
x-ms-office365-filtering-correlation-id: a9a00fb7-8aee-4978-916b-08df672b58e0
x-ms-exchange-slblob-mailprops:
 /OoUGmN/RpWGTxMtatzpld+Cz2zns/tXEXV3Ry3hFBtBEfcm+WyiERZd1Vq+MHLPvshVQbQhlRiovCgiDjk8rAdP4Na3A18loDBvC7Hfk6sGW0m+7gtts/KEVPCMQcyzL2B371Atx73XsURt2yngozqOmMvl+fIwjYh6UTytX6s4ALluOYNf1iQvcaNgTeETBbDHnN/FGQu18jYWbeHMd53wMjOYokEgbtAZ48hy5D2VwRLyiKaXuhSW/eMCbdJL8bzAiB6TkymNtGC4TLGuo4x9fLifPgebUzN7KuHjEO/sywsi2aAIEpwK2GqucWXheCRBjX33gTNW0zBUQIdVQdEEJmzXUlcy+1PS8z7WIyqnGXpR+uwrzaNy3mS+GVRmRbsbMOf9YM8sEbpA9wlB8GckdIqIx9fbmuwCanFrJZwCsZmzteD+0wkGYNDe4R7WuZ+AhMLHhuBT0TuVLqs+gxDIyRdsr0WQabxHqZdSWpf+upHJlflWGWZIn4nVItRPG3NKIWUlXjU7KTktWc+rAMfRfZKu9iWVZ7LL5fTdvbZYeJ20RZEO/MsYAt3rBjK/YnxI1rYi5t5EcR5msPfoq6FDwvCeSwQ8cOQpWt22+ecIkhnMUz0eSxkhiyosnbOFeQChvAW3qBI0neSjcgShhB7KGai7ChFcXhPgbWhs/tcCwXBhtClv0wq4KBRCEs/OHMFhfaGc9fiiTJGfu8V5TuwRKG/7726T5VzXFGUDYA35gio4qVt0+WsXZ5PD9PeJ
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|8062599012|261223233016899003|51005399006|15080799012|25031999004|24021099003|22091999003|24121999003|38102599003|31061999003|41001999006|4040399003|102099032|3412199025|26104999009|440099028|40105399003|26121999007|3430499035;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?EvQpJZ4wW2UDlHAWGKRrrtqMedAx2G778SiUm24o+gLZ9RPwStWbPiTTWBBT?=
 =?us-ascii?Q?vhMDbohmbqUVLULpiLD3sEb5uW3fj2w14eQDJ3TNDpcpZ5Pyy7lQ1YaBSjhY?=
 =?us-ascii?Q?QOWkcpiFVGV+ZDkHIaYdVWwaOMe+fs1S3iwFIr2Uo5mOXH9+oRUF6Zo14a4s?=
 =?us-ascii?Q?bjH2ozRMjC6I1xqbHOm0iHTdGWRndcF2xL4bEE1AtcQmP/KKjtwf3brfRqra?=
 =?us-ascii?Q?zUW1VRQQTcMBqRh5vxwdIMRVq/youDfCQp6XXwjhz4fGGztohBgOOFQrvkPF?=
 =?us-ascii?Q?POzAK4jlHuY2i05ZBR27cmjSdEQ09v4lqn/u6/K8W/V1/oxAZ7feQG2qSqzu?=
 =?us-ascii?Q?LpuXX1bOGZM2fL6TlzbVJHFksCpgpiu3W6TuqGEDVZTQN6RMFuwBju9mBnnW?=
 =?us-ascii?Q?rCwMPKQBKPvFVZ6ryIfi5SM0TsW646k3pW4xjT1yHZCFndLrYzP/XnDHJ6ph?=
 =?us-ascii?Q?H/LlCiAPhxWR6smFNUrvjJbJEor3N3GkcmZ1XGiLyLGUp4VlvTBiWE7lIv6y?=
 =?us-ascii?Q?gexaeB9QQwki6Ccved7o7+LKCaoFd+7GwCLDqPtHBB4bOKhihHC6MLziaLrf?=
 =?us-ascii?Q?3afqPhH6p1+oSy1Z2F+CgevQ9U0YThEj7e5VzVuOYPRZvmhAkOijfaV8t4wg?=
 =?us-ascii?Q?BYEbXsmXtATrAcWX7aM6TBtDhCz6bdeEhYk+YuIRYLzGAStmJxmTlIZSFYy+?=
 =?us-ascii?Q?jjgm+v5roSeKRrgMzW8gxUs8w/EuMGqYauUkKnKjFSiNS+i4ORfI+Oob8z+v?=
 =?us-ascii?Q?hLVIAGJi7Q66SU33RqTXUNDTIlbpt0+kN2Kus121dYo4FyOY7vnGvkqW0q8+?=
 =?us-ascii?Q?L9bzTgUaUqRETz0DO+RW3+vpHR3CrDqxhy0dH59C5cGkttHqcem3T7IPDdDM?=
 =?us-ascii?Q?ombFDA0CEVBpOcIoVe4ql0OTLqu4H+q+Rl8OeTqIhV6ABaXwcYZaC67gFfqK?=
 =?us-ascii?Q?5Yvv0AiDrBx7+ZdFvd75nm9JkNO+mnkthemA18FD1PGPT+BGQHi3LwTmFuDk?=
 =?us-ascii?Q?6u8mooRIrNRUHhXx6mR91TEuT/0Jvu1HrlGvIJndTgW0yXAaPI/aQ64dRsy0?=
 =?us-ascii?Q?wRX8we5R39ZeUZCv5WMuf5rmNdQw9wKwbBI9bUXqWIVnP45RtNcSbIpaZHHm?=
 =?us-ascii?Q?l46fzoHf6yAh?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?RURNp48bW67NiwJFAzoMfews6CpBEFsAYePG8t8o+XjF+7Gt0nlwb/orOj86?=
 =?us-ascii?Q?xNFnGB8cBSVQDEuh0GlIXfNfclURnMlqlgSVr0HQPVUIskxwriyNAh2pHqqB?=
 =?us-ascii?Q?zGsYIfMs/8KQ2dA79GsVSiXeIatAJL6A3RgV9v21amMgjpTKIFtQYE2ZcD90?=
 =?us-ascii?Q?lVRpyi3pBZ0v9vjSDr+2F4IyKByhkrE2Mv2CLfZftlVf/a/Bm4j8NRK7bBsJ?=
 =?us-ascii?Q?ocfSMOeGU+C4cVaaKtNGQNC1aC7KM8LirtCyPsB9MVw6ZmH7ZMOKIifT3ZIw?=
 =?us-ascii?Q?wCcxeVNgs4Bfph0rIwfzppob6EOUBg/DVhkaLyzpngKaCZq8dBU19qNY/Oac?=
 =?us-ascii?Q?JsxxYNFGePym9+dg9mv/3pjsGQW4qiERoIgj9ua8gK8fV9KuXo9Xs13r+7xO?=
 =?us-ascii?Q?m9uCFaD42nkOVbPdhYGTSq6Jx62cYPgd75RW+dkOoXyXsbJUMXhciKcWtsIU?=
 =?us-ascii?Q?YmliBGjIu+8Ho3/3lkipY0YmcmT4wEMujd8jY1epCgUefUETiSUm4m7+di9V?=
 =?us-ascii?Q?PdE/NR8Dg/JmKx0Fke6dlT+p6lb56XPEKn4Wkkmunpbq65Y+sCAedlcaimJh?=
 =?us-ascii?Q?TzBv0ky4Jw0Lyz0QYv+FUxLopDZWB9jwAJ4+0bW8iGSSc03NtkwFyN3XNM4E?=
 =?us-ascii?Q?pX27hPLiH8Z6Nbhs8u8D1iphnsYGSdyxPogU7LGOdLVoWJmPjpkDIaq/cq2u?=
 =?us-ascii?Q?DJV7KfldPr26w97f38NX7GXHIujzWpJH9Ko6heSpLdFMZLMdsugSiNJYYqm9?=
 =?us-ascii?Q?vqaJvpz6WusrV6QfkluwV/EGLWxNUTBctjShFmNlAmtyre5DP8H6v43dyzCI?=
 =?us-ascii?Q?9fUuxAczYrF2zQZOMBAOE9CPOx6U7IWRyc/sawiNbaxt3ZonRG3ySGNxarWj?=
 =?us-ascii?Q?MiUHrrptHLmI0yyZgTD63QFk2fvu9+d16tg8qbg2KSJe/u6jHO1yN3jHxU1g?=
 =?us-ascii?Q?0Cq4NJyVpKYxP+RyU3nEUh5HD64DockbKhFOfXuIfKnj0iY7ye8GHeBzcwHK?=
 =?us-ascii?Q?YEWm7XbldVo38CZKEXC+b6glxpLhNmwblxTIV34KLKvysUAYhSGlvGyy4YMc?=
 =?us-ascii?Q?8IncsDiAvr7y9adFDpBDKSkmwr84bROe6ft7dSw+OHcyY2+0bFDteVCMN6ed?=
 =?us-ascii?Q?kP2TimOmJLi9TBmovx6jCjNQmuldiPc9dD8J4e0kS6uj40LcOcNRjUDb1Vmt?=
 =?us-ascii?Q?CDNEEQoGqsmR+jgaBWsyCHibZWES52aNRECnKUEqSXBQbACAGhjcbFa4TcEA?=
 =?us-ascii?Q?5lXyLWZqFu7zKn7rytvkI/9ysj0X35SEPahq8xe+zuSsU2uXY6aUfgRbWGzK?=
 =?us-ascii?Q?RYwhSczxU3VwZNGGdK5Ffb23K8mc1OzsqWOWs/3fiLQdDo6PJme0A8gZ3OW5?=
 =?us-ascii?Q?8ggslzE=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <99D8961B7BEE4541BAF402009E899518@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: a9a00fb7-8aee-4978-916b-08df672b58e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 10:46:38.1310
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP191MB694363

The first warning in this report is the same bug as the third one, and it=
=0A=
is not about kheaders at all.=0A=
=0A=
kernel/kheaders.o does not reference .exit.text anywhere. Its .init.literal=
=0A=
entries are for .data, kernel_headers_data, kernel_headers_data_end,=0A=
kernel_kobj and sysfs_create_bin_file. Nothing in that object points at an=
=0A=
exit function.=0A=
=0A=
The only .init.literal -> .exit.text reference in the whole build comes=0A=
from fs/nfs/blocklayout/blocklayout.o:=0A=
=0A=
  $ xtensa-dc233c-elf-objdump -r fs/nfs/blocklayout/blocklayout.o=0A=
  RELOCATION RECORDS FOR [.init.literal]:=0A=
  ...=0A=
  00000028 R_XTENSA_32       .exit.text=0A=
=0A=
The compiler put the address of pnfs_unregister_blocklayout into the=0A=
literal pool, but recorded it against the section symbol .exit.text with=0A=
addend 0 instead of against the function, so the name is lost in the=0A=
object file.=0A=
=0A=
At partial link, .exit.text+0 is the first byte of the merged section, and=
=0A=
modpost resolves it to whichever symbol it finds there. Here that was=0A=
ikheaders_cleanup, which is why the warning reads as a kheaders problem.=0A=
modpost does this on purpose: find_tosym() falls back to=0A=
symsearch_find_nearest(), and the comment there says the resulting name=0A=
"may not match the symbol referenced in the original code".=0A=
=0A=
With __exit dropped from pnfs_unregister_blocklayout, the literal at 0x28=
=0A=
becomes bl_cleanup_pipefs, no .init.literal -> .exit.text reference is left=
=0A=
in the object at all, and both this warning and the discarded-section link=
=0A=
errors are gone. I reproduced this on the randconfig from the report: two=
=0A=
section mismatch warnings and two discarded-section errors before, none of=
=0A=
either after.=0A=
=0A=
The second warning in the report (trace_define_generic_fields) is unrelated=
=0A=
and has been there for a long time.=0A=
=0A=
So the patch already posted covers this report; the first warning is a=0A=
misattributed view of the same reference.=0A=
=0A=
Mahmoud Ahmed <petv11@hotmail.com>=

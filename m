Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490014;
	b=zvQWNKsMxuiUXeum5jToKZKdd4ivfNUfa03Js65jjxURji3M8PAsGmjDCs53w2d+7dxx
	 ZWE/HRnyGDNyqAkdiBg22i/qhEEI6XAIWO+UhbblHIvZKV8ydN0oEwh9tDqmcfpx5nxDt
	 aJq3YnkwD3F40Ko+WofY0QFXTj2+v7RAdupOQA0hQjLlvWsfmlOp5CH2yI/XE3/qe1mSX
	 gxlAVcv6P7f36zyKHfWHri6ZxF7KxxNVKGP0QuY/NyzajoGDjiBd0LCY5MgpIy8MDlI8H
	 jZ2qmnh4AzOdWKYWmSgkYTXBbKoXpWJrvL/zVRRsgLTbChf8rSKfXXmeMLmluMnHMJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=38//pCBDzJmzDAkEgBwhjZ1OcLkSvJ9x/x9GDdVT5Xc=;
	b=WEk4fCYEfqXHcdzKmj9rFIgYPS3MF6DlKJ0MiiUqx6UMzYbGS++A5PXpYEqdaC6MC02y
	 +fQbHQbJ+Q+LoLtQ1GlGabGka/7Mjg8ocDF3eDXgqhRWvNqXU89MKKreGK+SSSQTJlAzV
	 zQ8+7DQUAVVE0Clkd7/81L2b0u5GxLYrcUxY/MFTg2HZKDdv1z8QIlBXTORlbyEshv3db
	 gQMKaYuDCmN6qYSDm+wHFbDqjlihtO0VuY49kcbqy/6HC57/ftOyBVY9lbkCqtadeIBJO
	 2+uQudEfZ0IZX7mNWcHtl1j4QidPDe4yQDkaB0Fgh5yKqtIpcxtPwIeXTtW2qBktFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jElfMqTc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A35A606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 20:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A35A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jElfMqTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490015; x=1830026015;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=38//pCBDzJmzDAkEgBwhjZ1OcLkSvJ9x/x9GDdVT5Xc=;
  b=jElfMqTc92tY5mGstQAhzgi+hSIEFCcDixHqtGpe2yuLq8gsjk9oow++
   4SAzZXyUJ8oXcXOJCC0CNFfIvNLmjv+MDU4l2FiHHfYEH6WqJwNA+j28Z
   dUrS1WXU8z2muT9NG9KrFBKirBSLYg/x9nMGHH5Kv7/iNWTjkndcI/5U5
   2vwRWsQE0X12QtidDsrOIs87M3Tra/1f7rWDXITYSbBFbpvUny4QecCJO
   QJ7hK4wCd0CBMaNv0SBTG03PsVk3PHK9PcKXkZWghx8PoBy0V0RpZSm9B
   TZyHr5k8p/NXb0cVtsauW2qlpVGYol5QUGWkxMEv3urtNtsxkxZF13ZIm
   g==;
X-CSE-ConnectionGUID: 4f8DF5jaT/KOC24Hwz92VA==
X-CSE-MsgGUID: Fyd6qmfkR9OuYjE57WxbkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7326651"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7326651"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:33:34 -0800
X-CSE-ConnectionGUID: 1WLcaFvYSXOG5UOaA9AAGA==
X-CSE-MsgGUID: 0/aW0NTCSXqtBochHBWGMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22261655"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 12:33:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiHPO-000000003s9-0sbj;
	Mon, 28 Dec 2026 20:33:30 +0000
Date: Mon, 28 Dec 2026 21:32:47 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:myrtl8192es 75/136] checkpatch:
 WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
Message-ID: <20261228212732.RMzT2vTG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel myrtl8192es
head:   f60b61cf4f2a5944a75f7932ca056f1579b2658c
commit: 57743b8664f82a0c7fa67f984dc831f735523bf3 [75/136] Add a ZTE RTC dri=
ver
reproduce: (https://download.01.org/0day-ci/archive/20261228/20261228212732=
.RMzT2vTG-lkp@intel.com/reproduce)

# many are suggestions rather than must-fix

WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
#55: FILE: drivers/rtc/rtc-zx23.c:6:
+ * Copyright 2026 Stefan D=C3=B6singer
+*/

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

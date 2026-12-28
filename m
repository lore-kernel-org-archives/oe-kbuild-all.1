Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490015;
	b=o+hNb+Ymz61ZSaZhJ0rDIPGJobdC1I6N9oCy17vviTGEFPuvuGixw8tZKfnQ1jORJITt
	 FPx5DXH640k1e0T/g4/8U5XoFkCd4DIl6uyep2U/mBsScbeH5F7SkUGuEGFYqoxPbdHaA
	 yYOGNyEJoKEHt0YLEswFI+tw33SOhcAvMgFaxUtkOQ5pDzVN+mZFr7OQM+XEdNpy2vZRw
	 Ro9eXS6YmQVw50evtjGVIGK39YWcyABGgQQ33aTt7WpWIXedMz3evEjQJaNUMM9VB7DkV
	 /jnYqAwsPLTzFpcuZipbhvmxhrEsi62oov795/6iGIp8DSLb5bcHNSZBbD6hEhz88vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490015;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=mH1XrIexRo/ELM0pdnsB89S6KL5Jl2PsZMxs+puDzBw=;
	b=3HBBtCo9AyZ6DBIJFntUFdgad5IPpngt/4yu29PnyMU0OXS2yM0A3P28Mkhiv/Xj1D9+
	 gMiamHCd84Yun7LEp/4lxxPWhSH0jffXsRBCFjXBw3nGwKDTK76FukdnyYmXA3rUYs6FD
	 vkBgSbgdVmVSTD2chesFY2U6UHyNVmQy5tBz5gYAvRLMPQz+DbE+ryGS3Jqa9cEaZe6um
	 pNccOzPCnIZOE6rqlasG4FuuoC+67tGmbWi7eJOqx9tKtO8Wp8nDMjjaa/9tZ+qGpjiif
	 66nEAxXVxBHtdHTMyeLNvLPaM77YCdZ2IFERH1WQLWdDnLFVkF0ym4z1AUZS7BF2lag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IwVoDHgt;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B399606A684
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 20:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B399606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IwVoDHgt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490016; x=1830026016;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=mH1XrIexRo/ELM0pdnsB89S6KL5Jl2PsZMxs+puDzBw=;
  b=IwVoDHgtTv3pbgCkH9vtK90GsNqpbRqtpJKrIBK3n6HI6OMG+75y1LcV
   OT/OFs3aeGI3r1K0KRpRzj0n9s2c0jqCBGKtxuWVbOXtp2xOymy9FDsCT
   dIVBs7iiYhKnD4EJdtVJxKt8h3Ch9FMGaMVBWF6bkemdHpNzq52ppp0jq
   fC5MBi5YK92QLrD9rIvKbvIeAefSgXZ+QIM4pEXR8o1DpjLUQQoKfOkCX
   tLjfZg2RSu9OVm0IUERU6Cm2V3MaS7IypFFT7/K7iIAqXek+s60rk65zX
   7oqAts4rOuW82dlnFT87BItfll9Vr4kT8pS+6o6OLHjjHrzaHI3wkblUQ
   g==;
X-CSE-ConnectionGUID: 78ziekHtTeitoljHySLuWQ==
X-CSE-MsgGUID: B/tcAtH+QmyR78RDm8WjFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7390193"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7390193"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:33:34 -0800
X-CSE-ConnectionGUID: Fc7Jgn87T3GLQbJx6nPzuA==
X-CSE-MsgGUID: AUC0fR+6SBycoHv1x2onXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22028117"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 28 Dec 2026 12:33:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiHPO-000000003s7-0iLp;
	Mon, 28 Dec 2026 20:33:30 +0000
Date: Mon, 28 Dec 2026 21:32:45 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:myrtl8192es 67/136] checkpatch:
 ERROR:SWITCH_CASE_INDENT_LEVEL: switch and case should be at the same indent
Message-ID: <20261228212557.0FMVqCGB-lkp@intel.com>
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
Content-Type: text/plain; charset=us-ascii

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel myrtl8192es
head:   f60b61cf4f2a5944a75f7932ca056f1579b2658c
commit: 6675d6018de4a20848e4cb8e3f71fed280588305 [67/136] zx29 qspi driver
reproduce: (https://download.01.org/0day-ci/archive/20261228/20261228212557.0FMVqCGB-lkp@intel.com/reproduce)

# many are suggestions rather than must-fix

ERROR:SWITCH_CASE_INDENT_LEVEL: switch and case should be at the same indent
#421: FILE: drivers/spi/spi-zx.c:300:
+		switch (op->addr.buswidth * op->addr.nbytes) {
+			case 1: ctrl2 |= (ADDR_BYTE_WIDTH_8 << ZX_QSPI_ADDR_BYTE_NUM); break;
+			case 2: ctrl2 |= (ADDR_BYTE_WIDTH_16 << ZX_QSPI_ADDR_BYTE_NUM); break;
+			case 3: ctrl2 |= (ADDR_BYTE_WIDTH_24 << ZX_QSPI_ADDR_BYTE_NUM); break;
+			case 4: ctrl2 |= (ADDR_BYTE_WIDTH_32 << ZX_QSPI_ADDR_BYTE_NUM); break;
+			default:

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

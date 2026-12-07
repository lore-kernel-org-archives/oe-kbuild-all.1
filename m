Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638843;
	b=DlUThJeSx6+V8I0AF2gKOHwrFl8/0VJ8+EMFMTCI8s28qi4El4MyXV0lcQ9i7FCv904s
	 rn7ycWiejeVHJpCZfMqd//YTx21AB0n/rtrRqpi8Io8/Y1v6l1OOV550h7ln4WMlqACWh
	 cHbJUmBTmvnUpfQOgWpPN0nc7396u0aVTzneDSR+3DfGdYiPZfTcdNDclq5SxIaezWR0o
	 uyK4qsY326JJIqJIkpwX2QPPp25iSqux9kcY35NjreCGEiI9idfa6n5SA1T7MKV3t6xow
	 yW5uUQjofzNze7ojPkCe2mKZkFa25Pa/kGpmGw2XaFvFYfey+OiJPkvJGCo1s9goPdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BCX+9Ol8T8QbyJIBpc0UbbL4ECmPQqh6vCu79D5jgG8=;
	b=slMswChFsbeUd7GFW/ybuLhvr6x2hD1c/y1bF6DP7PcKD+vba0ES8wt+RlMf56AF3z7n
	 lWhWvLmYQKdwRqxYmfkP9QyHECk06swM1MQKgBYYm7pmTODNsk9Jdo63TE2r8p0RcbFT/
	 ftWQ7wDJg3whdH+3b3z0g+JpxS7YlapBRJOEp6vBggwJMMmJwcEcbgKypHPc3TfjOEUvU
	 AFC93Um31nWXhmqrE4pacHmWMRc6MnYxFQ9qhxusuHmGtjypz3uxWZmV76jm3rXH9OYBZ
	 GLZiVVzz286FlHNS4OGa1bnf+EcVDtyZF6PpO17e7TWdD0KsKoKGyxztY4LeCT5VkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="acsUQ/k0";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E0F606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 10:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=acsUQ/k0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638843; x=1828174843;
  h=date:from:to:cc:subject:message-id;
  bh=BCX+9Ol8T8QbyJIBpc0UbbL4ECmPQqh6vCu79D5jgG8=;
  b=acsUQ/k0AEQA3mxHM/WgzrSFUU7ToOh1csgi9dxHF/AnR+rtRzgxLZ4C
   EvMjfYhPQb/XTzT4yljV8ZWxIY+1f7mJMdWGxGae8zQhjhb5RL30Itd3s
   YBCQg2q+6Mw7IXrB+ioQsaZX21eP/Rqr/fxud+hZCBuQi47XL4yHa98/4
   vnrNpECRrBn8Uzv+jTU+jD1wBN6hPZ2bymLrHbQyE9PmRH7lSDqnEEabc
   hwkTob53teNGSfybev2H2ZA5AUBesxxvRyAzySn4WzQ1DPy1m6+bs3aWk
   OW/DtCZ/D5AiqDrvJSqdKb2ArrQ+mRBXsThIspyiHR0p3Xsn1i4iONWMR
   w==;
X-CSE-ConnectionGUID: IO1j/UswSTiDkyz5QGrGSQ==
X-CSE-MsgGUID: RcU1DtKqT0W65RSt2tf8Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5557698"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5557698"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:20:43 -0800
X-CSE-ConnectionGUID: PcXXUxaCS5y2O0YKmdpYmA==
X-CSE-MsgGUID: 8oYinXZAR6i6wdQhqqihdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14705264"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 02:20:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaVpm-000000005UG-2I8n;
	Mon, 07 Dec 2026 10:20:38 +0000
Date: Mon, 07 Dec 2026 11:19:43 +0100
From: kernel test robot <lkp@intel.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, Sven Peter <sven@kernel.org>,
 Sasha Finkelstein <k@chaosmail.tech>, Janne Grunau <j@jannau.net>
Subject: [linux-next:master 15491/16297]
 arch/arm64/boot/dts/apple/t8122-j433.dtb: smc@2ec400000 (apple,t8122-smc):
 compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261207111018.k2Iadghb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: ffbcfb46cc0e25ca8d6931e135ca7841e61bf36b [15491/16297] arm64: dts: apple: t8122: Add SMC and its mailbox
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207111018.k2Iadghb-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207111018.k2Iadghb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207111018.k2Iadghb-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
   arch/arm64/boot/dts/apple/t8122-j433.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: smc@2ec400000 (apple,t8122-smc): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t6020-smc' was expected
   	'apple,t8122-smc' is not one of ['apple,t6000-smc', 'apple,t8103-smc', 'apple,t8112-smc']
   	'apple,smc' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/apple,smc.yaml
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: /soc/smc@2ec400000: failed to match any schema with compatible: ['apple,t8122-smc', 'apple,t8103-smc']
--
   arch/arm64/boot/dts/apple/t8122-j434.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
   arch/arm64/boot/dts/apple/t8122-j434.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: smc@2ec400000 (apple,t8122-smc): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t6020-smc' was expected
   	'apple,t8122-smc' is not one of ['apple,t6000-smc', 'apple,t8103-smc', 'apple,t8112-smc']
   	'apple,smc' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/apple,smc.yaml
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: /soc/smc@2ec400000: failed to match any schema with compatible: ['apple,t8122-smc', 'apple,t8103-smc']
--
   arch/arm64/boot/dts/apple/t8122-j504.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
   arch/arm64/boot/dts/apple/t8122-j504.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: smc@2ec400000 (apple,t8122-smc): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t6020-smc' was expected
   	'apple,t8122-smc' is not one of ['apple,t6000-smc', 'apple,t8103-smc', 'apple,t8112-smc']
   	'apple,smc' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/apple,smc.yaml
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: /soc/smc@2ec400000: failed to match any schema with compatible: ['apple,t8122-smc', 'apple,t8103-smc']
--
   arch/arm64/boot/dts/apple/t8122-j613.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
   arch/arm64/boot/dts/apple/t8122-j613.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: smc@2ec400000 (apple,t8122-smc): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t6020-smc' was expected
   	'apple,t8122-smc' is not one of ['apple,t6000-smc', 'apple,t8103-smc', 'apple,t8112-smc']
   	'apple,smc' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/apple,smc.yaml
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: /soc/smc@2ec400000: failed to match any schema with compatible: ['apple,t8122-smc', 'apple,t8103-smc']
--
   arch/arm64/boot/dts/apple/t8122-j615.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
   arch/arm64/boot/dts/apple/t8122-j615.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: smc@2ec400000 (apple,t8122-smc): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t6020-smc' was expected
   	'apple,t8122-smc' is not one of ['apple,t6000-smc', 'apple,t8103-smc', 'apple,t8112-smc']
   	'apple,smc' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/apple,smc.yaml
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: /soc/smc@2ec400000: failed to match any schema with compatible: ['apple,t8122-smc', 'apple,t8103-smc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

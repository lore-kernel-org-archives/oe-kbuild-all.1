Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090029;
	b=QMnuAFskTeVCjoHC45/MDSCbVUCvq2Xi5ajN4hLkl75nvCTx4WYzu7id7KP7tPCF8qxe
	 nf3DE5hmcwX3rve7LIULOUgSynGnHYln6TaNqcB16yME8MqIODxCLS/joeLGqg0yaek6v
	 KlDr0V09xGZYH/EskeKnnJ4eVFBe6DSldVl5SuBkpVT+KgurSi9jGSxNqv9psSB73ahKv
	 Oy8wGnTlPCcsJv2DqCVQpGvgnMa9yYUmoacTIA4kfPhcpj0ZM8g761WQoKz5OT57POOKb
	 OmXHTIcgbF6nubaXtbOuoJFkRmsEWvoxgpiEE/iac+PZmcdxESSr2YA/s7NsJMLyq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nku9AWflptCalmSvgT9rVVDgc+GsVO7PkEmtXGPnoWM=;
	b=E1r+ViAarF7ld+14HVT3q1k9qnmiEH6GsbLtRxAeDdWtRA4sM0m2uQB/VGLu8f0dp3RJ
	 qXeVH1cIbBlpBedZZxN0N7ke1uAPaoubo21IK5VRt/QeI7xOv60lE+98l7TtiyVtB9SG0
	 Wj1R7p1C+pOFsF4dgom/k8sUTGDav6O7tArWU1Ggg4pBY0cYAeRjBmpKati4juOP1Ezx2
	 7KpOn892MWTD60GMDwyRyoodSK8p5uqrXs/cbSvjsLz+Gs4z8G72i2uX/HelCNnGBSI/6
	 W1aaiv2CVVDsFWdUkdcpDUKdLBn4KUSwnr3xg1QHE331+XMLbS+bA9g7cmpJpn+Dtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=efbqIEXw;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28283606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 01:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28283606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=efbqIEXw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796090029; x=1827626029;
  h=date:from:to:cc:subject:message-id;
  bh=nku9AWflptCalmSvgT9rVVDgc+GsVO7PkEmtXGPnoWM=;
  b=efbqIEXwIrYwOq4av1v9z0rfRX+teCd8bbGGGFdGUTLI6XweNUxjBQzz
   fgNyUcntCopZuAQBYo/T0viwhxHRY72ytu1TTrs65V7gThS5eVcfrRlYf
   GNosaA4S6sXDx7SwWncpG6QrvIqgaZD8ahMJh7K4Jeu2PGoYV8lecSTNu
   bbLNEMn5ozo/QPKzw2XEM8scQoSKooSYSWUAw/dZZU38KHAiWoagSD1Oc
   3oe86HdTO3E3Klfa0YgVgmWY+AMlEJkIRYMZ2wkpeYmAok2WeIRq9ixpj
   BWa64lVZUkMup71wX1N+IBZGPokurSvPZdg6E2u3DE14h8Wla98IYZpuu
   Q==;
X-CSE-ConnectionGUID: w7KzgrnuShaA5NiKjKoP3w==
X-CSE-MsgGUID: HA+77C3VTJmuZj6WqNGjOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4884723"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4884723"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 17:53:48 -0800
X-CSE-ConnectionGUID: qxlOjL8tQB6oqOWlnUj63A==
X-CSE-MsgGUID: +rsyI0oyQoK4b34ZWRJAQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13328544"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 30 Nov 2026 17:53:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYD3w-000000001Xc-0p8a;
	Tue, 01 Dec 2026 01:53:44 +0000
Date: Tue, 01 Dec 2026 02:53:31 +0100
From: kernel test robot <lkp@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jarkko-tpmdd:tpm2-asymmetric 17/23]
 security/keys/trusted-keys/trusted_tpm2.c:146:5: warning: no previous
 prototype for 'tpm2_key_policy'
Message-ID: <20261201025235.PjJNchaw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tpm2-asymmetric
head:   72dc403c3cddd8d76bfa9054454fb77cf9164952
commit: eedfa3a0b3530c2aea6ae47108e9ef805834c25e [17/23] KEYS: trusted: Extend TPMKey support
config: i386-randconfig-2006-20250825 (https://download.01.org/0day-ci/archive/20261201/20261201025235.PjJNchaw-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201025235.PjJNchaw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201025235.PjJNchaw-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> security/keys/trusted-keys/trusted_tpm2.c:146:5: warning: no previous prototype for 'tpm2_key_policy' [-Wmissing-prototypes]
     146 | int tpm2_key_policy(void *context, size_t hdrlen,
         |     ^~~~~~~~~~~~~~~
>> security/keys/trusted-keys/trusted_tpm2.c:156:5: warning: no previous prototype for 'tpm2_key_secret' [-Wmissing-prototypes]
     156 | int tpm2_key_secret(void *context, size_t hdrlen,
         |     ^~~~~~~~~~~~~~~
>> security/keys/trusted-keys/trusted_tpm2.c:163:5: warning: no previous prototype for 'tpm2_key_auth_policy' [-Wmissing-prototypes]
     163 | int tpm2_key_auth_policy(void *context, size_t hdrlen,
         |     ^~~~~~~~~~~~~~~~~~~~
>> security/keys/trusted-keys/trusted_tpm2.c:170:5: warning: no previous prototype for 'tpm2_key_rsa_parent' [-Wmissing-prototypes]
     170 | int tpm2_key_rsa_parent(void *context, size_t hdrlen,
         |     ^~~~~~~~~~~~~~~~~~~


vim +/tpm2_key_policy +146 security/keys/trusted-keys/trusted_tpm2.c

   145	
 > 146	int tpm2_key_policy(void *context, size_t hdrlen,
   147			    unsigned char tag,
   148			    const void *value, size_t vlen)
   149	{
   150		struct tpm2_key_context *ctx = context;
   151	
   152		ctx->has_policy = true;
   153		return 0;
   154	}
   155	
 > 156	int tpm2_key_secret(void *context, size_t hdrlen,
   157			    unsigned char tag,
   158			    const void *value, size_t vlen)
   159	{
   160		return -EOPNOTSUPP;
   161	}
   162	
 > 163	int tpm2_key_auth_policy(void *context, size_t hdrlen,
   164				 unsigned char tag,
   165				 const void *value, size_t vlen)
   166	{
   167		return -EOPNOTSUPP;
   168	}
   169	
 > 170	int tpm2_key_rsa_parent(void *context, size_t hdrlen,
   171				unsigned char tag,
   172				const void *value, size_t vlen)
   173	{
   174		const u8 *v = value;
   175	
   176		if (vlen != 1)
   177			return -EBADMSG;
   178		if (*v)
   179			return -EOPNOTSUPP;
   180	
   181		return 0;
   182	}
   183	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117906;
	b=zZsSx/UhWiZX0PM1H8p3KkkVgm6/eHTJxYmcrShp68CnZVOttU+pdqXkuWYPKnNvjLbr
	 TTJDu4PuNd8AoPeE0pCL2HZH8ufAUkZkwKnDJy9RwElG5rgZPYJzsNwD/5R83Mm6wty18
	 geoxoDkgfxrTK5LFmhDszKKAJX+OpvDpPHA7Of0vwVScVX9QI6MQ9Jrs+o1iV1y6Sf28x
	 HfB5G1Ny0Byzq+0uX1sFeHV+czMVK2Hi7xFHnefkB+2jJ0RYx0SOuUHJ9IaajlMfDpVho
	 vMIs+q/zXjzytHG5Ufhxst9gpZyjDu60J7it+wV3+aZdqA3bytxokEbL0QGYsuMpHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117906;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EnHb4cyAzO3P0CPgJHCpSbWdkJUnVOn7USSP6rIo3OY=;
	b=nNopXCq8rUtD1BAG0p8ByYAZg4Ul/wTfZLbO8c2p+YzLc/aMxZL8Z8hVupp0xvJE08Te
	 7tm4KsenJyF0YnswPyD0krmcv4u0jSD8LIpM3qzwh6jInk/noyxHHPmavgYpEYusu2acV
	 WFpN8fOkMhyKWIql4Od41VU1ziEDxBTPw6bhdTzCIvGImOGXgVBCV8wbywmjkhPqk3Eh7
	 DRpopTKOLaKkESvsIW2XIUdYo5bNyGYVmwSyBZnz7+fHqomknrasF7WLjoAi0j1lgxAAW
	 E3bcH7Tf+MeJ/aGINvT6Be/yVsmm4RH8QAgR8KDlTW9MSUASI8rMvxI+t/44aKiurOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8VFY4FA;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E9B606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 13:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8VFY4FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798117906; x=1829653906;
  h=date:from:to:cc:subject:message-id;
  bh=EnHb4cyAzO3P0CPgJHCpSbWdkJUnVOn7USSP6rIo3OY=;
  b=R8VFY4FAdwXwQcbhMJFAtlQR3Rw/JpfsYKS7GenEl0w5w7mmsnWXE/Zx
   dkfzDi5vusvipdJ74oWW0OQuNqnyPPiKEB85knVqydei5K8T6OshpYb2G
   O8VSVWckL6xjrxI3iPU5QcITBBwIklD/lJ3QYGI2ObXnYSi/ZctGDoXRr
   smEpnsqsW8qlbpJo5UH2UmxqjWGrIwYnfbQ3/qVF0otiCK5JI6NE3C+SI
   Jrs2Q7MPQBv9asaIGLbmCspCPOUWYeJdR4wTnH8P+KW1Y0MKHAwobZXB3
   kO9L2GJwNZC0q7pB103Flzwt+tdXH0R61Cw4fOrLedS5xn8EOBLb6gVyn
   Q==;
X-CSE-ConnectionGUID: 3Oq7NENBQGGGjntdKmuZkA==
X-CSE-MsgGUID: iy4fcA2yQlaAmtnTVk2+gQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7201035"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7201035"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:07:04 -0800
X-CSE-ConnectionGUID: veudIvxdTc+t6ZyMmQYSyA==
X-CSE-MsgGUID: uUdSsx+8TuWmVHKu3w8ZHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21189649"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 05:07:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgiX5-000000001qF-3VVO;
	Thu, 24 Dec 2026 13:06:59 +0000
Date: Thu, 24 Dec 2026 14:06:02 +0100
From: kernel test robot <lkp@intel.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [l1k:x509_length 1/2] lib/asn1_decoder.c:557:17: sparse:
 sparse: cast to restricted __be32
Message-ID: <20261224135829.Puv1oFKI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/l1k/linux x509_length
head:   48792c0a6a8b5d49829d738ea18c0738883b845a
commit: 3abfacf433c3a73d005c8a3b9c96db7812ad44fb [1/2] X.509: Support Subject Key Identifier larger than 127 bytes
config: m68k-randconfig-r2302-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224135829.Puv1oFKI-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224135829.Puv1oFKI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224135829.Puv1oFKI-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> lib/asn1_decoder.c:557:17: sparse: sparse: cast to restricted __be32

vim +557 lib/asn1_decoder.c

   520	
   521	/**
   522	 * asn1_decode_length - Decode length of an ASN.1 TLV triplet
   523	 * @data: Pointer to the TLV triplet
   524	 * @datalen: Length of @data buffer
   525	 * @llen: Returns the length of the TLV's Length component
   526	 * @vlen: Returns the length of the TLV's Value component
   527	 *
   528	 * Decode the length of an ASN.1 Type/Length/Value triplet and return it in
   529	 * @llen and @vlen.  Supports short and long form encoding, but not indefinite
   530	 * length encoding for simplicity.  Supports only a @vlen up to 4 GBytes.
   531	 * Caller must ensure that @datalen is >= 2.
   532	 *
   533	 * Return 0 on success or -EBADMSG on indefinite length encoding, insufficient
   534	 * @datalen or overflow.
   535	 */
   536	int asn1_decode_length(const unsigned char *data, size_t datalen, size_t *llen,
   537			       size_t *vlen)
   538	{
   539		u32 longform = 0;
   540	
   541		if (data[1] < ASN1_INDEFINITE_LENGTH) {
   542			*vlen = data[1];
   543			*llen = 1;
   544			return 0;
   545		}
   546	
   547		if (data[1] == ASN1_INDEFINITE_LENGTH)
   548			return -EBADMSG; /* unsupported for now */
   549	
   550		*llen = data[1] & ~ASN1_INDEFINITE_LENGTH;
   551		if (*llen + 2 > datalen)
   552			return -EBADMSG;
   553		if (*llen > sizeof(longform))
   554			return -EBADMSG;
   555	
   556		memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *llen);
 > 557		*vlen = be32_to_cpu(longform);
   558		*llen += 1;
   559	
   560		return 0;
   561	}
   562	EXPORT_SYMBOL_GPL(asn1_decode_length);
   563	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

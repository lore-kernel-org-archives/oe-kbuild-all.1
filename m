Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574289;
	b=uqUyLWMScDaZlT5PWj95Bny7KzJI0MbbsnempxdQcUM9aQReyDSTFfwDoj9GLiO5dgtY
	 Gb5MdJigcI6NPdhmtVCetIjTpN75BzkcTRuxryhXjJnlobkd5617m+h/g9Djb9zi/ct2X
	 jIUxl9lJVpZN22zCoh9sG9TIvRHMH12rdejp7gCh11ABnISorg4RhtqsWzmWiZsy/J4Oa
	 bthIN9IwxpAILQYokydNrILbQCHI90/CZa8MXAggDnn9/Vrml1EsZ9RG46dbnGWeChvei
	 WgdKvkd0iLU4BxxZgKP2U5knsxPdtqrlQLZ+SvrCSEwqEmnQxbuzkk9DaSMPFCXYb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=q7q5V+B3cCmsxKspErFWwh2VIDIgKkqg0EVCluUq4DU=;
	b=Ye6Wuu8oTnAlCXJ4G5XTrQMNUMpXfzoPb/aJ9WUaDwCPTgE7JcbF0SEvN3nXHRZS2Gpp
	 yaP5A8Z0n/GSottQLeLfirXkZFq6j+DFaHXAdm9HGTfkv+FWrrfSTxaDEOoHPlcXZTg5A
	 i/3Tzdm6GQUBNpjQ14U6dhE4DC0AyYD5YczFOq9kSjrPHh3OvtPO+RsIV19SL9gLqD2Eg
	 g6mTy9Gz74l4kkgu9tD7U97e2jozTSSMOHfCjaVTxRlsX/nvlF7GGIn1xblchSQyWYM5J
	 +0h1Vig6gmFFyEDy5W0Qca1VbcT63+3wmrbho6JkT2NZcDPbIdJ6HiV7lSdjhadR4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UdafBgmP;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4FC606A683
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 19:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4FC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UdafBgmP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798574289; x=1830110289;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=qiAhWBiEh07W0iNXta69xZw6RYUaxQfEXDy1QCrsNeo=;
  b=UdafBgmP3W6ByESXZOqAWhakU6wC/ep7EhEtPjashfSbAWLrNe2fQUSd
   XXhB4xozzxKa99uhmf4CWcsPyOQDFUcz9JhoMrOaDfjiaP8GQaKqwm7i/
   QDAsIk3MDQSF0zHzTPtZfcoEU1jQpxj9q09Nz5wOjvgfrg56By0OCD4Kq
   HqDTgxOs8Cb7OJRGEKXQtEn6VnQkLn6I8S5yxF7J3OdRb6NXvlSyAoFUV
   bk177FbPRWFFFsX62pfGF9k6pMZsMuxgxtoG4G2tmXvoTMDhc/6++hpAs
   d153pxVOv8ogsEd2ZOIyUT/aH5GK7md9W5SE47zdWgKtFugXSf6Wz0zJS
   g==;
X-CSE-ConnectionGUID: gpD3qayfTLeb+mdg4dSunQ==
X-CSE-MsgGUID: kw05YxaGTaOB9IMJWJGucA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="397829"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="397829"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:58:08 -0800
X-CSE-ConnectionGUID: WFSFDZe8TFWzY8VZQdp74w==
X-CSE-MsgGUID: n06mSIfnR729yk9s2NsevQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17336841"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 11:58:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidKd-000000004KV-3Yfw;
	Tue, 29 Dec 2026 19:58:03 +0000
Date: Tue, 29 Dec 2026 20:57:57 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 64/64]
 kernel/time/aux_clocks_kunit_test.c:221:6: warning: integer overflow in
 expression of type 'long int' results in '-129542144'
Message-ID: <20261229204705.DnsQWBbl-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   e8acf6dc4eb09f34d55db1fa93a8945f75107db1
commit: e8acf6dc4eb09f34d55db1fa93a8945f75107db1 [64/64] test
config: nios2-randconfig-2000-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229204705.DnsQWBbl-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229204705.DnsQWBbl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229204705.DnsQWBbl-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/time/aux_clocks_kunit_test.c: In function 'mono_conv_large_ratio':
>> kernel/time/aux_clocks_kunit_test.c:221:6: warning: integer overflow in expression of type 'long int' results in '-129542144' [-Woverflow]
      60 * NSEC_PER_SEC,
         ^
   kernel/time/aux_clocks_kunit_test.c:222:7: warning: integer overflow in expression of type 'long int' results in '-259084288' [-Woverflow]
      120 * NSEC_PER_SEC,
          ^
   kernel/time/aux_clocks_kunit_test.c:223:7: warning: integer overflow in expression of type 'long int' results in '-1388626432' [-Woverflow]
      179 * NSEC_PER_SEC,
          ^
   kernel/time/aux_clocks_kunit_test.c:224:7: warning: integer overflow in expression of type 'long int' results in '-388626432' [-Woverflow]
      180 * NSEC_PER_SEC,
          ^
   kernel/time/aux_clocks_kunit_test.c:225:7: warning: integer overflow in expression of type 'long int' results in '611373568' [-Woverflow]
      181 * NSEC_PER_SEC,
          ^
   kernel/time/aux_clocks_kunit_test.c:226:16: warning: integer overflow in expression of type 'long int' results in '-1857093632' [-Woverflow]
      24 * 60 * 60 * NSEC_PER_SEC,
                   ^
   kernel/time/aux_clocks_kunit_test.c:246:20: warning: integer overflow in expression of type 'long int' results in '-1474836480' [-Woverflow]
       if (delta <= 20 * NSEC_PER_SEC) {
                       ^
   In file included from kernel/time/aux_clocks_kunit_test.c:7:
   kernel/time/aux_clocks_kunit_test.c:255:54: warning: integer overflow in expression of type 'long int' results in '1474836480' [-Woverflow]
      KUNIT_EXPECT_LE(test, ktime_mono_to_aux(&conv, -20 * NSEC_PER_SEC), conv.aux_base);
                                                         ^
   include/kunit/test.h:888:31: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     const typeof(left) __left = (left);           \
                                  ^~~~
   include/kunit/test.h:1190:2: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
     KUNIT_BINARY_INT_ASSERTION(test,           \
     ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1187:2: note: in expansion of macro 'KUNIT_EXPECT_LE_MSG'
     KUNIT_EXPECT_LE_MSG(test, left, right, NULL)
     ^~~~~~~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:255:3: note: in expansion of macro 'KUNIT_EXPECT_LE'
      KUNIT_EXPECT_LE(test, ktime_mono_to_aux(&conv, -20 * NSEC_PER_SEC), conv.aux_base);
      ^~~~~~~~~~~~~~~


vim +221 kernel/time/aux_clocks_kunit_test.c

   208	
   209	/*
   210	 * Conversions with large rations must never overflow and wrap around.
   211	 */
   212	static void mono_conv_large_ratio(struct kunit *test)
   213	{
   214		static const s8 percentages[] = {
   215			-60,
   216			60,
   217		};
   218	
   219		static const ktime_t deltas[] = {
   220			0,
 > 221			60 * NSEC_PER_SEC,
   222			120 * NSEC_PER_SEC,
   223			179 * NSEC_PER_SEC,
   224			180 * NSEC_PER_SEC,
   225			181 * NSEC_PER_SEC,
   226			24 * 60 * 60 * NSEC_PER_SEC,
   227			KTIME_MAX / 2,
   228			KTIME_MAX,
   229		};
   230	
   231		for (size_t i = 0; i < ARRAY_SIZE(percentages); i++) {
   232			ktime_t last_mono = KTIME_MIN, last_aux = KTIME_MIN;
   233			struct tk_aux_mono_conv conv;
   234	
   235			setup_aux_mono_conv(&conv, percentages[i], 0, 0);
   236	
   237			for (size_t j = 0; j < ARRAY_SIZE(deltas); j++) {
   238				ktime_t delta = deltas[j];
   239				ktime_t mono, aux;
   240	
   241				mono = ktime_aux_to_mono(&conv, delta);
   242				KUNIT_EXPECT_GE_MSG(test, mono, conv.mono_base, "delta=%lld", delta);
   243				KUNIT_EXPECT_GE_MSG(test, mono, last_mono, "delta=%lld", delta);
   244				last_mono = mono;
   245	
   246				if (delta <= 20 * NSEC_PER_SEC) {
   247					aux = ktime_mono_to_aux(&conv, delta);
   248					KUNIT_EXPECT_GE_MSG(test, aux, conv.aux_base, "delta=%lld", delta);
   249					KUNIT_EXPECT_GE_MSG(test, aux, last_aux, "delta=%lld", delta);
   250					last_aux = aux;
   251				}
   252			}
   253	
   254			KUNIT_EXPECT_LE(test, ktime_aux_to_mono(&conv, KTIME_MIN), conv.mono_base);
   255			KUNIT_EXPECT_LE(test, ktime_mono_to_aux(&conv, -20 * NSEC_PER_SEC), conv.aux_base);
   256		}
   257	}
   258	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

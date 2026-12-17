Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477467;
	b=TMKUusRgvaw4YPT4kDlRwELtNFC+yJ4Ymzs3rRDrjmhCw7auPVbYJlC2WyAAFcSzFaG4
	 JTlIuKyELayd2IHf9sp1FbxAeyXIaRtpJNKsEJVdWjiDwebxVDCl2LokMOVaGoAx/GCix
	 VdyQv58WNL9F8TNwXtBlXbxQEDglEb61vachWqLnSOTaBoWKjFdeRf29I3ZHfASeyo3bV
	 PlOWZ4HtP/FtHwiCErV7mF+1wyEH6lpCmF75uBg54mxWBqUAuvnyhmQrLH7/uI6zVa+B5
	 k4f89SvB32JmCkXweV8pWrAEm+qq4qzuPtjzZTMcqUxEb/bsP5Caqi7C89tCR3iwP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477467;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DOjVwuwTkF9OGx8pO1Fr4BcUU92iHOXTx9wNop5VxP4=;
	b=szVmJbSYCx9eG/RtpcsZm28Hk4k+zMAl97Ml6kEEUJs+l4l3Tro59vDky+IPUTnlXYFm
	 79P475j9+cM/uqjU5587ivaWm0kWvB89UisOszTOcdLRTNTq9RwehLsXVB/iUMgbbK6ro
	 9NzpFy9j5/qnysjQWG3TvpFylfmsaSSkxB9tNfj3iEgmHoUU0j3+tuzEZzZ/1SrBuJmcQ
	 vbLz4fYVXmk6KSk7YRa/8ET7MLt6PBoJFS9hgxSLbDF1wvA6iY2JyqGlVhUZOlSE6Tlrk
	 Uf0n4w0z352EczPo6gSDtimMwrjY2AhsAMww/qX92QIGpOWF+tTlcREsL485WG271Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n/LY1h2b";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2775E606A320
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 03:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2775E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n/LY1h2b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797477466; x=1829013466;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DOjVwuwTkF9OGx8pO1Fr4BcUU92iHOXTx9wNop5VxP4=;
  b=n/LY1h2bZ2TZqjjV5ncexdqAUT3xRQT58L/kZSTXIcLp6FOeM4HTQ3hQ
   XyiiGKvEnx82m4Zl56KKuG+p/oO3jH/Oyfh6W/LGedPNzTT9+C6yV8Fi+
   J2QIOOphD7jIcpkqdrTif4t8RYO35yZbIjlEIIsIOhwEWqI8HjcT1a58i
   9BY7FseDsFX7XeAr5LBCBYMZo19zZ60lZZH5RgYMTZw/8B6rnnAQuAy/J
   rGqxladWTd7LVp3BLCNo3Lz1Omw5sN2SCM+A5aHRojpmiKWlCtIKZoqTl
   sfzxdibcTwI1wnJ1x9fT+gTlnd0tAEmQ8ylWBVPs1TigPZSuBBU6cv4mx
   w==;
X-CSE-ConnectionGUID: WR1xA6WtSu63GrlIDXHgRw==
X-CSE-MsgGUID: rf35nvDeSxCAqZMS1Czizw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6545992"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6545992"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:17:45 -0800
X-CSE-ConnectionGUID: yJmVSI9PTMSCQFRpTyF6wQ==
X-CSE-MsgGUID: /0r7ptiqTuaNXmq7t7xv3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18056711"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 16 Dec 2026 19:17:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe1zw-00000000MGZ-1mgq;
	Thu, 17 Dec 2026 03:17:40 +0000
Date: Thu, 17 Dec 2026 11:17:01 +0800
From: kernel test robot <lkp@intel.com>
To: Rong Zhang <i@rong.moe>, Ike Panhc <ikepanhc@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, Sourajyoti Basak <wiz28@protonmail.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	Rong Zhang <i@rong.moe>
Subject: Re: [PATCH v2 5/6] platform/x86: ideapad-laptop: Report battery
 temperature
Message-ID: <20261217110438.sX5J2O7t-lkp@intel.com>
References: <20261217-ideapad-battery-temp-v2-5-c7378a8f3574@rong.moe>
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
Content-Disposition: inline
In-Reply-To: <20261217-ideapad-battery-temp-v2-5-c7378a8f3574@rong.moe>

Hi Rong,

kernel test robot noticed the following build errors:

[auto build test ERROR on e3a6a03b2eae1417a60aaf995e16191c47390ac5]

url:    https://github.com/intel-lab-lkp/linux/commits/Rong-Zhang/platform-x86-ideapad-laptop-Register-battery-hook-after-checking-features/20261217-015341
base:   e3a6a03b2eae1417a60aaf995e16191c47390ac5
patch link:    https://lore.kernel.org/r/20261217-ideapad-battery-temp-v2-5-c7378a8f3574%40rong.moe
patch subject: [PATCH v2 5/6] platform/x86: ideapad-laptop: Report battery temperature
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261217/20261217110438.sX5J2O7t-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217110438.sX5J2O7t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217110438.sX5J2O7t-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/platform/x86/lenovo/ideapad-laptop.c:210:16: error: flexible array member in a struct with no named members
     210 |         __le16 words[];
         |                ^~~~~
   In file included from include/linux/cleanup.h:5,
                    from include/linux/acpi.h:11,
                    from drivers/platform/x86/lenovo/ideapad-laptop.c:11:
   drivers/platform/x86/lenovo/ideapad-laptop.c: In function 'eval_gsbi_word':
   include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
     200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
         |                                                                                  ^
   include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
     205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/overflow.h:420:50: note: in expansion of macro '__must_be_array'
     420 |                 (count) * sizeof(*(p)->member) + __must_be_array((p)->member),  \
         |                                                  ^~~~~~~~~~~~~~~
   include/linux/overflow.h:436:32: note: in expansion of macro 'flex_array_size'
     436 |                 sizeof(*(p)) + flex_array_size(p, member, count),       \
         |                                ^~~~~~~~~~~~~~~
   drivers/platform/x86/lenovo/ideapad-laptop.c:485:38: note: in expansion of macro 'struct_size'
     485 |         if (out_obj->buffer.length < struct_size(gsbi, words, word_index + 1))
         |                                      ^~~~~~~~~~~
   include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
     200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
         |                                                                                  ^
   include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
     205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/overflow.h:421:57: note: in expansion of macro '__must_be_array'
     421 |                 size_mul(count, sizeof(*(p)->member)) + __must_be_array((p)->member))
         |                                                         ^~~~~~~~~~~~~~~
   include/linux/overflow.h:436:32: note: in expansion of macro 'flex_array_size'
     436 |                 sizeof(*(p)) + flex_array_size(p, member, count),       \
         |                                ^~~~~~~~~~~~~~~
   drivers/platform/x86/lenovo/ideapad-laptop.c:485:38: note: in expansion of macro 'struct_size'
     485 |         if (out_obj->buffer.length < struct_size(gsbi, words, word_index + 1))
         |                                      ^~~~~~~~~~~
   include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
     200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
         |                                                                                  ^
   include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
     205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/overflow.h:420:50: note: in expansion of macro '__must_be_array'
     420 |                 (count) * sizeof(*(p)->member) + __must_be_array((p)->member),  \
         |                                                  ^~~~~~~~~~~~~~~
   include/linux/overflow.h:437:40: note: in expansion of macro 'flex_array_size'
     437 |                 size_add(sizeof(*(p)), flex_array_size(p, member, count)))
         |                                        ^~~~~~~~~~~~~~~
   drivers/platform/x86/lenovo/ideapad-laptop.c:485:38: note: in expansion of macro 'struct_size'
     485 |         if (out_obj->buffer.length < struct_size(gsbi, words, word_index + 1))
         |                                      ^~~~~~~~~~~
   include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
     200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
         |                                                                                  ^
   include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
     205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/overflow.h:421:57: note: in expansion of macro '__must_be_array'
     421 |                 size_mul(count, sizeof(*(p)->member)) + __must_be_array((p)->member))
         |                                                         ^~~~~~~~~~~~~~~
   include/linux/overflow.h:437:40: note: in expansion of macro 'flex_array_size'
     437 |                 size_add(sizeof(*(p)), flex_array_size(p, member, count)))
         |                                        ^~~~~~~~~~~~~~~
   drivers/platform/x86/lenovo/ideapad-laptop.c:485:38: note: in expansion of macro 'struct_size'
     485 |         if (out_obj->buffer.length < struct_size(gsbi, words, word_index + 1))
         |                                      ^~~~~~~~~~~


vim +210 drivers/platform/x86/lenovo/ideapad-laptop.c

   208	
   209	struct ideapad_gsbi_data {
 > 210		__le16 words[];
   211	} __packed;
   212	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

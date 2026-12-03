Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273266;
	b=L6MfyO1flGX0L42obDdDPzHWcxqvezIdHi3s6MqdrPyrl5cq9n8PPHh8q7/chuuQrYe/
	 Goy6dpiqJ7pJyb+GQwMCBnf6vFuPwDQfvUajxnt4U/H7s/YbppVKcOyYSQZNAZa9WO5F5
	 nyE1JRVdU/dFdY8MQcgz8BnLsf9emUvdq7iA+uXiu/I6/3alfL/VBsnXXmicNhK2tQ8do
	 Jx67dVgq+Rwc1K7XyqAEA2YpTSxQex1Ddj9FO7AjGOFbQBrLNKnL6XfL1HEeuFGFwyMeQ
	 9Mrl3zXlOMls/Ird4HCwnBSl2BcKDymSz/9lX8wkQO4ClBdO2I7N9jRd74lnCFJmg5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273266;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=w5DDCEF5xQZqB8y2LOjMyXB3XARYjOWIGQ2o25+xPLE=;
	b=jwdEfpTwqXUY68nSTjJ5bn/GUuAUHiDMWKo2k5x9wKEOCWHU4DLBErHHVQsu5q5FWkbW
	 Zqx3dEUd6r16I7gOIIJpXqC0TZtr1hiNzrJ62bpVbScFp0rFqzTL2q5jk+QD+6z4ELmVL
	 GC9i96WiWWL7UrdBVtE/Z6n+/BXer9OR1CjH3qpg16hae5j3c1WP07jBwaMuoQU4sQwpN
	 WqAy6pEiCFhgFh+Jws75msiAGt8HZ7fXSw0EQwwW+z9AzV5MGgiJrl1gpwCnAXCtH9pCc
	 vo9HSABI43YWaUh0bI1uhjEONIyxyRgCSqyZ4JpoCKPwLrsjtzaGxZrnWSjSjvFXvJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzRot8Ed;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1192D606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 04:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1192D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzRot8Ed
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796273266; x=1827809266;
  h=date:from:to:cc:subject:message-id;
  bh=w5DDCEF5xQZqB8y2LOjMyXB3XARYjOWIGQ2o25+xPLE=;
  b=gzRot8EdaPGiZEy8Ul7mhBe8WrmcjTldmMu9kD9JanfNX/kZq7Z+9lwG
   erxr7NTeZyKcuDYMHGMycV5/CVG4Amv7rcbhA9+XGIY9D6U6DqYrrks0i
   7jVHecjpLHjizaPUqel8N2uZZCZWZM7iw0ftAswS15pQSFIdkPU5cj/3V
   jYsjszmtc5YCKzI1fTc7IiTlDlnoVcSjaXfsmBmWOd6GeO4gt3C9EHdzf
   pRwwlAOeBRPr0o9f1+5QJhPpdXpRMDbH79U6h0w6YofJ4qUb61J5PLI/6
   p/9Eg1xrJu6vpnRzCqoWE4h+5QRS0zlXELDGTcUbCWnvLG4JIKhEivikV
   Q==;
X-CSE-ConnectionGUID: rlInSDqcQlGkqKj7nm2UQA==
X-CSE-MsgGUID: 4+3x1y12THWsIpqLwIASdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5214559"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5214559"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 20:47:46 -0800
X-CSE-ConnectionGUID: rJ0MCMUPSt2EQYsywq33AQ==
X-CSE-MsgGUID: eGf9f5VqRMSw/8+K8ISkFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13693595"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 20:47:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYyjN-000000003V8-3kor;
	Thu, 03 Dec 2026 04:47:41 +0000
Date: Thu, 03 Dec 2026 05:47:10 +0100
From: kernel test robot <lkp@intel.com>
To: Shi Lecun <shilc2025@mail.sustech.edu.cn>
Cc: oe-kbuild-all@lists.linux.dev,
 Christian Brauner <christianvanbrauner@gmail.com>,
 Christian Brauner <brauner@kernel.org>
Subject: [brauner-vfs:vfs-7.5.misc 75/93]
 security/apparmor/lsm.c:1052:72: error: 'struct fown_struct' has no member
 named 'cred'
Message-ID: <20261203053748.d2ZDQyMn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git vfs-7.5.misc
head:   cf81e84891af29dea5fac2d3e75ec94ffc72f283
commit: 3b7dbbe4a56462fc9363fc6c8bbded94938d424d [75/93] apparmor: mediate file-generated signals
config: sparc-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203053748.d2ZDQyMn-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203053748.d2ZDQyMn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203053748.d2ZDQyMn-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   security/apparmor/lsm.c: In function 'apparmor_file_send_sigiotask':
>> security/apparmor/lsm.c:1052:72: error: 'struct fown_struct' has no member named 'cred'
    1052 |         return apparmor_task_kill(target, NULL, sig ? sig : SIGIO, fown->cred);
         |                                                                        ^~
>> security/apparmor/lsm.c:1053:1: warning: control reaches end of non-void function [-Wreturn-type]
    1053 | }
         | ^


vim +1052 security/apparmor/lsm.c

  1047	
  1048	static int apparmor_file_send_sigiotask(struct task_struct *target,
  1049						struct fown_struct *fown, int sig)
  1050	{
  1051		lockdep_assert_held(&fown->lock);
> 1052		return apparmor_task_kill(target, NULL, sig ? sig : SIGIO, fown->cred);
> 1053	}
  1054	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

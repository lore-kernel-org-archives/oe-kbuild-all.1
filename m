Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493734;
	b=Rctq2V9p24lpefUjrAJ8SsGicpreHRjvXC/LArXC5YNKP9nX4RbT8ljqcmMUJucKU9zI
	 8Bz7bizeE2xiEUdeLwjdKCtTnytf5QpQV8zFX3DnHESnIKiagBotcLqpfO3qpvdV+hEDC
	 JnRTLz9OPg1x11X/+EyLxc9xtAwAwxYzXyvSYWEQ5kWVrpFzDAktiOZO5N6wsHoxEBaJq
	 BFArkdk8hm0r0Eba8Fr1wjVYSeKjg6MDkYHJgyYXvM4gwZiam6mCdZpKlPsBM0GNp04rB
	 hibxP2QLQ0HR8P8F4P4MjO7xpS4aWv4HYjJ0a34+LQQ25vQUloJN5ciFP3PHlpjKaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493734;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A8XJkIirSTsyNQVUWiFt+UQivG9r80cTr/6D5LkjQug=;
	b=gCpYzog4EfdXyJvHm/Ao8RC1ZZzh4IZ8dwJmgFbC/bvILTMyyGslwTIKhCviMCnGAdRb
	 T/iysUbIyvrpx3S2XJsl9BmJVdvb/n1XADYyfjhORlL5I26ObgNS2ZJFAChnEJyyl90sX
	 eZBYUIxVGQqE1xevsNEO/PSbWz6eX1nhNejrH4Z+MbKA02t5yb3ksHwARStk4znf/iWNO
	 p+wI0awWN8+YJUGPgvANHZcKsQiyTsmQNz19sIxBPxDxV8xqcH+s106iXszDCgubkj/Zp
	 BhFqKdsjMCPhK3aBARYuWJqBCmdpMeaL0+qtrQoWz6q7OM0BqATYeE0/3UlIFQPojNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="m0hFN/O9";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B13A606A329
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 07:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B13A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m0hFN/O9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797493733; x=1829029733;
  h=date:from:to:cc:subject:message-id;
  bh=A8XJkIirSTsyNQVUWiFt+UQivG9r80cTr/6D5LkjQug=;
  b=m0hFN/O9zr2dHcrRmlT1e7gpQp/5tLKt90dy8khX8NUcOnVWfwFHenTY
   M0j/c/CTurulbGECzeMsNrnhBWsGzNKAmhofkh0Fn+lgD2B8KrF/Bh+pb
   0JGCaTp8m4mG80HhXQVjZCrMnKpKwcVSmi41TD2ShZ8Xd//l1lWggt6F8
   t02i77Kmb3LI3e7ezRbjTomxZkBTvkiVSTOEKjsfKDWlvFUu+4i3cC9ad
   ecVvPRZ0fChS417AF9ejaQdixI9iXFPmWBx5VcnV+AQ3/8oFGaQkp7TLH
   FndH6TkvfAPnoI7TPOWec/3yvXo2+WouMkzBUX8AuO11uEY49MWepPKXa
   Q==;
X-CSE-ConnectionGUID: COgLXfInTxiKwMUFcbOhhw==
X-CSE-MsgGUID: /AtnVJCSRne8jLrTIvBJDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6491904"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6491904"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:48:52 -0800
X-CSE-ConnectionGUID: QXyWqdHxRP6y7Jdqs0FlXA==
X-CSE-MsgGUID: Hr2wbDHZTJCVHP08spHbLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17356367"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 16 Dec 2026 23:48:50 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe6EJ-0000000045Z-3xan;
	Thu, 17 Dec 2026 07:48:47 +0000
Date: Thu, 17 Dec 2026 08:48:28 +0100
From: kernel test robot <lkp@intel.com>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: oe-kbuild-all@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: [linux-next:master 4671/22156] htmldocs: Warning:
 Documentation/doc-guide/checktransupdate.rst references a file that doesn't
 exist: Documentation/process/foo.rst
Message-ID: <20261217084642.uLshrc1z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Dongliang,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   7689e5ba871e9f586cf016f475187f3a31f645bd
commit: 64e0d8dcdce89129a075e765b640f5ffc46a3015 [4671/22156] docs: improve translation update checks across locales
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261217/20261217084642.uLshrc1z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217084642.uLshrc1z-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/devicetree/bindings/regulator/siliconmitus,sm5703-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/siliconmitus,sm5703.yaml
>> Warning: Documentation/doc-guide/checktransupdate.rst references a file that doesn't exist: Documentation/process/foo.rst
>> Warning: Documentation/doc-guide/checktransupdate.rst references a file that doesn't exist: Documentation/translations/zh_CN/process/foo.rst
   Warning: Documentation/translations/it_IT/doc-guide/parse-headers.rst references a file that doesn't exist: Documentation/userspace-api/media/Makefile
   Warning: Documentation/translations/ja_JP/SubmittingPatches references a file that doesn't exist: linux-2.6.12-vanilla/Documentation/dontdiff
   Warning: Documentation/translations/ja_JP/process/submit-checklist.rst references a file that doesn't exist: Documentation/translations/ja_JP/SubmitChecklist
>> Warning: Documentation/translations/zh_CN/doc-guide/checktransupdate.rst references a file that doesn't exist: Documentation/process/foo.rst
>> Warning: Documentation/translations/zh_CN/doc-guide/checktransupdate.rst references a file that doesn't exist: Documentation/translations/zh_CN/process/foo.rst
   Warning: Documentation/translations/zh_CN/doc-guide/parse-headers.rst references a file that doesn't exist: Documentation/userspace-api/media/Makefile
   Warning: Documentation/translations/zh_CN/filesystems/gfs2-glocks.rst references a file that doesn't exist: Documentation/filesystems/gfs2-glocks.rst
   Warning: Documentation/translations/zh_CN/filesystems/gfs2-uevents.rst references a file that doesn't exist: Documentation/filesystems/gfs2-uevents.rst
   Warning: Documentation/translations/zh_CN/filesystems/gfs2.rst references a file that doesn't exist: Documentation/filesystems/gfs2.rst
   Warning: Documentation/translations/zh_CN/how-to.rst references a file that doesn't exist: Documentation/xxx/xxx.rst

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556661;
	b=mZ2mrV1sjpqSzVJ4dUgUBaCYSO8gnuxzaJPGcU8xPdW7ZrytR0L5VtWWYsY1oxiOXqHa
	 GpXdS+PWJn0+6LHGFLN91/sI4O5b3/q7f4QmUwFRbRa/+GrT47vDZ3XDFDICkB2VYYREL
	 8ZoSmJx8e77ugH386UY0IQDEnCO+shNsA1//4/wZqT+UsR1RtKE8ovv68z6UpvMY2lqll
	 7mS2ebQctzXKexFcutzZDx70a8JE6uxJut/nBV3sLSlR8Be0x2303w5llRX7EhRCd5C1N
	 4TY/4Y9gEbob11Exd5KLVCZB4DfnvYHnOjB857saujsxPt9C1snLwzzMc7F2f1ku0NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556661;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bA7YUl7ZVd4glkY8UkHykoqrIjY+F0znFOwxH6B29Qc=;
	b=x8nzlypitihwiQev/tfHwBc6wcvISQHDgA2ONS6X5EHCAbUDQjHvPrIBhLmXJHUtoj5D
	 /Yd0xuzHy7aTqeOTEHy50KgUsLnaOmwht+umyVy+j2yVmWbi87n+AlT38j2V+2PsTYhj1
	 KsujiNnT0x1YkGDalQg4zrTc3Yl65P4Q2wTzpaCK/O5aLVL/GakNradMEmjvJ6JmDMkmX
	 w7fnvwZl2rrEKKfRQpimbYetNsvqNYk7gdzFZwOyVsObtSQkMHpwA4E4RR9+F+LHup9TV
	 XBenk4rqYKWeuU6t7Bzn/sO5cCqpU74flpheUysqLmAC8sz3n2YNo+8O48gZt8/JCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PhOgRTBi;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3DD606A321
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3DD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PhOgRTBi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556661; x=1828092661;
  h=date:from:to:cc:subject:message-id;
  bh=bA7YUl7ZVd4glkY8UkHykoqrIjY+F0znFOwxH6B29Qc=;
  b=PhOgRTBiHfUTjDIxPMql3utCmWDqy8XK6kiVG/xnAYv1SzkB0X56Rnnm
   jSVLVZlYrJr+UdVB+/kgIYy6ymaCHF0L4JIxRb9E9gmMccod0A7fWGCm4
   K8Q9WvmuykzJhPXZJxzu3J8zoOsidsJUrC0RobE+IUbtLLGaToMC29Q7Y
   Q9eiSibwcdHCOHUcEqvU5lWDVyWbiiWEuihUGBamlUG8V+f7L6OYqxO+f
   1xiLTOLuvsemAe5wAog8OlG+8wGzephZdXkwmaBmABMiqUHG/lfRFhPJH
   tU9nUvkOIwMIiowASAvi2FxI0ThLeXH1UwVWkI19P0M1Of//b0rBbTlMP
   Q==;
X-CSE-ConnectionGUID: UeGEZh9HRjilQGEqnrLeAw==
X-CSE-MsgGUID: n301uksjQTuhvX6B+ktgLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5485866"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5485866"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:31:00 -0800
X-CSE-ConnectionGUID: iaGq6R8OQcSmn9/z3U/N+Q==
X-CSE-MsgGUID: vAu7eYh6SiGRzJpU50gYFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="16455702"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 06 Dec 2026 03:30:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaASF-00000000516-3cAx;
	Sun, 06 Dec 2026 11:30:55 +0000
Date: Sun, 06 Dec 2026 12:29:53 +0100
From: kernel test robot <lkp@intel.com>
To: John Garry <john.garry@linux.dev>
Cc: oe-kbuild-all@lists.linux.dev,
 "Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [mkp-scsi:for-next 114/151] drivers/scsi/sd.c:838
 scsi_disk_release() warn: always true condition '(sdkp->index >= 0) =>
 (0-u32max >= 0)'
Message-ID: <20261206100900.253Ph2Ed-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkp/scsi.git for-next
head:   60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
commit: 61c0f60eeec85d3466d1c27cea71dbcb44019313 [114/151] scsi: sd: support multipath disk
config: xtensa-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206100900.253Ph2Ed-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206100900.253Ph2Ed-lkp@intel.com/

smatch warnings:
drivers/scsi/sd.c:838 scsi_disk_release() warn: always true condition '(sdkp->index >= 0) => (0-u32max >= 0)'

vim +838 drivers/scsi/sd.c

   833	
   834	static void scsi_disk_release(struct device *dev)
   835	{
   836		struct scsi_disk *sdkp = to_scsi_disk(dev);
   837	
 > 838		if (sdkp->index >= 0)
   839			ida_free(&sd_index_ida, sdkp->index);
   840		put_device(&sdkp->device->sdev_gendev);
   841		free_opal_dev(sdkp->opal_dev);
   842	
   843		kfree(sdkp);
   844	}
   845	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

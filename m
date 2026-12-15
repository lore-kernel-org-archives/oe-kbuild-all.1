Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302308;
	b=WLGneaKdQPIXXZSeCDnUov6cOHYL37z/vgsDKe6d3RXI9+1PDTf5Ykftwog2qkij2uDK
	 kViEeH8cmDLTSLHlA4GR5GlJWW+LtT3B5KacWKmxGPNorvbNrf7+tuUt4yypiON9QDiH6
	 E8qS70QBv9lLcaw6tfLxJyAQoaNucUdAroJg8v/fhkZ5db1qA2APspUYnKrIY3soeLTb6
	 JISmx4JjoWS11rUGLk6RqUjsE8QCgpy6E/2mqPTWHhys49VfQnqbAISH4vYnaQpFeMxhD
	 cZ/cC0kdMNcczRd25UlvGziIUHwyq4vj+D4PguGnVgukDV5yT02JFLU/ae+zcjdmhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302308;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=74DzQr1INWS67vZ+8RVycteXHQ2C6WlMYUuQQBNlqXY=;
	b=yt3DdEVe7+7i6x9r26gkOSMhZ6+gNFlK4G2+aBfnzuAHtWX03YsctPrLTD8GCbJtbxts
	 Jr7wfuJo2H9VSo7MLDh9/2juauB5UZjo9bk5A4GMaOPREiwFsfxHREor4sdT9fgQSurfu
	 LtN7xf1c3JE6Oi+KTCs+dczXNuusrZhwGpPM4JNqQvIyZGJaTnu0Uy5Qoli6uDCgfUkeH
	 zzpBtZK1BnBzm3Lfy3OLECL3/OOyf1sxSuORta7uoFmUFGQ1ujzkGyLHva8n8gkksIeCs
	 65gOFMhIIzRPOnL0HJ9SF8s0+HfK7fX/bV+CBA+jiDx4EmQ7TFz7uQUETCqfZWNJsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xdex+G8j;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6228A606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 02:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6228A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xdex+G8j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797302309; x=1828838309;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=hXPE4p23v16NHG9S0tBm+wfkKV+vuJaok5NdlNJSsmQ=;
  b=Xdex+G8jxoqxmgFYsjAk0o36TQtC/o7AX4zqF7eO5gFFNj9pJbqi8dOV
   zr8bBC3Bv7SoY/tIm/CWg5xlgxNBzNzNtxlucMbbNnLOElPWFnTUBaIJ7
   pChlpH00a99eT6n3WKxmK9agRyDWOyCduBv4JzYvPmr9u+m8Qpqp2Zi26
   ZHZ/tsTkpatBPLZ1IuvDbVmftEHkc7Ge6kB/SZgJAhFj2OVZl4pXT50DA
   tg78qmhdSZf+q6xJ3kRG4jVmg6zzb44GDZybOschpI/5mVewNhOzVdCk7
   IgfFothgTJEcQTDBa4P+iWnus/gncHuFCgQ6ww8um2YmTqQSVHTNfexP3
   g==;
X-CSE-ConnectionGUID: VyX6YzMFS5+bYwFtX8TYIA==
X-CSE-MsgGUID: I4ZYe7VnSVmS/bcHYSl6CA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1107806"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="1107806"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:38:28 -0800
X-CSE-ConnectionGUID: D6Y9NN+BQBGZN+Y8pSVTgw==
X-CSE-MsgGUID: /HE+yKw8RlSBL6gP79QFKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="17440273"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 18:38:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdIQo-0000000033F-0YKi;
	Tue, 15 Dec 2026 02:38:22 +0000
Date: Tue, 15 Dec 2026 03:37:52 +0100
From: kernel test robot <lkp@intel.com>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jlelli:wip/sched-ext-server-sysfs 6/10] htmldocs:
 Documentation/scheduler/sched-deadline.rst:669: WARNING: Block quote ends
 without a blank line; unexpected unindent. [docutils]
Message-ID: <20261215033216.BfPwsWJX-lkp@intel.com>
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

tree:   https://github.com/jlelli/linux.git wip/sched-ext-server-sysfs
head:   dfe81a9c6cecf70bac6cd519dbf67cbadc837168
commit: 39520e0adc8f051d1bbbc6cff68c881a0c551e7a [6/10] Documentation/sched=
: Add fairserver to sched-deadline
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c2=
1545b74e8dbc62183785d397da73e2442e)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261215/20261215033216=
.BfPwsWJX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215033216.BfPwsWJX-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

   Documentation/power/power_supply_class.rst:211: WARNING: Inline emphasis=
 start-string without end-string. [docutils]
   Documentation/power/runtime_pm:312: ./include/linux/pm.h:3: WARNING: Dup=
licate C declaration, also defined at driver-api/pm/types:290.
   Declaration is '.. c:struct:: dev_pm_info'. [duplicate_declaration.c]
   Documentation/power/runtime_pm:323: ./drivers/base/power/runtime.c:1266:=
 WARNING: Duplicate C declaration, also defined at driver-api/media/camera-=
sensor:117.
   Declaration is '.. c:function:: int pm_runtime_get_if_active (struct dev=
ice *dev)'. [duplicate_declaration.c]
>> Documentation/scheduler/sched-deadline.rst:669: WARNING: Block quote end=
s without a blank line; unexpected unindent. [docutils]
   Documentation/trace/events-landlock:359: ./include/trace/events/landlock=
.h:210: ERROR: Unexpected section title.


vim +669 Documentation/scheduler/sched-deadline.rst

   653=09
   654	 The default value for SCHED_DEADLINE bandwidth is to have dl_runtim=
e_us equal to
   655	 1000000. With rt_period equal to 1000000, by default, it means that=
 -deadline
   656	 tasks can use at most 100%, multiplied by the number of CPUs that c=
ompose the
   657	 root_domain, for each root_domain.
   658	 This means that non -deadline tasks will receive at least 0% of the=
 CPU time,
   659	 and that -deadline tasks will receive their runtime with a guarante=
ed
   660	 worst-case delay respect to the "deadline" parameter. If "deadline"=
 =3D "period"
   661	 and the cpuset mechanism is used to implement partitioned schedulin=
g (see
   662	 :ref:`tasks_cpu_affinity`),
   663	 then this simple setting of the bandwidth management is able to
   664	 deterministically guarantee that -deadline tasks will receive their=
 runtime
   665	 in a period.
   666=09
   667	 Finally, notice that in order not to jeopardize the admission contr=
ol a
   668	 -deadline task cannot fork.
 > 669	=EF=BF=BC
   670	 In addition to SCHED_DEADLINE tasks, the system can run real-time t=
asks using
   671	 SCHED_FIFO or SCHED_RR, and normal tasks using SCHED_OTHER. SCHED_D=
EADLINE
   672	 tasks have higher scheduling priority than real-time tasks, SCHED_F=
IFO and
   673	 SCHED_RR tasks are scheduled according to their priorities, and SCH=
ED_OTHER
   674	 tasks have the lowest priority.
   675=09
   676	 The fair server helps ensure that SCHED_OTHER tasks receive CPU tim=
e when
   677	 real-time tasks are runnable. It enforces a per-CPU runtime for fai=
r-class
   678	 tasks and throttles real-time tasks when necessary.
   679=09

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

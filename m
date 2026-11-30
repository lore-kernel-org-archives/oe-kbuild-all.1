Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022226;
	b=LTV9vml9FnujrkM0MN+e1imP7yWQkY1J5Y2O7Pq6qz03D+GcuMW4L7r06zkJl4gKGO68
	 m5EEo7+qz8Qof6QjmAw2/zubw75Ow7RqZShZBLQiQkwIP8Zn0wEgLmgNmwBjP0jUeF4D2
	 e5PLweeUz/zgfMiOwId2GJtR0rTSLLHdCB4ck6N1n3CbOC8RCho44c2HtyV7exrDrp8+H
	 IU11psjxjUuNnOAN+2gDCCBGUgqXuRKMpA8pQuhfr3bUQg89z4a9CB6+1wMfOf1/IqFkY
	 smarDD4jZhZtnwUwtG/0/J+7gWp1TEMOWiOwbKaYC/3Y3+D194d/EnRHRHd/o8jW5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5EFrsday66WdfAupEkAl1GJxLxmWNltRCgFoK6P/mfo=;
	b=NPYfptuoA4xSSbCwuqWkPCyHWd1snhV3k5FsYOXEU3qP54OCfUS3r+DcMhobEVcdb/f7
	 bw2V1mL6ExrsCzMwWxHuUlvfntTIDwm/oRJZyOP8cWjujrvD/7hX7hKadoDO+8jkRWdzg
	 PZnkIFjIB68SFlcfk4Q3hTZTUqulNqDNqyBjoROeM6zaXhQS2tDJsES508pldk25Y32g5
	 UskWQpQuy6nF+da6VGgrj2g2TNLwWCR+9CULGnDv5YSMr8Nn/HNeBcw5oCoouxWZ+IZRk
	 ro3TD2JTl8lFgfaSOP+Y5Pvaxsfdnk8RHOsjTi/0yqP30EY3Jvs4aRg56kP+tFODxIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MzA5hiVZ;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D444606A336
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 07:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D444606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MzA5hiVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796022224; x=1827558224;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5EFrsday66WdfAupEkAl1GJxLxmWNltRCgFoK6P/mfo=;
  b=MzA5hiVZlsXu5fR/syvCzXQ7xl6SgHQtxOBbLGs2zQfd4NgSwBBkINxu
   qR1uRtYUOAXytNe+6lx52elk+4mgeJS9s7axalytGkXdANMhGbAbaURB8
   tQ2bS1XrCH4A6OFJ7GoD6r1njBN2gXcKFW4VY7IbFoerFbYjD5x7qIefj
   2IS1cwu3TfT4v7+eo0WiNzs2PPL1oEt/6Qa9t8vQ5PoVD9eBXQb2+GROq
   bzz/aZz0ij13qJrSr8kpMf6JwDF0ZJ7S+yNSawT+ks/cUVgd8txGP52A1
   w1aHzS03k6TmMLZEY3Po0k7yGlaiwnqZvnJYzD+I9VEtDnm3Fjw8FmDam
   A==;
X-CSE-ConnectionGUID: sPiFCaCORXy2J7I4ICysOw==
X-CSE-MsgGUID: svsRZ9ZITvO0wYlGh43Row==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4889411"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4889411"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:03:44 -0800
X-CSE-ConnectionGUID: E/VuOe47QiWj1tP7VtZu8w==
X-CSE-MsgGUID: TfGlecjeRPOvDTbk6TDeDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12645220"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 29 Nov 2026 23:03:41 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXvQH-00000001aBB-39N1;
	Mon, 30 Nov 2026 07:03:37 +0000
Date: Mon, 30 Nov 2026 15:03:15 +0800
From: kernel test robot <lkp@intel.com>
To: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>,
	Tobias Schaffner <tobias.schaffner@siemens.com>,
	Viktor Malik <vmalik@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261130145356.NslWEbDE-lkp@intel.com>
References: <20261126130004.127155-6-gmonaco@redhat.com>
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
In-Reply-To: <20261126130004.127155-6-gmonaco@redhat.com>

Hi Gabriele,

kernel test robot noticed the following build errors:

[auto build test ERROR on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Gabriele-Monaco/sched-Add-task-enqueue-dequeue-trace-points/20261126-135947
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261126130004.127155-6-gmonaco%40redhat.com
patch subject: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and BPF kfuncs
config: x86_64-randconfig-008-20250618 (https://download.01.org/0day-ci/archive/20261130/20261130145356.NslWEbDE-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130145356.NslWEbDE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130145356.NslWEbDE-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_event_monitor':
   kernel/trace/rv/rv_trace.h:324:(.text+0xc6): undefined reference to `__tracepoint_event_monitor'
   ld: kernel/trace/rv/rv_trace.h:324:(.text+0xde): undefined reference to `__SCT__tp_func_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_error_monitor':
   kernel/trace/rv/rv_trace.h:328:(.text+0x266): undefined reference to `__tracepoint_error_monitor'
   ld: kernel/trace/rv/rv_trace.h:328:(.text+0x27e): undefined reference to `__SCT__tp_func_error_monitor'
   ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x8): undefined reference to `__tracepoint_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x18): undefined reference to `__tracepoint_error_monitor'
>> ld: kernel/trace/rv/rv_bpf.o:(.static_call_sites+0x4): undefined reference to `__SCK__tp_func_event_monitor'
>> ld: kernel/trace/rv/rv_bpf.o:(.static_call_sites+0x14): undefined reference to `__SCK__tp_func_error_monitor'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

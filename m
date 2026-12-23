Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065644;
	b=dU6eCudxtZQOmkf0QCAYbwg3oiwGTYYgrVuyVEUzmlu2MAqOITMI5606GGhBqSttW3cN
	 bcf2FudedyikPCPZUGVrT2Tsu/Xmk2Od2VvRtOZzMcOaBIFnxz7S+FNFdGYTCHwasUm3+
	 XNpriTEps43LA2NnymAE1xQI8IQYmoxqSHSEg4mA4180cK1WhGnVpBgbqTfGK7pcS+vma
	 Yv/esPbxuWDp8n/nPMHGu2G/QyBOLJ16QEE3trhe/pg8Wh9BVJPOrO6X/oyQPc7fbtgi8
	 TPbZlFj9aniy8UvelXTH6zTT14Lp0epMqe0RyCk1SKE/IdICfr0ejGeXrNyB/FF7Nog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065644;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=loV6kLaK5uOJLegrVsNRV/j/WzWQUXPvByJYSga+1p8=;
	b=AQIH7SiFX4GOX8VKcbX+LZ/jT1supxhKGfB5wGQ3etpK9cdo0wiR+KUsXT/ekF5TfCSU
	 cvIclpQFRTP9I+7w6qoPye2NK2nKpQT2dYPA3PxWgSs24kGAkjYAMW1Yz1wez6aaEbnvH
	 vsTYI58cCdou0R8r6XZHHsM8hhaHkC1O4+YQvTRXmty2/uKUmPtfVvJ6tAFqsMau8dFp2
	 dnSEFKxlU7eOJJBVG5HJFoHAAFCEFwVwR1mL4l092TTfeAbb9Lqb9TGu2nWPM4SH/bdFo
	 jWQdxULpfxSuV5a52dPiXJRvrHfZmU2INYjC8iFsMUBs9bVqR3GBaj7/hpe9kGRIelA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ttv53cM7;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A8D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 22:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ttv53cM7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798065643; x=1829601643;
  h=date:from:to:cc:subject:message-id;
  bh=HIefaF6dgMYW1Vsh43SF5EDUY5fXXCwLVkrQ3VJ6k0Y=;
  b=Ttv53cM71nodOylIefl1jDZ3Vp6nTj/I6fNnWftX8NWEiGouSxThYo41
   X3Y6w+7Un5/GLTo0oeCQFSsNmlBd4cDkbVjcI/JnX0veEngNsVjbTgqz6
   vYemkqDa3+ms3lfH47npeOHkNs0yI8ztE/IzKnNOfsBIdjcUvX9aLz7wO
   0hudg2gkuBzN1bEDlv8Qd7zQqSzVX1SW42ufNAUHsdhcLj2WqOMgegdVJ
   U+sDVu/7RWBoAFoPYDjgTZdHXB+iHP8aRmxboN7hjD19+OeHUWxodKIfD
   qMHp++vUPBh/nbmib/1+QSeJbFw3aKojh0sZCRZ3TZHZ37zFIaPfc3gAQ
   g==;
X-CSE-ConnectionGUID: syig04aXT0y159BZDLv1fg==
X-CSE-MsgGUID: 9V3KJuR9RJabR0tye3iPDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="247274"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="247274"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:40:42 -0800
X-CSE-ConnectionGUID: 029YBX3jR8mkKdEmP7dBhQ==
X-CSE-MsgGUID: mbfFZU6kSqaAvDNTRel/uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19297889"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 23 Dec 2026 14:40:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgV0g-000000001Vj-2hB7;
	Wed, 23 Dec 2026 22:40:38 +0000
Date: Wed, 23 Dec 2026 23:40:08 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18]
 sound/usb/usx2y/usb_stream.c:668:17: warning: variable 'iters' set but not
 used
Message-ID: <20261223233212.ImDu2DQr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 4d87cf94eba5312a272a4ff5d2ea28ed7ef0e9e6 [18/18] ALSA: usx2y: Use standard print API
config: arm64-randconfig-r2102-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223233212.ImDu2DQr-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project b60438191e575262ff44ab5583f2efee7d8e15cb)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223233212.ImDu2DQr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223233212.ImDu2DQr-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from sound/usb/usx2y/us122l.c:15:
>> sound/usb/usx2y/usb_stream.c:668:17: warning: variable 'iters' set but not used [-Wunused-but-set-variable]
     668 |         int frame = 0, iters = 0;
         |                        ^
   1 warning generated.


vim +/iters +668 sound/usb/usx2y/usb_stream.c

030a07e441296c3 Karsten Wiese 2008-07-30  664  
030a07e441296c3 Karsten Wiese 2008-07-30  665  int usb_stream_start(struct usb_stream_kernel *sk)
030a07e441296c3 Karsten Wiese 2008-07-30  666  {
030a07e441296c3 Karsten Wiese 2008-07-30  667  	struct usb_stream *s = sk->s;
030a07e441296c3 Karsten Wiese 2008-07-30 @668  	int frame = 0, iters = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  669  	int u, err;
030a07e441296c3 Karsten Wiese 2008-07-30  670  	int try = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  671  
030a07e441296c3 Karsten Wiese 2008-07-30  672  	if (s->state != usb_stream_stopped)
030a07e441296c3 Karsten Wiese 2008-07-30  673  		return -EAGAIN;
030a07e441296c3 Karsten Wiese 2008-07-30  674  
030a07e441296c3 Karsten Wiese 2008-07-30  675  	subs_set_complete(sk->inurb, i_capture_start);
030a07e441296c3 Karsten Wiese 2008-07-30  676  	subs_set_complete(sk->outurb, i_playback_start);
030a07e441296c3 Karsten Wiese 2008-07-30  677  	memset(sk->write_page, 0, s->write_size);
030a07e441296c3 Karsten Wiese 2008-07-30  678  dotry:
030a07e441296c3 Karsten Wiese 2008-07-30  679  	s->insize_done = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  680  	s->idle_insize = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  681  	s->idle_outsize = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  682  	s->sync_packet = -1;
030a07e441296c3 Karsten Wiese 2008-07-30  683  	s->inpacket_head = -1;
030a07e441296c3 Karsten Wiese 2008-07-30  684  	sk->iso_frame_balance = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  685  	++try;
030a07e441296c3 Karsten Wiese 2008-07-30  686  	for (u = 0; u < 2; u++) {
030a07e441296c3 Karsten Wiese 2008-07-30  687  		struct urb *inurb = sk->inurb[u];
030a07e441296c3 Karsten Wiese 2008-07-30  688  		struct urb *outurb = sk->outurb[u];
4c0a58ef36f3de1 Takashi Iwai  2021-05-17  689  
030a07e441296c3 Karsten Wiese 2008-07-30  690  		playback_prep_freqn(sk, outurb);
030a07e441296c3 Karsten Wiese 2008-07-30  691  		inurb->number_of_packets = outurb->number_of_packets;
030a07e441296c3 Karsten Wiese 2008-07-30  692  		inurb->transfer_buffer_length =
030a07e441296c3 Karsten Wiese 2008-07-30  693  			inurb->number_of_packets *
030a07e441296c3 Karsten Wiese 2008-07-30  694  			inurb->iso_frame_desc[0].length;
d0f3a2eb9062560 Karsten Wiese 2011-12-30  695  
030a07e441296c3 Karsten Wiese 2008-07-30  696  		if (u == 0) {
030a07e441296c3 Karsten Wiese 2008-07-30  697  			int now;
030a07e441296c3 Karsten Wiese 2008-07-30  698  			struct usb_device *dev = inurb->dev;
4c0a58ef36f3de1 Takashi Iwai  2021-05-17  699  
030a07e441296c3 Karsten Wiese 2008-07-30  700  			frame = usb_get_current_frame_number(dev);
030a07e441296c3 Karsten Wiese 2008-07-30  701  			do {
030a07e441296c3 Karsten Wiese 2008-07-30  702  				now = usb_get_current_frame_number(dev);
030a07e441296c3 Karsten Wiese 2008-07-30  703  				++iters;
030a07e441296c3 Karsten Wiese 2008-07-30  704  			} while (now > -1 && now == frame);
030a07e441296c3 Karsten Wiese 2008-07-30  705  		}
030a07e441296c3 Karsten Wiese 2008-07-30  706  		err = usb_submit_urb(inurb, GFP_ATOMIC);
030a07e441296c3 Karsten Wiese 2008-07-30  707  		if (err < 0) {
4d87cf94eba5312 Takashi Iwai  2024-08-07  708  			dev_err(&sk->dev->dev,
4d87cf94eba5312 Takashi Iwai  2024-08-07  709  				"%s: usb_submit_urb(sk->inurb[%i]) returned %i\n",
4d87cf94eba5312 Takashi Iwai  2024-08-07  710  				__func__, u, err);
030a07e441296c3 Karsten Wiese 2008-07-30  711  			return err;
030a07e441296c3 Karsten Wiese 2008-07-30  712  		}
030a07e441296c3 Karsten Wiese 2008-07-30  713  		err = usb_submit_urb(outurb, GFP_ATOMIC);
030a07e441296c3 Karsten Wiese 2008-07-30  714  		if (err < 0) {
4d87cf94eba5312 Takashi Iwai  2024-08-07  715  			dev_err(&sk->dev->dev,
4d87cf94eba5312 Takashi Iwai  2024-08-07  716  				"%s: usb_submit_urb(sk->outurb[%i]) returned %i\n",
4d87cf94eba5312 Takashi Iwai  2024-08-07  717  				__func__, u, err);
030a07e441296c3 Karsten Wiese 2008-07-30  718  			return err;
030a07e441296c3 Karsten Wiese 2008-07-30  719  		}
d0f3a2eb9062560 Karsten Wiese 2011-12-30  720  
030a07e441296c3 Karsten Wiese 2008-07-30  721  		if (inurb->start_frame != outurb->start_frame) {
4d87cf94eba5312 Takashi Iwai  2024-08-07  722  			dev_dbg(&sk->dev->dev,
4d87cf94eba5312 Takashi Iwai  2024-08-07  723  				"%s: u[%i] start_frames differ in:%u out:%u\n",
4d87cf94eba5312 Takashi Iwai  2024-08-07  724  				__func__, u, inurb->start_frame, outurb->start_frame);
030a07e441296c3 Karsten Wiese 2008-07-30  725  			goto check_retry;
030a07e441296c3 Karsten Wiese 2008-07-30  726  		}
030a07e441296c3 Karsten Wiese 2008-07-30  727  	}
030a07e441296c3 Karsten Wiese 2008-07-30  728  	try = 0;
030a07e441296c3 Karsten Wiese 2008-07-30  729  check_retry:
030a07e441296c3 Karsten Wiese 2008-07-30  730  	if (try) {
030a07e441296c3 Karsten Wiese 2008-07-30  731  		usb_stream_stop(sk);
030a07e441296c3 Karsten Wiese 2008-07-30  732  		if (try < 5) {
030a07e441296c3 Karsten Wiese 2008-07-30  733  			msleep(1500);
4d87cf94eba5312 Takashi Iwai  2024-08-07  734  			dev_dbg(&sk->dev->dev, "goto dotry;\n");
030a07e441296c3 Karsten Wiese 2008-07-30  735  			goto dotry;
030a07e441296c3 Karsten Wiese 2008-07-30  736  		}
4d87cf94eba5312 Takashi Iwai  2024-08-07  737  		dev_warn(&sk->dev->dev,
4d87cf94eba5312 Takashi Iwai  2024-08-07  738  			 "%s: couldn't start all urbs on the same start_frame.\n",
4d87cf94eba5312 Takashi Iwai  2024-08-07  739  			 __func__);
030a07e441296c3 Karsten Wiese 2008-07-30  740  		return -EFAULT;
030a07e441296c3 Karsten Wiese 2008-07-30  741  	}
030a07e441296c3 Karsten Wiese 2008-07-30  742  
030a07e441296c3 Karsten Wiese 2008-07-30  743  	sk->idle_inurb = sk->inurb[USB_STREAM_NURBS - 2];
030a07e441296c3 Karsten Wiese 2008-07-30  744  	sk->idle_outurb = sk->outurb[USB_STREAM_NURBS - 2];
030a07e441296c3 Karsten Wiese 2008-07-30  745  	sk->completed_inurb = sk->inurb[USB_STREAM_NURBS - 1];
030a07e441296c3 Karsten Wiese 2008-07-30  746  	sk->completed_outurb = sk->outurb[USB_STREAM_NURBS - 1];
030a07e441296c3 Karsten Wiese 2008-07-30  747  

:::::: The code at line 668 was first introduced by commit
:::::: 030a07e441296c372f946cd4065b5d831d8dc40c ALSA: Add USB US122L driver

:::::: TO: Karsten Wiese <fzu@wemgehoertderstaat.de>
:::::: CC: Jaroslav Kysela <perex@perex.cz>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

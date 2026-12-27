Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359470;
	b=0CT2+UpsdYeZfATyuiHnTWcUAjzkTEeYZ4cF2z4OTaonA/THVm5xGghQcjNbSLg42dfn
	 nWSmzrwd77uW+0UBWXsD+ybwbucrLyI+/s4DnFQgBNUEA6ku4CJdS5Ee7RAis7MPAn2KE
	 ya7vkcl7UPxgJehqfj9gWF1CPX305qgMf9ixLl31HedC5uOMOTqDDlYgUI7+VQ4GcTCQz
	 WLfwc3ZcP17F94jcbw9mKP7NWQsGypozpczbupOgWsLDaPIZkvNSPWstc3h6+Nd/3u9/r
	 gcLB5mI/yndLOXKYRy2oI1tEHmtBb2L1NloM/ThDK7mtmhjeADWiYg+W3hdF+IeHufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359470;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9ftwqAjRUJE7NjkuABPB5I9uWtKIF+Qmqno8d389zTM=;
	b=S/HJzZT6VnITkyXF+uOvMQSZi/toazFAun+xY5WqabldprKBMHqYofbFUslUUs++SWC7
	 4a9oCRrspQ4BNXYc5YUS44wclr7n79B2hTj+j24KTO2xhT8oUWoj64lBfLFmiU+vNutJs
	 Oy8csNXWxP2868MT4RIGf+dsXj7yDtJLH7Q/LHdiXOScpL45zDflxpJqC2eIUQGQrmi/y
	 IwEO2ef4m0dPz6aZvhYRO7pN3pT9p9L2puAfNMSN0xB0pmwmDNixKujI6boXmX3IggAPd
	 DALQNgYccfJn5C2GI5v1gtQvn4VhDuiQRm35NS0br7H2f0kue/bfCoGAnkv8DQz1NPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OU/oVu6B";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FB4606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 08:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OU/oVu6B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798359468; x=1829895468;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9ftwqAjRUJE7NjkuABPB5I9uWtKIF+Qmqno8d389zTM=;
  b=OU/oVu6BkRiJYQDr3taIOCG+6BFr/Sk4L/1w3N/tqaLD4uDf7MPQUgrR
   WWlQaIWAtzTZT5JLUsg0CbWd04wkLIyDbVJXH5i4JisOMmb0SzJXZqOAe
   p+CLbu94cuRTLbmMfTIOCqObmLCKfwD/Ppg2dYY0DQ9Ll5EVxxWTDT4Uu
   JLfDWve6+qTIEV8ALkyC3HHcpPc6gssLmHwAo+ELBL10Lw8Tahhltk3T0
   sWHCVor9DnIWzdyfGlfRRC3tNu457HVnriAVGmvlN7uwY1oLaLrnPszv3
   7u78RgLDGfMeX58WAPondVwvFm8hW9JJx0agsoFRrP/asn+nSUV1uzKZW
   A==;
X-CSE-ConnectionGUID: bx8hpRWSRHWEswrenJ7Avg==
X-CSE-MsgGUID: gA6bcvW3SLiCZ98eLnxbDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7252603"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7252603"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 00:17:47 -0800
X-CSE-ConnectionGUID: G/CVyd8TQ5+IAH9cuFkWQQ==
X-CSE-MsgGUID: wzsHBXKMQRKbc/fzUoDK3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="16643455"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 27 Dec 2026 00:17:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhjRo-000000003JD-0GYM;
	Sun, 27 Dec 2026 08:17:44 +0000
Date: Sun, 27 Dec 2026 09:17:03 +0100
From: kernel test robot <lkp@intel.com>
To: Gabriel Aguiar <gabrielaguiar96@gmail.com>,
	Guillaume Casal <guillaume.casal.42@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - support the trigger motors of Xbox One
 controllers
Message-ID: <20261227090725.0fHoIeFd-lkp@intel.com>
References: <20261226-ff-trigger-rumble-xpad-1@gmail.com>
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
In-Reply-To: <20261226-ff-trigger-rumble-xpad-1@gmail.com>

Hi Gabriel,

kernel test robot noticed the following build errors:

[auto build test ERROR on dtor-input/next]
[also build test ERROR on dtor-input/for-linus linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Gabriel-Aguiar/Input-xpad-support-the-trigger-motors-of-Xbox-One-controllers/20261226-201304
base:   https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git next
patch link:    https://lore.kernel.org/r/20261226-ff-trigger-rumble-xpad-1%40gmail.com
patch subject: [PATCH] Input: xpad - support the trigger motors of Xbox One controllers
config: parisc-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227090725.0fHoIeFd-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227090725.0fHoIeFd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227090725.0fHoIeFd-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/input/joystick/xpad.c: In function 'xpad_play_effect':
>> drivers/input/joystick/xpad.c:1561:7: error: 'FF_TRIGGER_RUMBLE' undeclared (first use in this function); did you mean 'IRQF_TRIGGER_PROBE'?
     case FF_TRIGGER_RUMBLE:
          ^~~~~~~~~~~~~~~~~
          IRQF_TRIGGER_PROBE
   drivers/input/joystick/xpad.c:1561:7: note: each undeclared identifier is reported only once for each function it appears in
>> drivers/input/joystick/xpad.c:1626:31: error: 'union <anonymous>' has no member named 'trigger_rumble'
       packet->data[6] = effect->u.trigger_rumble.left_magnitude / 512;
                                  ^
   drivers/input/joystick/xpad.c:1627:31: error: 'union <anonymous>' has no member named 'trigger_rumble'
       packet->data[7] = effect->u.trigger_rumble.right_magnitude / 512;
                                  ^
   drivers/input/joystick/xpad.c: In function 'xpad_init_ff':
   drivers/input/joystick/xpad.c:1656:42: error: 'FF_TRIGGER_RUMBLE' undeclared (first use in this function); did you mean 'IRQF_TRIGGER_PROBE'?
      input_set_capability(xpad->dev, EV_FF, FF_TRIGGER_RUMBLE);
                                             ^~~~~~~~~~~~~~~~~
                                             IRQF_TRIGGER_PROBE


vim +1561 drivers/input/joystick/xpad.c

  1546	
  1547	#ifdef CONFIG_JOYSTICK_XPAD_FF
  1548	static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect *effect)
  1549	{
  1550		struct usb_xpad *xpad = input_get_drvdata(dev);
  1551		struct xpad_output_packet *packet = &xpad->out_packets[XPAD_OUT_FF_IDX];
  1552		__u16 strong = 0;
  1553		__u16 weak = 0;
  1554	
  1555		switch (effect->type) {
  1556		case FF_RUMBLE:
  1557			strong = effect->u.rumble.strong_magnitude;
  1558			weak = effect->u.rumble.weak_magnitude;
  1559			break;
  1560	
> 1561		case FF_TRIGGER_RUMBLE:
  1562			if (xpad->xtype != XTYPE_XBOXONE)
  1563				return 0;
  1564			break;
  1565	
  1566		default:
  1567			return 0;
  1568		}
  1569	
  1570		guard(spinlock_irqsave)(&xpad->odata_lock);
  1571	
  1572		switch (xpad->xtype) {
  1573		case XTYPE_XBOX:
  1574			packet->data[0] = 0x00;
  1575			packet->data[1] = 0x06;
  1576			packet->data[2] = 0x00;
  1577			packet->data[3] = strong / 256;	/* left actuator */
  1578			packet->data[4] = 0x00;
  1579			packet->data[5] = weak / 256;	/* right actuator */
  1580			packet->len = 6;
  1581			packet->pending = true;
  1582			break;
  1583	
  1584		case XTYPE_XBOX360:
  1585			packet->data[0] = 0x00;
  1586			packet->data[1] = 0x08;
  1587			packet->data[2] = 0x00;
  1588			packet->data[3] = strong / 256;  /* left actuator? */
  1589			packet->data[4] = weak / 256;	/* right actuator? */
  1590			packet->data[5] = 0x00;
  1591			packet->data[6] = 0x00;
  1592			packet->data[7] = 0x00;
  1593			packet->len = 8;
  1594			packet->pending = true;
  1595			break;
  1596	
  1597		case XTYPE_XBOX360W:
  1598			packet->data[0] = 0x00;
  1599			packet->data[1] = 0x01;
  1600			packet->data[2] = 0x0F;
  1601			packet->data[3] = 0xC0;
  1602			packet->data[4] = 0x00;
  1603			packet->data[5] = strong / 256;
  1604			packet->data[6] = weak / 256;
  1605			packet->data[7] = 0x00;
  1606			packet->data[8] = 0x00;
  1607			packet->data[9] = 0x00;
  1608			packet->data[10] = 0x00;
  1609			packet->data[11] = 0x00;
  1610			packet->len = 12;
  1611			packet->pending = true;
  1612			break;
  1613	
  1614		case XTYPE_XBOXONE:
  1615			packet->data[0] = GIP_CMD_RUMBLE; /* activate rumble */
  1616			packet->data[1] = 0x00;
  1617			packet->data[2] = xpad->odata_serial++;
  1618			packet->data[3] = GIP_PL_LEN(9);
  1619			packet->data[4] = 0x00;
  1620			packet->data[5] = GIP_MOTOR_ALL;
  1621			/*
  1622			 * The packet sets all motors, but an effect only has the main
  1623			 * ones or the triggers: keep the last values of the others.
  1624			 */
  1625			if (effect->type == FF_TRIGGER_RUMBLE) {
> 1626				packet->data[6] = effect->u.trigger_rumble.left_magnitude / 512;
  1627				packet->data[7] = effect->u.trigger_rumble.right_magnitude / 512;
  1628			} else {
  1629				packet->data[8] = strong / 512;	/* left actuator */
  1630				packet->data[9] = weak / 512;	/* right actuator */
  1631			}
  1632			packet->data[10] = 0xFF; /* on period */
  1633			packet->data[11] = 0x00; /* off period */
  1634			packet->data[12] = 0xFF; /* repeat count */
  1635			packet->len = 13;
  1636			packet->pending = true;
  1637			break;
  1638	
  1639		default:
  1640			dev_dbg(&xpad->dev->dev,
  1641				"%s - rumble command sent to unsupported xpad type: %d\n",
  1642				__func__, xpad->xtype);
  1643			return -EINVAL;
  1644		}
  1645	
  1646		return xpad_try_sending_next_out_packet(xpad);
  1647	}
  1648	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

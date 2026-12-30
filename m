Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626781;
	b=YhnV4o5g1JIDXpQZN7Q6OxDY39MzJ/+an/wQta0765mY2Bb4XtRjkOnwjzEX9g8aSFbV
	 aM1ul4HgcA19dMP+aEIXMVpuTE4X3/k+v0bFkfgISMEYPMQZ7dUc9y+TP5BGFkMdpnaXR
	 zEq3fcBMQEqV0kUrGQnSkWMpcag71KGEsfY0Rf0VbuOJKtaECbTeY5m12chK9SiZHdB6/
	 +zbE8r1GjXAhnMwykB8xRixyAHUDlC7moHecvA0vHDBTBoL0+gxgJCFz3o7wxDtj2HlPr
	 Kth9XI/PKek5/nKAK8qo5Ts0/wVg6DXHBaFQKUrfxWcjFk/FJqvvP9LHWUsxOKtWPvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626781;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=wX5SkTvD608s5K/5TtGwyUFg2WPyYrkVEar39OeliYU=;
	b=HiDbM0RqOiwSaKonn8jNTEGeNkq4pdb0nRA91HLOAv+tm4ALTQN0VcaZr2TsEPrC2igv
	 t3urwvnqrzjX4t4+7UjAXDJ0PwUCGeE1e1NIUaX5d14Y/FLwsPoxqj2zJmPklfxUllzH0
	 D9l6bvczhdevDUz+Z9lt43/pvzVv6SEElN7InS0IUpf0oWq8cUXuEhfyLOaU/STYzsENA
	 fl3ncymvVBh0omGT8u3V1IDrUajf0WJXgbM8F+PVX8T71nYO6TcVPE3M+Kgq6yk7FkbSO
	 g5390e53/q+5E9az54geTvh4pwKX6cPsUV38xqyPYSckqBQSTjoWTri/1M9yDaKcxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ULd8XsPD;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8898B606A685
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 10:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8898B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ULd8XsPD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wX5SkTvD608s5K/5TtGwyUFg2WPyYrkVEar39OeliYU=;
  b=ULd8XsPDLOsudwjkrKB1VFVyiAiMLZlUx8AEn/y5clIcPdxlwAT5GCbN
   RLlmi7cNTbWNUL4076Pw5Zef6U8IKVZ3updScE32bwL9OQEb9a6yiSIVI
   P+E885j5pj6BYu/5QBgprboUWyrqGpPZmNQVF2fzUU3knk5+sfWmQdu4U
   4=;
X-CSE-ConnectionGUID: YwqFk1h7TEW0TJM1uo0Iyw==
X-CSE-MsgGUID: rlSb3jz1TayE2hXw/VSdjA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,136,1794870000"; 
   d="scan'208";a="312258694"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:32:56 +0100
Date: Wed, 30 Dec 2026 11:32:55 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Stefan_D=F6singer?= <stefandoesinger@gmail.com>
cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 113/150] drivers/misc/cardreader/infineon_usim.c:394:8-24:
 WARNING: usim_fops: .read() and .write() have stream semantic; safe to change
 nonseekable_open -> stream_open. (fwd)
Message-ID: <d6fb4b9-f683-5782-f0b7-cb653bcccff1@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1647708420-1798626776=:14284"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1647708420-1798626776=:14284
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Forwarding in case it's useful.  I don't know the issues involved.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 11:22:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [stefandoesinger-zx297520:dlink 113/150]
    drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops:
    .read() and .write() have stream semantic; safe to change nonseekable_open
    -> stream_open.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Stefan Dösinger" <stefandoesinger@gmail.com>

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   425b4e73e8e091251c49e475d54264206744e624
commit: f88db17ce93d59c3ab61440192fc27a9657f5edf [113/150] start usim driver
:::::: branch date: 2 hours ago
:::::: commit date: 17 hours ago
config: csky-randconfig-r2104-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230111850.h2NiYQZw-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230111850.h2NiYQZw-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops: .read() and .write() have stream semantic; safe to change nonseekable_open -> stream_open.

vim +394 drivers/misc/cardreader/infineon_usim.c

f88db17ce93d59c Stefan Dösinger 2026-08-30  384
f88db17ce93d59c Stefan Dösinger 2026-08-30  385  static int usim_open(struct inode *inode, struct file *file)
f88db17ce93d59c Stefan Dösinger 2026-08-30  386  {
f88db17ce93d59c Stefan Dösinger 2026-08-30  387  	struct miscdevice *miscdev = file->private_data;
f88db17ce93d59c Stefan Dösinger 2026-08-30  388  	struct usim_drv *usim;
f88db17ce93d59c Stefan Dösinger 2026-08-30  389
f88db17ce93d59c Stefan Dösinger 2026-08-30  390  	usim = container_of(miscdev, struct usim_drv, miscdev);
f88db17ce93d59c Stefan Dösinger 2026-08-30  391  	file->private_data = usim;
f88db17ce93d59c Stefan Dösinger 2026-08-30  392  	dev_dbg(usim->dev, "Hello usim open\n");
f88db17ce93d59c Stefan Dösinger 2026-08-30  393
f88db17ce93d59c Stefan Dösinger 2026-08-30 @394  	return nonseekable_open(inode, file);
f88db17ce93d59c Stefan Dösinger 2026-08-30  395  }
f88db17ce93d59c Stefan Dösinger 2026-08-30  396

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1647708420-1798626776=:14284--

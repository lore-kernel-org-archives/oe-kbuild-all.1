Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363476;
	b=OCKfficXGiT6iFBNU9ZXvZXCF/AuTQtpHWJHRei79OXh0c85XmSrbk6eSi1gsfYVosfn
	 KDA8RKuOBaGFhccOe4/g89wSmSvXFobEgG1r45vy+OwfH5bbBipSSrFInTBx5IpGYxSdr
	 crJDsUczy0YRthpTGtDhNu/E2xwMpOHA2PHPElTo2GMqKQ30YQwf6uEYoPXJ6hM8OYHBw
	 miWNMZ2bpnYsAsW1bko7in1c0q/wPsBKhQvNNJ8kkjSLIYBndXhwz09dtEP/M1e/VOeiw
	 4jn5KpKhxLicb+gE8KHmKUSv8HXiaCNc2MV6OP+VnFgACNsAj5Ru5MCv34Ou4suEJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=pAZM7N76gTw2vdXmysPtTRs3GC4yJeMcrvNVMUATAUU=;
	b=xdHj7lMqLO4fXXTrHqWi/1HsKQWN65vNuLHAyVPjZJ2PmV252IB1LwzamxfWmeiRXD6i
	 rmJjC9ooOADtvnDg8xCh6VqwPQknNEjujP1h0L16psHbFJueaLWljPKy98ocQqU2Mvm1r
	 PclYkxBXWbOvWbatFqJHRBrhRRYSZv2CFxHPWuBhlba2Upy2oUgQSOZRfvKWoziSRQpJc
	 O3igNyVKwgTv06PdjPU6GWzsbgtI7XMlKOMuaxinFRP++QnW28t4jGzxYhqAeq8BDb21o
	 fNSDP6yPDBgdMzrDW+KECdqP9v6QvWGBS/5lFKtMs7KsaGBeG8GbnYnzvCWJ7arB6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=QCPE8GjM;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD36E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 09:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD36E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=QCPE8GjM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=pAZM7N76gTw2vdXmysPtTRs3GC4yJeMcrvNVMUATAUU=;
  b=QCPE8GjMZUWQwCB2gL+i4GhSWYQrS1hIOaEhmsacQOCRbyhyUehEuPWX
   BN5HVgYRQGMccnOqY+7W9nQi8ntrq0h4TRZL5EtHm77WcDSxsD6f5sB0w
   YVHb9QsMmKm81v6PauyXK9xnjAkazwqWCEz+KJlXrz4fgpjuOezX5kH79
   4=;
X-CSE-ConnectionGUID: hQkV648ETICJkGiQF9MfTA==
X-CSE-MsgGUID: gtCRczkbRUGtxfG5gioa/Q==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,129,1794870000"; 
   d="scan'208";a="166570827"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 10:24:26 +0100
Date: Sun, 27 Dec 2026 10:24:23 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>, 
    Damien Le Moal <dlemoal@kernel.org>
cc: oe-kbuild-all@lists.linux.dev
Subject: [axboe:block-7.5 12/12] block/blk-zoned.c:951:1-20:
 disk_mark_zone_wplug_need_wp_update() asserts &zwplug->lock is held but
 lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
 (fwd)
Message-ID: <1da2a155-5f99-7175-c25a-47befe2bce13@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Adding __must_hold will cause clang to check callers.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 03:01:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [axboe:block-7.5 12/12] block/blk-zoned.c:951:1-20:
    disk_mark_zone_wplug_need_wp_update() asserts &zwplug->lock is held but
    lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Miroslav Cimerman <mc@raidlab.org>
CC: Jens Axboe <axboe@kernel.dk>
CC: Damien Le Moal <dlemoal@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git block-7.5
head:   09c6a57ac580dd4af6bcfb46911f120db68167d3
commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3 [12/12] block: handle zone write plug errors when the bio fails
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: sparc64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227025139.DKJJEP7R-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227025139.DKJJEP7R-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   block/blk-zoned.c:796:1-20: disk_zone_wplug_abort() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:830:1-20: disk_mark_zone_wplug_dead() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:935:1-20: disk_zone_wplug_update_cond() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
>> block/blk-zoned.c:951:1-20: disk_mark_zone_wplug_need_wp_update() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:967:1-20: disk_zone_wplug_set_wp_offset() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:1389:1-20: disk_zone_wplug_schedule_work() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)
   block/blk-zoned.c:1567:1-20: blk_zone_wplug_prepare_bio() asserts &zwplug->lock is held but lacks __must_hold(&zwplug->lock) or __must_hold_shared(&zwplug->lock)

vim +951 block/blk-zoned.c

0bf0e2e4666822b Damien Le Moal    2025-11-05  944
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  945  /*
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  946   * After a failed write, abort all plugged BIOs of a zone write plug and mark
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  947   * the plug as needing a write pointer update.
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  948   */
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  949  static void disk_mark_zone_wplug_need_wp_update(struct blk_zone_wplug *zwplug)
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  950  {
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24 @951  	lockdep_assert_held(&zwplug->lock);
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  952
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  953  	disk_zone_wplug_abort(zwplug);
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  954  	zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  955  }
09c6a57ac580dd4 Miroslav Cimerman 2026-12-24  956

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

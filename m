Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005633;
	b=kXrj/PTfysbwFv+2XmqUtV4NxmaPy66mBMMTs+kNrjDyAJtCxslT6mF+92JqfiMv6V2C
	 kRGs37g8j8DajLkDp4ZMhxSWBmtW7H2U5MoAPpbAMdch8nmOV4C39fhOd9Eup8JSZ6t8l
	 QX+nW5UySc+CaKBZi301yND97n9l63/1QsmjPlssOXUqvOb0UzB9Zd/NoMDuz7exQy/gP
	 sw5DF3PeudgSZIuG914pNY6pebbW4mO/eO7tZhM5E+ub6+ohljG+OV/iCVkeXq0cCaFTV
	 tsote80k5qQocUCWWVYq4EFGCRiS6szJ29HwO83Fvn7y7ohrJx5xQlSdBkWhnvqsYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005633;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LdED+4OvNt9evtXoBQod94oO2+vFJWb7BRKHHc51bmU=;
	b=Bo40F3m3ALX1vXhi96Lqodg6RJ5HAUPu9eOmK2/dyQnvVstcRp0VyeuPley5QFasVyBc
	 5BReGV5gz3albub87YR7SCN18QxhAyUb1baUKHkVITHaP8vx30TofXq5LQ85oAe1+aWeF
	 eTWXYmprUlh4xQk09bkFuc6JNJXFmLxdP0oQbdXFFGQFj2x0U/Jb/UBqU5k6id0WytVWV
	 cdsGisYyZLrHuM7Z4ej7JsNh/vhHws75Y9BEMeN6gQTpfM4mEf1qEP2ONDaZuorQAUgtJ
	 k9Xam5Ym/lyZ26khMKIGG10mU8TDD0bJoNP5NSSzWB/0dD6jSdhsM4xajCSDJvDzWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CEF606A325
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 16:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CEF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6BAF168C7B; Fri, 11 Dec 2026 17:13:48 +0100 (CET)
Date: Fri, 11 Dec 2026 17:13:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: kernel test robot <lkp@intel.com>
Cc: Scott Mayhew <smayhew@redhat.com>, oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	linux-kbuild@vger.kernel.org, Chris Zankel <chris@zankel.net>,
	Max Filippov <jcmvbkbc@gmail.com>
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference:
 0x711c (section: .init.literal) -> ikheaders_cleanup (section:
 .exit.text)
Message-ID: <20261211161348.GA26527@lst.de>
References: <20261207171941.O8nx8vgR-lkp@intel.com>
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
In-Reply-To: <20261207171941.O8nx8vgR-lkp@intel.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

I have no idea what this even means.  Adding the kbuild list and the
xtensa maintainers to see if someone understand the warning.

On Mon, Dec 07, 2026 at 05:23:08PM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   292ac9b693fa0ccb541abb54c60a8507507ce364
> commit: 65a83a613c4630232fb3e382229719df8558f7ae nfs: split up block layout and SCSI layout support
> date:   9 weeks ago
> config: xtensa-randconfig-r2302-20261205 (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/config)
> compiler: xtensa-linux-gcc (GCC) 15.3.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 65a83a613c46 ("nfs: split up block layout and SCSI layout support")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261207171941.O8nx8vgR-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>, old ones prefixed by <<):
> 
> >> WARNING: modpost: vmlinux: section mismatch in reference: 0x711c (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
> WARNING: modpost: vmlinux: section mismatch in reference: trace_define_generic_fields+0xf4 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
> WARNING: modpost: vmlinux: section mismatch in reference: nfs4blocklayout_init+0x3c (section: .init.text) -> pnfs_unregister_blocklayout (section: .exit.text)
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
---end quoted text---

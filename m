Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619413;
	b=SSq8ookRssnDYzn7xdHeeRU1qYeeMmF08nQBKflvLW1zVaXftyhyrjVSfowLu7SOvfki
	 jM3fhRHnrNYJKvQVF3QOxamQ+LLEZQdh7LrRAcaSxZrcicN9aiCZ5hxpFpSCVkPNWOmdr
	 6ZTcPZ4ypLwYNciKMySdgyAhZywrfLaWbocR6zD9rcQH/ZswUbr1ihsNKpUuyfwzxQarr
	 sJIXNypQerX1TcLdmxZ8FR4qTFkoTqoENaCI53P5KEzO1lcQqMnWz/aMYv6uEdxl19bTD
	 iuuIgSUrDrZZCStuetiTxvrGE8He9ERPqDqxEXXsBbgy6EL6tKk/n88Xp+gwJD1aBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kf6x2I7FkW4Ftb13VdXyVnoZ0zb5+k47wT0eR971s+0=;
	b=Lglnp7aUcscV71JaiTOe0lWk+nomkBfQdj97CmQ8sYXmF1A8RIMOZG5sbt6NMbUDeA3F
	 dfzmDr7+OQPrxKJVHY4P5hTw2frN2vKJ0ilvv2fmzdbsYFXR5XjMJUwPnhZDrro25SPuF
	 +14Yk79MPuqD0ZZWOmdJFDrOb3i+mAQLXULcmtp1pxZIcYoUEpl0I1CwZi2TvXimRCpXK
	 tE+m+xP9hApC72Yt10xZWdG6Mc3voxD7CCf3XDKfeXcxE817bOfpDb0R1lwn51dAERZRc
	 taulOMWKq0BPxT06f5rYM9kdQIcTRy3Vljvi5CV1W2w/HYD3sAxK+Cj+XJ1epPCgnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=X9itRgp7;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A208606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 18:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A208606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=X9itRgp7
Received: from macsyma.thunk.org (pool-173-48-114-195.bstnma.fios.verizon.net [173.48.114.195])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BIIhQKC001053
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 13:43:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797619409; bh=kf6x2I7FkW4Ftb13VdXyVnoZ0zb5+k47wT0eR971s+0=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=X9itRgp7dcEHJc+0J2M4vEmYmeict6fquKHYRej3SVplepPGty+yKXlMty/CIG5HU
	 v6dfO4PwNwww+BkSacPS5tEdJMkMKOtNTAMqW6lTYcg8BMzMeIbemvIhGWPatQMCbb
	 ZNVqVqHdqxdfDIaAuv/RZc9Uq+RJeQc8mznPgOlML2vv6y4rJnjffgZBXZKfSIg6li
	 QIEHj7/KFXzzyuuUBI8WyTllgxRpu2DvloWvTGx0JbxOyxlRg9wFB50rboWlqd2kMN
	 jbVsYj5v+lB9lbupWnpb4miSoWfanvrD851HzZHYPdu8XuZVjyQ5A/2PAmt7xcaDVd
	 HdZphfeXW7dMg==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id BB3A92DEDA04; Fri, 18 Dec 2026 13:43:26 -0500 (EST)
Date: Fri, 18 Dec 2026 13:43:26 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: David Laight <david.laight.linux@gmail.com>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: Re: fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344
 bytes is larger than 1280 bytes
Message-ID: <ayV9SUwDaoC6GpPU@mit.edu>
References: <20261218154953.H56q2FIE-lkp@intel.com>
 <20261218094657.15a6a86f@pumpkin>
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
In-Reply-To: <20261218094657.15a6a86f@pumpkin>

On Fri, Dec 18, 2026 at 09:46:57AM -0500, David Laight wrote:
> On Fri, 18 Dec 2026 15:56:55 +0800
> kernel test robot <lkp@intel.com> wrote:
> 
> > All warnings (new ones prefixed by >>):
> > 
> >    fs/ext4/namei-test.c: In function 'test_namei_dx_index_level_growth_and_fallback':
> > >> fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344 bytes is larger than 1280 bytes [-Wframe-larger-than=]  
> >     1796 | }
> >          | ^
> 
> It is something to do with stack bloat added by the kxSAN options.
> A normal x86-64 has a frame of 576 bytes, allmodconfig 1576.
> Marking all the functions noinline makes no difference so it must be
> somewhere in the function itself.]

I'd argue that stake frame sizes for KUnit test functions is
especially pointless.  It's not like there will be any production code
stacked on top of Kunit functions, and if the stack overflows the
stack, the test will crash / fail, and we can deal with it then.
Static warnings with KUnit tests don't add any value.

It might be that the frame-larger-than warning shouldn't be built on a
allyesconfig, but one that has the KUNIT configs disabled?  Or we can
just ignore any warnings from fs/{ext4,jbd2}/*-test.c.

							- Ted

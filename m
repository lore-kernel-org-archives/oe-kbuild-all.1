Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219797;
	b=zZZcS80W9HFR8ycqQh+o7jUiPG+sv2lcXx+UvwL8Ony9o105BtHdK9eVUyYVoN4kai/7
	 QI7E83Erwd073bV5uJ8RKStjjrvx4RNWSAkAt2BhRr8FTXeKFKd0XLzzoVNrDwpszZ4Ct
	 EAd3hXiDd8kv9Z91tonJ40Rik0yFDzYHErsbikLoC1cWjcd+8b9a12ScJhI58EKvfjpMC
	 se1C/QRNMFBZ1zvFoPE+EDaIVPtgTJuSoU4GFGcUwst0UlegUMQ9kBdxLATHTSZHUNNFd
	 PcBzCQ0WQqIIAZHQq2T7tnlnHJG70oI9wguaRzQjC9B5rttAkk5eByFn9GFmaAIH7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
	b=kk74w1jxB27iQSD1sKdZxQOh/cU0DABWH570sq8weOEcnkT0wvOjrxk6oORPkffD4BTH
	 BRT77N1XGRviwjz6qAmPvXwldJMcmFUm3PszVhwPTtf4WZfzwG5IHWMk8rpkruuhU0//Y
	 d3W1tZ1tnUNVTPynrSVpS5FGtO1z6ePBhzLjOKue0JRElG9SyT6bUfNczGVba5RQavZSV
	 3AIE/mNHjsXsLXSjPiyq+HHYbqUhajt6y7TJInFH88wG6oAEKxkLE28BOyd1oJLKv6L16
	 xpF9z2uqb6RLNpBSxvLSrCv5HW6mduN2xkHgge3oukzBeH5ORbR4rGp6h0QUHTnrSCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iixJzf2n;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31D3606A327
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iixJzf2n
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1d18fbb98so21433795ad.3
        for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 19:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219796; x=1797824596; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
        b=iixJzf2nOE0X0oth8p+VJTyFs/bBbvUp5FafCK0l+kwOsfw0jQnSMqvYdP297xwvIS
         q2N8CQTEK4isxd1VsQ9ptIwuCSf+faSwKqLI4zV5HUR8qhw+OI0FFINCSPfz3ad5mX+F
         TssES1TOFdDAE3Vk719aSyKFR7mqUyZeOxFq5EJR85qXGH5ClKiA5QW9+CVj1jwWJ2T/
         HTjn07jO92mVcAoWc0Rf8r/l2n5mlkN39lPioDWMUrE+Bh61RpMwQ2MAQjIOPqItHyKy
         zIrI8aUwpBhICkAgrxpiNV3ntYe+NKfxPe7UIT3NMdpIIFjpm0bdse2XXhQZXQTLhaKW
         vHGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219796; x=1797824596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
        b=bx6MIHOFEORGYTXaaRbgBgxQGGgothplkHDZRbg8vGHCbPOYJG2psfRXJF30pmzRiu
         C/5QZA0LM8S5Ca7F4naRaahGz1m+w2yeLt3gLOWnXDfMmpkbmzwAwgfFAh5xsscHm2Ja
         8npJfRkfQZnER7NqGzROQmuysmYvpOT1SdGqem/Rpj1XlZsrmvPvpzui8L+67YL0quIm
         xevd7iBOp3m7Yrb8RwobI8hQUtsqCifS/h6GeIUd2ixl9QQ+5Z6pPGz3vvEH+3VbtzBD
         LWh/ZkKbp783V/e6amyX/zdQKUmNnTwnjCe4N1oo5Y7/zkwf7xphDgNpEmyXQfBskuwJ
         1Nxw==
X-Forwarded-Encrypted: i=1; AL+hErHjB+rgjxvaVMW2W3y88cnrxQdW6ofW+DeBIcgbwR2Bu1uCBNidZCaBbjLy3xCiU8a1aYOKF9IyvAags8Sp@lists.linux.dev
X-Gm-Message-State: AB4q+uHoX9CLFiFncTK5ngdyX99+U0qZsFiwcA2O8J9WMaGkVNdrAw+6
	iDabN9ehCPRYiUMkOgFtzjqaYoQGkl1dWrnDQENqsJugiNeXgsWP00Z3
X-Gm-Gg: AZFdTZdRAR7lmGPVZxt3AZ+RmiLMeW74xwn3YKjDEZwD8F6BaNKvdocCzR5hFbhKH4B
	xEBfaByVx8L3EfmIBEMndsPiL3IpmWm/0qmWaXDZIfjiILYgBY51FVhGbUjTczrIOVxoj8emTua
	EnZunUMfqyIJ2ObtZZAhrfrwOdg3NJWEahvBbf4oRDQGa4Y6raxppcSIELjyj1OYZdTwx9r3lTt
	7TccIeN3pz3mkoR03HywSIJqyoqqGy7UklTzEtfcpzP42iGLH1WcOXP8QzNmlCLPkDzd3TJdwmj
	P1F3qWnNUk6jUDJ/iIP4w1OhFGGpnuAcnCupyprGrOB5mBMFaBg4e8+GrzC1UzDzHBi+KdizcRB
	aGf8bTyRZ52X/SLG3APqFORUDLWV1rlwDGTR6dTYuyxr5rPvUDzEUFa01hMkoeup0ZoTmEYEP4W
	NdY1Mtw8xJy/tqdz0QSnVP9/5kgDh+v8oV4ZrLN4GyyyKTMPYYWZhGcr9/cXZ1k2kpe8it5pLC4
	3s4k8q+2d3X6ZKKRBptRQ8LMfGtQUKdNWHemFwlR9xrNYPIKm9ojW4ejEEpku+dexSCuhJ+M4r4
	sS6ldzNeyaJjsZ0jjEyVcgUUcObJCJV/LYMsDAIVrlGm6nYuanLg3AXE8tQbaE7dtA==
X-Received: by 2002:a17:903:18a:b0:2ed:118e:7fa3 with SMTP id d9443c01a7336-2f4a92d7b88mr40666755ad.39.1797219795928;
        Sun, 13 Dec 2026 19:43:15 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm28333615ad.16.2026.12.13.19.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:43:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:43:09 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Linux Memory Management List <linux-mm@kvack.org>
Subject: Re: mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from
 constant value (80000000000000 becomes 0)
Message-ID: <1dfdbf43-2081-4b55-baba-644c39c89e7d@gmail.com>
References: <20261213110650.vnxiuV7u-lkp@intel.com>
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
In-Reply-To: <20261213110650.vnxiuV7u-lkp@intel.com>

On Sun, Dec 13, 2026 at 11:07:57AM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> commit: 9ee6e52616a3231a34236220fb901675fda40291 mm: move drivers/char/mem.c to mm/char-mem.c
> date:   9 weeks ago
> config: arm-randconfig-r2304-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 9ee6e52616a3 ("mm: move drivers/char/mem.c to mm/char-mem.c")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
>    mm/khugepaged.c:1738:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
>
> vim +735 mm/khugepaged.c
>
> [...]
>
> :::::: The code at line 735 was first introduced by commit
> :::::: 05620419776ab07f1d057bdca5be846f263df1fd mm: khugepaged: skip lazy-free folios

I can stably reproduce this issue locally.

It was introduced by commit f2950706871c ("ARM: 8108/1: mm: Introduce
{pte,pmd}_isset and {pte,pmd}_isclear"); LKP points to 9ee6e52616a3 only
because that commit modified mm/Makefile and triggered a full sparse
scan of mm/, while 05620419776a just is the commit that first introduced
pte_dirty() in mm/khugepaged.c.

I have submitted a fix patch to fix it, as follows:

https://lore.kernel.org/linux-mm/20261214033359.1231222-1-vernon2gm@gmail.com/

--
Cheers,
Vernon

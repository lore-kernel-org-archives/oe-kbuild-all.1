Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862721;
	b=yHlr/1TVtpSjOuN+TD5Gvhs37WW7f6FgxOGMrcqftL19kHoevrQUyhKXM9mLuAKAa+kj
	 QSVC1wEWR7uBeMC1pAEkKSm4/rpzKWNCi6Ahy2O7MMIKLqHZOj4nmRUVjinlm+FK4ESa5
	 sc+GT50XifAocFb2v0WlCuu6Z0eqe36JSgtEOTcVNGfshYI9w7P5lz+zoOxWUokfsEmJh
	 q2RAidyhvL9Z+0gkyvhTCMkcXZU2J/d+eUa2tYr+cGOLiiHKW6Wr1pRqFodtfq0pV5Y0N
	 AlfB4UX+SfVQWUNYnI1aNjdkxxob4/Oj8DCtixl5jckLwJEWKLdB8URnEAz5Z6K5IdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
	b=O3w9qqL0u2GEcLTp0TYv7dhH/ZAzLjpz2lI57r0uCn7i7E7sCgZvSG4uY2yQHaku3BP7
	 4VtFb2JdWZmMxTno9SU5hETXHeRjMvh9JXfWimu6iebYvf3qTD5H1tqcBOVN1L3XsHu4L
	 B5jJDZWEVVYbkNllivM2HnIHb4LPbn0CKSL8PVLkyHCASaSZkxOz0ha7gNjucDbyqfpej
	 gt5TrszN8bR/qeAXIy1ISDrBPUoWHJd2x+2db3xmwdp1YHlPkgysqmRCHfV8g33oe60mn
	 yUBivGeqR/1zYOdaRmg0hTKwbcTzjYrMHH9UNsCFKDxjlHo1xvTRQkHp55BFV43n6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KLrwJUnl;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCDE606A333
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCDE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KLrwJUnl
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1150506f8f.3
        for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797862720; x=1798467520; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
        b=KLrwJUnl8UuWZ6dgJBMvj8gnhMMw3EfrlkmqYmoR+jq8lOe58QQzy5NrfQ4sMltJQL
         Gq2/l9caYjEQIpFeu6XZ/IQpWP714C38xjdp4Ksw7jJsTgEecSEa+0PhDyhA2YkBLLhr
         P9NO5J5uEFJqKipMNaWkEKUzRcQode04mujqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862720; x=1798467520;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
        b=1AQpMcCpNOnK1eP6HDiQsz782JRjWWPDasBgeS3+xgSG03l6MKpuptqf4Fh7NZ3kGA
         X//VbZWBhDc7u2xLCr+fhxflj0vGYW7mpISwl6IPKzk3srp76uNlQidT173bC/EJaIOK
         06R5C/s0w/OO9Yy6cYK/G7scy291C406g18Ls+kLjqo1XMJQEz56pe3S1t8w9azdAZ95
         O3ITeE+D4vzvYjN3HcWk8R2YV6/txZeG/fHJzxNzSbpIbj2TK/7q+/I0xegdWp7FA7+4
         rXeWSF/QFmNGSqzrI1N4fDpLynlDfm/VxF1BC3gt7TpwuTIpgOLuO4ZGO5zmMzB93VQd
         IwIg==
X-Forwarded-Encrypted: i=1; AL+hErEefJBdJehl27qSAzcUArSZgK7pxccoZ9v5B+oLYPP4xNaHO8veWEFlR8jwsYAWzJa/dgsiq3kYyJiwKvms@lists.linux.dev
X-Gm-Message-State: AB4q+uExszZN15D97PDH9B47WEglji3BgPLC5BhnGnLT+sF4Gfd3574l
	6mgfd9qCvds0kzSkwj+jf6D6oWhhqZGtBn7HYsujciYKslmozPZXwKYbwR7U/6naYXQ=
X-Gm-Gg: AZFdTZfd4Aeq6CM8/Qrp8p+3bDSO2jf30sa5SoruEYxqpbGhEI+Bjjtx6m4G7LhZ3sl
	r0Vdxzuaih34dOekrL3hbwft9f8jlZ2JJJZfqTGM0iftua2ZvWIa6VePonPWtIzpFyhBRuD55q7
	RVtgczSvHdo6IiSpfcdt8+tH6+UKPgdI5byEhtY0oVtLBUb0Xfqj/Vg9gQqUEIIYm+PveWvOIVG
	mRIlXMmNYpI1mP3e982/g9oxzdYp5yPSHbM/n9ZTMJQgn6d47QsErPF8OFDXv4KlUdgS0pFpMi7
	wUSa7vWfBdcPgRjum5Y2tEYCdX310VEs1cuxMksSJ5kEW8+quweT136EyDFEyNGpGxuI6XBgPQU
	EiETfcDJzotnlcNOxSycpxyWnio4cjLlZ0gd8/WyAoEZsL5S2M9joSCP2R3/ZVYBqjhJ3imWw9d
	GLufiIGO+cqAbMumfCOgi7X7YBrcDJWWz/hfnbezOs9WMm2IMTJIOEeo77nIPgAvp+E4SmSZrWu
	twwJLUvfz6ia7r8Gls1b40raTROAJkkaft4o0qytWBKzdpUHBmI8m7oxW0NhlFUvCHaGWhYhCSl
	qfd4bT/4XEOMt1ZXEz2ARVpVugijns+boew6QiRyZj82dNFdE37ug50srScW3yYdvh/gPi9QMl7
	ddCAvx1xSFPDsFJbddxjrJVREU6yWjhpQmapF0DZh8/1aFLBLMhlU4Eci4SoXipmolxuSU1D7Lh
	KdxL2Y4/Nt+09T8ekSH3N3lgv3+K7zS56SfSzddZNjFvw50eidQLy1OXgcMJzSvo/BGfvWPkneG
	coHMlvw
X-Received: by 2002:a5d:5c89:0:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4eef68e269emr10336996f8f.21.1797862719237;
        Mon, 21 Dec 2026 06:18:39 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm16449743f8f.59.2026.12.21.06.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:18:38 -0800 (PST)
Date: Mon, 21 Dec 2026 14:18:35 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	mm-commits@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [akpm-mm:mm-unstable 173/211] WARNING: modpost: vmlinux: section
 mismatch in reference: constrain_rate_if_locked+0x30 (section: .text) ->
 start_kernel (section: .init.text)
Message-ID: <ayk1Oy2sUyGgmZlv@chrisdown.name>
References: <20261221075710.RamxOrYX-lkp@intel.com>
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
In-Reply-To: <20261221075710.RamxOrYX-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

To save anyone else looking, this is the same 32-bit LoongArch randconfig
business as the reports Andrew looked at last week [0].

Andrew's workaround in e7ef501f86dc ("LoongArch: avoid ELF32 relocation
overflow in debug builds") [1] is in mm-nonmm-unstable but not in
mm-unstable, hence this.

(Also, -fno-merge-debug-strings only removes the .debug_str labels. In the
x86 assembly for a few files I spot chekced those were a fifth to a half of
the local labels needing a relocation, so I wonder if a larger config may
still go over.)

Chris

[0]: https://lore.kernel.org/r/20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org
[1]: https://lore.kernel.org/r/91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org

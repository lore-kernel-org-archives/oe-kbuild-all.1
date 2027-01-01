Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798824564;
	b=jPX6Gr5Xs5zg5/r6BytfJnl0XfL9CvdkO80jnNyLPLAhjCQqLPAylZhHfckeffXpVNbh
	 zwYy0+8QK51CvxiXTRDJHAeta5GBORTWnP2whwgqWwKgGIHgur6atiLQXLS+WqB5fSMAr
	 499554DT7WBxWEjl7Vxf4kVkJuZWcU9fDcSvZySNPGd9v35hc5ltE66s2n5wvnoC8nFl6
	 jxoI2LpJvom0/5O9yvLmSauzsE0TTEXVFqlnVvrnn6B5xFkXFh0QVg7m+dMrlfaPzfUws
	 EoRmOSb8sqUi+4tOhysQJilU3Z/UkAeC8J0sxcr6o26cqCdUsJ8FBGs3uBYUETgWWkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
	b=De1eGM165ShN/5pzeldHAVxHSEtcJxxuw91vyOYU5Oqr+v++jfXJs4C69QaT7wEJOLRH
	 9yOIIF+hUDSs1hM4M6h0ygmCiMOxqHCWwdE7dPyeES6O7Xopv4SLA/jsyNKBCUanzV4w3
	 QXR6JsTcfSmPY93I8U2wsL3UVcDHBYTiVX9U2jF2owSDU68J5egHtZCv78VwIb5zMRSkN
	 UOV9i5a3xRx3gAvHy3DqvZiOEI00PRc9eHulXxV5dlUyDUdeFpsfR9ZYrOA1MOhAz9yOm
	 V/B2OVRAZSkm3Nm+vkeCBQEXPqq9rqrHNz+NzplVTBJIVSnpCA9j5KtqoZMDrDKTzug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ikSQVgLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C86606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 17:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ikSQVgLf
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so74570811fa.0
        for <oe-kbuild-all@lists.linux.dev>; Fri, 01 Jan 2027 09:29:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798824562; cv=none;
        d=google.com; s=arc-20260327;
        b=PrYJepdMNvWDIE/CVTn3HdqsumULGVql8bTYdsJ5pyjzcmvFIA6bGhvGDZ+uLWHEAA
         LZL2iEPVTV2Nop2sQL5b8flR+mTUfvpIjPWuuoMIhtosbE0ffTSWCLXgGm3QpDj7R1Bo
         xoIsAlPITFIhwyVv5hV6PB+eloKbnWdzDGTV/12KiET8tI1CJtjQJ3KzToW1QKu8Elde
         XiPqDaYQ6IP2qZOXh5oTYB8PYooveNcij3TdVYYHNLxeZzjhI7wMkDngmZ83sIfWkJmA
         MuyKxrDyob9vpGAXJ2c1SGHQkjSHykQvw23E0VfkfH226ZV+5PMM0kRf2FHblKn3aG2E
         pcwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        fh=MnOdtuNQMvK+Jo7tYbSgYY/EmH6L3RF+n9Jj1XX7Gk4=;
        b=hDoVhS+2ttqyfFqNeH3kQmW1a7zKy6JuIlyBlepL29t+249GkG1NqjYo6KD5u0eFQb
         ci/fM62ZZDb5IkLZum3JdazPpSXFAl+IlnI6khlsMUPQsYM7Vn9byxTjbfNNP0Pq44Bk
         FKnKxtlk2GjOhXVuOinODxh5kmu1SI1WAzJ6k5GAInKmFEpfL1dB0ErZWLO67GSOZ/h5
         giYSJ+56zk/ChfQm+GXzHj2aTL90RYIY5DUHKuVTrOfWxvSh5e8CW9ebXrFmDixd5KiT
         90Cc/rIH1TcPbjOkIFSljL/JXb09w4toi4hfzPW5oIsAPAEi0XOKLYkKCAmA3xnnixte
         LmoA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798824562; x=1799429362; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        b=ikSQVgLfu03LfXq2lqcfj2nSqY9JKX0CcWuVfqxJypKfDFivz61i/SBpyUST6LEu/k
         8OVXTnRVGJ+qZX+7HaDm/aN2juwYfwaLTBHwIb9Sfi35TEX4CfJoFWkncX3YYPRHQ4v1
         UJXkqcLwrF7eXHllbTeGNmlMaqVg6qY+2U8vbDsh9vSbqNdvWLOB8ingHLL+oQ/swXqn
         6+Qtwew/+ExpJZOiLi3B6vQ/En8oFt0GSvAtZplveztT8md4hUin5N98ubr1oNgmsm2g
         gok6K0Sh0DS7okinNgpP2MGyCaIAK/qjaE+cY2I17FSbu/t3ZBkAEMTIg1X9Dd+1IWR4
         RldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824562; x=1799429362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        b=1yMu8DJZ3cV+JVStiSpvLqX4yUUYAlXIlywhBGELA65oWRGGEny4pWrW7uoSF2Tf8q
         j5GQA4wyp8iox3cMpQm6O56QYCRauXSIib66qnVCOP1w23fHdJCFcG+/IiOEZspw18MQ
         0n6ZTWsXIPShnb/Zp500avAYqUibxHGQ428iyxRM8z0qjXYU9FEDKLMqJKbRN3Mh2JDu
         5qJxa1YGa/dVedexnscD19HZQKnRoU/clRfnR88pGAsIY3hav+3P05YlBm5vqDAWO+rT
         qFHyI3HIX4hzD6mKk9HyMl5Q/+N84t+NV02RQdACP4ZioZDI/MO/cG/Ci6icw9CbAgZk
         J81A==
X-Forwarded-Encrypted: i=1; AL+hErEPxDXhtwLL1feITZdk9meAPZEBDbh6JHFFSURY6DbatTZB6QQ6O0vfY459smDmUrg3BD+9+JvpAlYaTfrj@lists.linux.dev
X-Gm-Message-State: AB4q+uEdhbhFM2KPBSVm0gSZe3vR0iwVnXfxS79cVuZ+sstZulWVcKIx
	UUXK6fsfI+0eeTpYHZJTEu9SezMCOnOcQfr3K6e24VtKQT0Qtl44EOuOmJbsjb0tuCS+fqkUbeA
	Ik+THrRM0oWQT1uaUI0Qft9F21r1kI2HJ3G4ALQTY
X-Gm-Gg: AZFdTZdzZYDogOzoHg26pc20enFUMJX1MYckFnV+k8hqMNwSzWNQouh40piyKblEUwD
	YtCTf+obAI1TmiFZsnB063y8pHVLvHvcJA2s8bpuvkLWjuLOjp0nXz7bql+qQV7jL9I0zxlHKKm
	szabO3UqKEYMVXZV2HNym7lgrQ9MnZb5SLaq+kW5J2mQbjh8XWTSAI9GYPkZOK6Bw/GO8KThfKz
	Awii3nVRXG6WQXgAhZN8F3NJJQ3dNC7ZqtBxxYhHbh0MJhPF95/Hn08RA5085dzq2i2GZWlV5u4
	CJMPnQs7tAFE0QCcjugPvmjZUYUq9ADbLHUkkp1gBFdKX2B6/kPXuTJ1coX3nWnSAr7DdfddMd/
	rdNETF7xZijGiQlWkvApzAIU9Q/g2qptyeYoxsaHdbP+VZV3dGELs1rjw/KOGAmdsbJmNRaViq6
	7trtVWhY20ABh11m6TRO0E1Ka7qvijip9v4n20MgoIuQEzwajPEHB6OvdFBWV3dc3u5yONiYH+X
	8oCp9qlyGtOkdEoY2Cx1Yu5mjX5Ik4kYkSRsA==
X-Received: by 2002:a05:651c:305a:b0:3cc:c3e5:6c3c with SMTP id
 38308e7fff4ca-3ccc3f4b731mr21505471fa.7.1798824561466; Fri, 01 Jan 2027
 09:29:21 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101152516.J9hTMKOt-lkp@intel.com>
In-Reply-To: <20270101152516.J9hTMKOt-lkp@intel.com>
From: Willem de Bruijn <willemb@google.com>
Date: Fri, 1 Jan 2027 12:28:44 -0500
X-Gm-Features: Aa3M54qplPUjj4bpUcnTDsrj1YDtwpI3HuC97zkOnCT-qnMZjA5buGoIExcgvXk
Message-ID: <CA+FuTSeME32b9fT6SwWZRWJ2kypcOY0uToQjDz5pwTG5=s0nNw@mail.gmail.com>
Subject: Re: net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts
 &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)
To: kernel test robot <lkp@intel.com>
Cc: Maoyi Xie <maoyi.xie@ntu.edu.sg>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Network Development <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 9:30=E2=80=AFAM kernel test robot <lkp@intel.com> wr=
ote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
> commit: 7ce5556f255a680d80daa31b1cedecf7f89e2c22 ipv6: flowlabel: take ip=
6_fl_lock across mem_check and fl_intern
> date:   8 months ago
> config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-c=
i/archive/20270101/20270101152516.J9hTMKOt-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 9=
8b2966e5ed3f91141d9dae4ebde87cb32d12a89)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 7ce5556f255a ("ipv6: flowlabel: take ip6_fl_lock across mem_chec=
k and fl_intern")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101152516.J9hTMKOt-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts &ip6_fl_lock is=
 held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_loc=
k)
> >> net/ipv6/ip6_flowlabel.c:467:1-20: mem_check() asserts &ip6_fl_lock is=
 held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_loc=
k)
>
> vim +213 net/ipv6/ip6_flowlabel.c
>
>    207
>    208  static struct ip6_flowlabel *fl_intern(struct net *net,
>    209                                         struct ip6_flowlabel *fl, =
__be32 label)
>    210  {
>    211          struct ip6_flowlabel *lfl;
>    212
>  > 213          lockdep_assert_held(&ip6_fl_lock);
>    214
>    215          fl->label =3D label & IPV6_FLOWLABEL_MASK;
>    216
>    217          if (label =3D=3D 0) {
>    218                  for (;;) {
>    219                          fl->label =3D htonl(get_random_u32())&IPV=
6_FLOWLABEL_MASK;
>    220                          if (fl->label) {
>    221                                  lfl =3D __fl_lookup(net, fl->labe=
l);
>    222                                  if (!lfl)
>    223                                          break;
>    224                          }
>    225                  }
>    226          } else {
>    227                  /*
>    228                   * we dropper the ip6_fl_lock, so this entry coul=
d reappear
>    229                   * and we need to recheck with it.
>    230                   *
>    231                   * OTOH no need to search the active socket first=
, like it is
>    232                   * done in ipv6_flowlabel_opt - sock is locked, s=
o new entry
>    233                   * with the same label can only appear on another=
 sock
>    234                   */
>    235                  lfl =3D __fl_lookup(net, fl->label);
>    236                  if (lfl) {
>    237                          atomic_inc(&lfl->users);
>    238                          return lfl;
>    239                  }
>    240          }
>    241
>    242          fl->lastuse =3D jiffies;
>    243          fl->next =3D fl_ht[FL_HASH(fl->label)];
>    244          rcu_assign_pointer(fl_ht[FL_HASH(fl->label)], fl);
>    245          fl_size++;
>    246          return NULL;
>    247  }
>    248
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

Apparently this was reported now, 8 months after the commit is merged,
because 88e55a447038 (coccinelle: locks: Add must_hold.cocci) was just
merged in the v7.5-rc1 window.

It's a simple two line annotation. I'll send a patch to net-next when it op=
ens.

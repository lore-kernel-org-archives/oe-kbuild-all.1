Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273851;
	b=Oc5cxUjtPK0Y5IWBTUGcFRQgAWM48mzj4Kj9JOenLsXU/tw/hVaS394DOQ278JG5iA91
	 RiCLAx8R62D9XvZxZmom+Gb7duZPW2vlPJjN0i/Oo3JY2GXxIfZbTDBPUb+0NU/BhvM19
	 4ixi4Y6yFG9r6c/c3dqWcV2lMB6EJcrbwIRSdzGf1mfEMbiavAHi3kdOEfoXyC/zOz5ZW
	 GqAdtte+5Qzo+7SraILHpu9CW3e2LI22CjziWf/wIdYrnzBUXLPWJSHnx30m83Xt0VWTI
	 BnS/AxI57/tQZDbltEM8p2sY8czDBTxPJH1dywdOURGzYzTemShSsA/NPJ2E/jed37g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
	b=38rYp3cYpRsyFHiixX4jcveHN1BON55/sKOmubqdeMEMw1vybSCNCGK23o3HEr1+r8+6
	 3u9B7hsKOlhCRfNkNsEoRTCfy6sCyrpBd2JvJ4TbfkNAlP3RpPaT+W1Kkrz73JoGAJGw5
	 GLPKNo9BdTkeBRFQtG9JskQjlrK5TT2TX4XIJD3KFlErs6QMSPRUjAnJmMMke4Wb5WvHS
	 ps4glKV8UQ2Woa+mhav3maAtBD6PhZjewD6qPdrsZ3vqZR4CFYf5gdM3YtCeECBHC7SYE
	 PTBp6G3bjcsV46TdO0YZP3w5MbrOSn7MeW4OM3owWd16Yzuz7s6x/I0iEzXjuekaGRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dv+Uq4x+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B23F606A321
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 18:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B23F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dv+Uq4x+
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-945e6d9ceeaso314870085a.0
        for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 10:44:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273850; cv=none;
        d=google.com; s=arc-20260327;
        b=cksaUnFaLQaj2LSKH8va1SXpOfTEI1cdsdcpnLxwDFzT4wyN0ePOyRzUY3wnTweR0k
         TsYW9ul6FJPyil3H/fPFjfm7SKvyd68KeEJ0BjAjzRY8qCXKX1GrIwFaEp1JTc0VQHlp
         QcotYNQtPDvw9upD/xbg25ECBrV0dag1WRDy5N8RP1CmbLd9iv9fiNlMpJG11kV2xR2X
         aiAhgrTmspTV3n+ncYcy3p+WxjcmOT92F7SfHaPSKded4stxNNL9w0xs0oW5AXCn/Udm
         LWV4ZVkMPq/HnF3S8AEeuZcxp4V4ZmM4+ohPAzdQ2tgHqTN7tuGUfgZwzvaX6A1opyiq
         nOGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        fh=U313yo3Hy1B6RGaXmRwRmBBZwg8tiB6ZuTa8S5xkUBc=;
        b=R6Alic0xN9o4hhHlS0Sli4PB+mDzRFq41CZXVuRPj4S3zJ7XiBofgs/TFic2eAx7gT
         LV3NyCxb8W+xk7Ig0f8vLRvqWVbI7FgR2w99bS6m0rLWFEvwBvhQHUja87FmLyQ2uOy7
         CDVUI1AG81wm6VyU+NKt1gVCIqt2NzkMqXMH383XmDy6FRb2m9WKPPci82veyDKPwO8d
         L+lbziikEzskQQYFGjfLw7vQW/OPyDoePaFOtFXDdiMmy2ZnS/juXPp35g5d0UTDYNzy
         4PE5ldY5EOn0vggfv3bs4wEN3h977MTiB7HiCGB5nFHn51e6e63VQmZ+TNA0Yt3BWUBx
         6xag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273850; x=1797878650; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        b=Dv+Uq4x+nTne4dt8ufwO3MvpsqDMdbZL4tCvqyG3FNswSgrbPqpn5zWUctU9FEvtPH
         snHyCMwy6NXzOHY5Lrqk/oR+RNMDt/Vs2+7Une3kv/3QYp0CLpthN2BvA4St7SD3gcIV
         aSv2K9KwjqnHy3O/Jt8MZaw/csT30EyDl0aVtiwCl+waJuw2UcJ7F/NVUh+ufs1tGOFj
         r11EdH+JBwJarRgFDhl7brBsDos+57ZypVn+rKAJZJ28xrG8XL7YiulsDZNCKEEXgeoY
         xP/f+6tNyQlBIiwGStDaVfGN0zbkSGyFqAZ2pBi6IgW2wcSAuqDlJEEtOi2CdJYZ9gIx
         4Ieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273850; x=1797878650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        b=uMrWRkiVbbaPPtR5af+RZfq5CkR34KbFAxFJUY79SrqKodPHKy195faKxMoJ3Ba7jY
         +7PxlyPcJpLAPi93O3ls/ZUwY816hlxxZ7mCKbd9fU+e1oati30BcTLs0gcSakyO38kR
         Auf45JpeZhnxLSNEDtQ14M67kDVDsozDapDIH4EfbCSkUX2SnBW8zxG0YB31jOifMo8f
         og2TcNNiCOxXaKPSEx5OvKrOQOiXKM24JKDKD/vuxv3uKihYb8dHVlTkIaSOq2GqvZBt
         iMUXelpxposlqg59Swc5mkHayV0JIxEw96OLYd5bdoymTx9gH98pSpryqz/xJhPL5HBy
         qFbQ==
X-Forwarded-Encrypted: i=1; AL+hErESG0NuNWoP9U4RuGhlNjKkO+iYlyiA0v1yhhIynYZJVtQpR+eSSYhrRCywaS3uAYBPr1HdF8AjOI1OJ3TC@lists.linux.dev
X-Gm-Message-State: APuU4Z8ytvM1NuQFnUjAzKtYZCNFuwBbbkPERWhVhtKhbnZbXdOb2BTC
	Kems5y4b4vzB4bm5u1yktjrlklJZikUIkP1BX4YWq5roPaTyUnTyWpi483KMuMrwTamNiwUSrNG
	vcs52yRkA8Uq8anJ1SpRTLegc2JCNgSg=
X-Gm-Gg: AZFdTZcOc2QWRzIxjE+oRXWFMCcJNzp3aNJ16FS0Yev01U5pUNW5IHGnxkDjLxCd4h7
	bSP5HJogPwbXmxsN+o5LhsTze6JzybOs6pifDjXDS21Qhnh0jdbof0l6P63HwytlhVL+BGw4TWR
	bkZVvxNwfSAflhb/Oi82qff00O55X8RS1jIxaKHxWG5djxp1XDG8p61lDVx/omPjOa14QrmXaqn
	arjjFWU3zL/2AY3KJhW9XkCW108sM4bsQDgTJHl0Hwk+IvEPpjQRu97pMoM/p3g40miAaQ3Ebbb
	lcWgyHFtZHJycJ3VJOG25OQqIVelB8EET4zDVImV87j1OJcC/V1LDi8QcAKCILEXwvEUNvg4q5Z
	0aQ8IKwNSHWD0MsRmSzgT2ONJquGz+eFfq8oLrqGoqio3tFBFDCWuT4UZiDIJfRo1nLqQZMkJqK
	co2hVXLtPlihhyowJkwhje9rjO9QAQe79WJYYZSVzZ426qWjTsxd6ds78=
X-Received: by 2002:a05:620a:410d:b0:94a:8bf:19af with SMTP id
 af79cd13be357-94afde89ab7mr1388550685a.30.1797273850367; Mon, 14 Dec 2026
 10:44:10 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207171941.O8nx8vgR-lkp@intel.com> <20261211161348.GA26527@lst.de>
In-Reply-To: <20261211161348.GA26527@lst.de>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Mon, 14 Dec 2026 10:43:59 -0800
X-Gm-Features: Aa3M54orAVExA-PWEC0HkrR9o_6JpMucdqNatwHHI4344pOAnIwke4S7WrPiRnQ
Message-ID: <CAMo8BfJTWqbF3+xe=+38A4HQF2fHo-BP977vUWsMo02F4wqGHw@mail.gmail.com>
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
To: Christoph Hellwig <hch@lst.de>
Cc: kernel test robot <lkp@intel.com>, Scott Mayhew <smayhew@redhat.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Anna Schumaker <anna.schumaker@hammerspace.com>, 
	linux-kbuild@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:13=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
> I have no idea what this even means.  Adding the kbuild list and the
> xtensa maintainers to see if someone understand the warning.

I'm looking at it.

--=20
Thanks.
-- Max

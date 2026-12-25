Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241329;
	b=oZPZg0BW3GGWpVSg+WWvQRejrQa7iTlMdJPzQXijtasPxxUSHdQRBdbJ63uceNS9awON
	 IgCAeDB8qH8l1X1dShUQCq6ndk+JuYMyWgQ2ftvtHOMXnIeIGaexwa9srUYZ70QwoYVft
	 b1T8+7BephdRshKI/0oY+yn7fHwkMi9/t3TUGV1IVDMPtr6yhLqZ0jmdO2rR7ZsyDjy1Y
	 JNjt02rqQ4rUS5EBVVJOgEoYTLrZcPUwdAiiqQtVHcunyVAn5Jgrgsjpkg9U7Kyr4ugrk
	 TuzsroEFfuBWzw2iEwuv4EEBozYBUi5pDEztE0cZk0E3Z1fk/Sad13kQXc8fYHEW4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241329;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mH7bVidmP4/RV4TzlVu/QGfbxN0hAQM+apV2JYaO/lE=;
	b=fd4J0wn5K5EXfl5ZkxPmUyAjpckTACG+wK8vRDKO9vSgbVPeQ48U9d74laMp8QznP7B7
	 TFLRSVlxVh5pdPU4nhX8BszCJtFT3hyqDoJSXooZvcIXu7H9D7dhyZpIIWuDgstMzf3Iz
	 1OWak/jGW/3sIUT7J7VC8KIDroWnFrK87aEe8LWLG6N+aXQoB6sTn9TsfTO3v2LoJSQBY
	 Ko4bNaOjD+lto/ItpDDfNyCQBXamF5kPYCkDJv98Lxwj0sxm1dNBlGvlErnkKLWQ30+EZ
	 nGcaUJfoOcatqE+3P915va8pL/wcEqx0NUVsMfhNqck6s+YV4mBkDl1d96X8P02+SjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7S23Atf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4790A606A320
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 23:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7S23Atf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CAC1F000DA
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 23:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798241328;
	bh=mH7bVidmP4/RV4TzlVu/QGfbxN0hAQM+apV2JYaO/lE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b7S23Atfb1R21Lu8RKSbMK4YIxWeLgIUEFVvwp6+vObthy/8dbE87aN9qVegepOD4
	 t5RWTz7v0ecsBmIirm/SA2wieYDzg4G2Dz6U9gzSiPv1w/8ZDoM6ZGNVbrmGOLFBNy
	 zVXjfK3L1AuK2fhaKnoJGeTcAmrFc5TQVwbCqwIegt3ueUrQfT4mjo9MxybFduKuFF
	 rIuVhSQjXtgRn+ueyS8aZKkrH/bCd8fPhX8PPJvg5fVc0W8/kcgRmMQMlnTi24bcss
	 rIgeYzfruD9pjzUMdWIGmfVYPo0rFlHeuk3tv5qgZfbD1Xw6qOr3/DcsPz/gOcvnFQ
	 Ur8l37nn9etWQ==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so3986008a12.1
        for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 15:28:48 -0800 (PST)
X-Gm-Message-State: AB4q+uFAPcXtPMrbVuqeYXaBpe4xJFKl+02OUQXl20d+qoQELgDFlGG0
	ucgPaTWpGXdHO8pqU0jm1cmB+5mDXz4BKPg03ugDzqbdakWh15pfH0YELYnXpzDm6hHUnYt+/xZ
	Ufghlqcf/YvFYuIcEQ6RW1P+6QfV2p94=
X-Received: by 2002:a05:6402:2713:b0:6d2:f173:66df with SMTP id
 4fb4d7f45d1cf-6d300559a48mr7332354a12.45.1798241327580; Fri, 25 Dec 2026
 15:28:47 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225191239.hXnE786d-lkp@intel.com>
In-Reply-To: <20261225191239.hXnE786d-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 26 Dec 2026 08:28:35 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8_XJ=T7ja+FfSi3uDq5Ko3DG8B1PYgo_KTMnYfjsgzsQ@mail.gmail.com>
X-Gm-Features: Aa3M54rMwTrsyjeybvH7fL5SJPYyo4kIjCIYuMqnooWCXg3rdTk6NIIgKmFz9TM
Message-ID: <CAKYAXd8_XJ=T7ja+FfSi3uDq5Ko3DG8B1PYgo_KTMnYfjsgzsQ@mail.gmail.com>
Subject: Re: fs/smb/server/smb2pdu.c:1911:7-42: opportunity for
 str_enabled_disabled(conn -> rdma_transform_ids & BIT ( SMB2_RDMA_TRANSFORM_ENCRYPTION
 ))
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 3:22=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> commit: f7157d148d05a800a9a24028266f8f821f8b2b98 ksmbd: make RDMA encrypt=
ion diagnostics conditional
> date:   4 months ago
> config: i386-randconfig-2102-20261225 (https://download.01.org/0day-ci/ar=
chive/20261225/20261225191239.hXnE786d-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: f7157d148d05 ("ksmbd: make RDMA encryption diagnostics condition=
al")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261225191239.hXnE786d-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> fs/smb/server/smb2pdu.c:1911:7-42: opportunity for str_enabled_disable=
d(conn -> rdma_transform_ids & BIT ( SMB2_RDMA_TRANSFORM_ENCRYPTION ))
Okay, I will change it.
Thanks.

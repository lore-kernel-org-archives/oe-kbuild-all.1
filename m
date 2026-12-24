Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144231;
	b=jvP6giM3p0bAQ35ELpzGmkx1BBC0XV0HZMgXb3mIELrcDnvQjfaGJkKA5ewdCqyaIR0C
	 ygn8rKhExpJKCYbi+Bphlrv491BsP+Txox2Wz1Iu5NYtS4bzLL+sO8euOZx0uerCbVcrj
	 YOwbBcY85jj87WrWWzKEgDA9Vhz6RpE0/UBBOompbNvDt5wdRDYcsjGiip36tMU9xspFT
	 6vLRgCSOX2fSb/IyDRRgUO1o/qgkG+Ry5MWPPH1weShVUt34arpxUIBJELMucjtke74KH
	 h4nqP0r8lboutY06Ibs15rwn7QOC0egPFFRcFyBjU4XBROowX9xJxuE3deDeIRFzTdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WGzu4pQqmdF5BvPe2yh2bCIaMHuuuzM0q+t8nwa59uU=;
	b=YaVLbpGgXAHiL1tsbt96ujwplBhmXiZ5GcCyjxM7EUek97suLMPiWVv9MTMiqWMjreOP
	 SDxf2HS5PjblHjo7rSG/ztEW+6j03x4lbn6NoaztYXO+a6DoWk2oYoF+kJsrNqGc0Dfir
	 qcnLa3XkHEbCWhx8KlTK7CMHuj9ze0mtrRBoOm0Y767ZIDCRvDy+J4C+ro2tlMJrXYHh8
	 +cdik3u0jOCeQEkr6SSho3MO2XwMnnsZbSBpRuIdWcr09ErAyEjee1D0+Lg87YUTL5Oya
	 aqXt2qQntWwbwhdMDMsj5EGW2B1BR9Vd9C+eV+5fPY0UkTGJ5M62ipySJo+CVMz1eFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqbb3GuX;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F9A606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 20:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqbb3GuX
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92106d5371dso40174846d6.1
        for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 12:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144230; x=1798749030; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WGzu4pQqmdF5BvPe2yh2bCIaMHuuuzM0q+t8nwa59uU=;
        b=yqbb3GuXjBBh7w5NEGq5v7i725qul4dQf+9VcAXiVuwMnHThd9+w9aXwfVhj8Ou+wJ
         tJgOXMKrzK273IXcsO/ZslNkOdVrkQYe9uXT9j4gZvur7SAfmGGYOmOWfRd2cF43xjo7
         EKENWZGziXVfLa26QQIyTI+LonBlRb4vkVqLPHApxtekt4GE/Q2P6WxUUUVgNIeNa1yl
         QPMaJ3O9jKP1b07/htxO6l1BBqbu7VGSKH+j7h+Mbd5FEUvPz5uEHXtOPO9T54JpBo/1
         Fa7TLT1rRjuXn9Fm6hkAAOrZG4QU+Gqym6lEWHJRf2TCgTwbtfdDmdD/XobSDXcjbkDc
         kr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144230; x=1798749030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WGzu4pQqmdF5BvPe2yh2bCIaMHuuuzM0q+t8nwa59uU=;
        b=jVyxYzzBdppYXf8ZAHkMqCG+oAb2KbyxGmyLLW/2+9uVMg44Y0OrqPtSs1Bt1/VZMj
         L+FSxUa37C/Vqcs1kE1nLjHqMthrXdKlry98TrcI8rKlgb7kw0l2zUbTeFzUQuXt6UOb
         EkPuc6UYRs0KWobucuoTHkeDr+Doy3EgEuoHPGos1DHrJ7TNUjjVSKQtPqSCeByR8xYf
         IkZORalIXFCP+ozoPgQ2Y1FAxUnTGWpgzFoeJ+ccpBRpZ2HpFvQNxsCabYMxeayEiX4V
         XrKMYaKQ2ATFsu2GMOj6vyxbYVpS5jwvaCkQQPBP3QekLRc6hJt9L7ONHbwZuQ2jMFt8
         xsRA==
X-Forwarded-Encrypted: i=1; AL+hErERV+BgKVKvlmSSUdnboa5nfx3GPVrAqkVBE8Gua6Sw+mzQivqIst7wegTGv7q0sNwtrra0em6Mn91YoNu7@lists.linux.dev
X-Gm-Message-State: AB4q+uGAP8xdDx2hi6sKyNcuBYTf51QYBNKzNpMowt+kLPZRGz9U+L+b
	vVvCH1bCj+JPRbvLkG59UNp6AFyBFfbxilLXJZ+Air/XBg8Cmq0e8wul
X-Gm-Gg: AZFdTZfahht3KdoTq1T0+lpp6xCfLwzMN3TcGkIHpWGxOig/8lkvptFj8vZY025VpHQ
	Z/kXWbqAEFOAgVcUSdXXAXqMrYpKUx6pQHsvPdtfOpswL9LxWuPkEx+kmweDPJQ0jt/qHO30fOe
	Le92Hoq6o3j6Fuw1HQ62QDjjeeL4bROGGZ90LvDjCIB8Xyu070+3hqq3aDfKr2gefEkA986FqZP
	OPlcg+NsqaTAs592nEHArQLNKWIFTb2hxVq50NMNMbQuL/9WDo2tRba7BXZ4zuJtqZrE5TrQzwx
	e9ASPBjuDDi8hcGxkBOm0theacaLfwuSpYoghTEcJNhJ0IucnQyzh4fZ61oB649eGb7pYcStPIK
	r4d52/ll0KUVpbmXrHBigW/4Vi7vhpUD4vD4rL4/Y6GchC7ruQPMbqcqnRBVb5DzXEcT0zhv5ee
	Ofe4U71wox6BFieD+WRISG8HgPlOc0IwqM4uqISgTau3Ptpl42E5Wyr72mR5NLb0xSXuXRB4zBo
	ELCTlTcNwOpDLUjaJ0oG20T50C5vwpVM1tFqrriwrNkE9HyPxNbiXxcLyWYgzKzccMM5Juki8y8
	x6GcWG0KBkKX3LjYYtJUPAfr7aPrh0Kmxv00Bzu+n+/rKgH0EeBae/t4DWhLrKN5SQwxlXvbEOW
	QA3Is
X-Received: by 2002:a05:6214:20ef:b0:921:4321:f5d6 with SMTP id 6a1803df08f44-9249d050ce1mr195459206d6.34.1798144229857;
        Thu, 24 Dec 2026 12:30:29 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm93585816d6.44.2026.12.24.12.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:30:29 -0800 (PST)
Date: Thu, 24 Dec 2026 20:30:22 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Ilya Leoshkevich <iii@linux.ibm.com>
Subject: Re: drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf'
 may write a terminating nul past the end of the destination
Message-ID: <20261224203022.42c6192b@pumpkin>
In-Reply-To: <20261224001953.pryeQyus-lkp@intel.com>
References: <20261224001953.pryeQyus-lkp@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 00:21:52 +0100
kernel test robot <lkp@intel.com> wrote:

> Hi Steffen,
>=20
> First bad commit (maybe !=3D root cause):
>=20
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   e6b0eb46651d498776aabd3d00e438187db6f289
> commit: b290b5bff8505b0eafa04684b10c50cccfc64013 s390/Kconfig: remove PCI=
 dependency from HAS_IOMEM
> date:   2 months ago
> config: s390-randconfig-r2309-20261223 (https://download.01.org/0day-ci/a=
rchive/20261224/20261224001953.pryeQyus-lkp@intel.com/config)
> compiler: s390-linux-gcc (GCC) 10.5.0
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261224/20261224001953.pryeQyus-lkp@intel.com/reproduce)
>=20
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: b290b5bff850 ("s390/Kconfig: remove PCI dependency from HAS_IOME=
M")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261224001953.pryeQyus-l=
kp@intel.com/
>=20
> All warnings (new ones prefixed by >>):
>=20
>    drivers/mtd/devices/mtd_dataflash.c: In function 'dataflash_probe':
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~

These are from a load of inlined calls like:
	status =3D add_dataflash(spi, "AT45DB011B", 512, 264, 9);
when the compiler knows the size for the %s.
(Quite why they are being inlined is another matter...)
There are other calls when the string size is unknown.
The entire stupidity of this warning is that they are much more likely to
overflow and and the compiler is entirely quiet.

Using snprintf() will stop the overflow - but gcc will still bleat.
There isn't a simple way of telling gcc that truncation is fine
(or won't actually happen).

Currently gcc doesn't know enough about scnprintf() to perform
buffer overflow checking - but that might get fixed.

Regardless this should be snprintf().

David


> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
>=20
>=20
> vim +/sprintf +640 drivers/mtd/devices/mtd_dataflash.c
>=20
> 34a82443b79dcda David Brownell      2008-07-30  617 =20
> 1d6432fe10c3e72 David Brownell      2006-01-08  618  /*
> 1d6432fe10c3e72 David Brownell      2006-01-08  619   * Register DataFlas=
h device with MTD subsystem.
> 1d6432fe10c3e72 David Brownell      2006-01-08  620   */
> d89299428062708 Greg Kroah-Hartman  2012-12-21  621  static int add_dataf=
lash_otp(struct spi_device *spi, char *name, int nr_pages,
> d89299428062708 Greg Kroah-Hartman  2012-12-21  622  			     int pagesize=
, int pageoffset, char revision)
> 1d6432fe10c3e72 David Brownell      2006-01-08  623  {
> 1d6432fe10c3e72 David Brownell      2006-01-08  624  	struct dataflash		*=
priv;
> 1d6432fe10c3e72 David Brownell      2006-01-08  625  	struct mtd_info			*=
device;
> 0278fd3fa34fb02 Jingoo Han          2013-07-30  626  	struct flash_platfo=
rm_data	*pdata =3D dev_get_platdata(&spi->dev);
> 34a82443b79dcda David Brownell      2008-07-30  627  	char				*otp_tag =
=3D "";
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  628  	int				err =3D 0;
> 1d6432fe10c3e72 David Brownell      2006-01-08  629 =20
> bf4afc53b77aeaa Linus Torvalds      2026-02-21  630  	priv =3D kzalloc_ob=
j(*priv);
> 1d6432fe10c3e72 David Brownell      2006-01-08  631  	if (!priv)
> 1d6432fe10c3e72 David Brownell      2006-01-08  632  		return -ENOMEM;
> 1d6432fe10c3e72 David Brownell      2006-01-08  633 =20
> ec9ce52ef8f8496 Matthias Kaehlcke   2007-06-28  634  	mutex_init(&priv->l=
ock);
> 1d6432fe10c3e72 David Brownell      2006-01-08  635  	priv->spi =3D spi;
> 1d6432fe10c3e72 David Brownell      2006-01-08  636  	priv->page_size =3D=
 pagesize;
> 1d6432fe10c3e72 David Brownell      2006-01-08  637  	priv->page_offset =
=3D pageoffset;
> 1d6432fe10c3e72 David Brownell      2006-01-08  638 =20
> 1d6432fe10c3e72 David Brownell      2006-01-08  639  	/* name must be usa=
ble with cmdlinepart */
> 1d6432fe10c3e72 David Brownell      2006-01-08 @640  	sprintf(priv->name,=
 "spi%d.%d-%s",
> 44ee998db9eef84 Uwe Kleine-K=C3=B6nig    2024-02-07  641  			spi->control=
ler->bus_num, spi_get_chipselect(spi, 0),
> 1d6432fe10c3e72 David Brownell      2006-01-08  642  			name);
> 1d6432fe10c3e72 David Brownell      2006-01-08  643 =20
> 1d6432fe10c3e72 David Brownell      2006-01-08  644  	device =3D &priv->m=
td;
> 1d6432fe10c3e72 David Brownell      2006-01-08  645  	device->name =3D (p=
data && pdata->name) ? pdata->name : priv->name;
> 1d6432fe10c3e72 David Brownell      2006-01-08  646  	device->size =3D nr=
_pages * pagesize;
> 1d6432fe10c3e72 David Brownell      2006-01-08  647  	device->erasesize =
=3D pagesize;
> 17ffc7ba6d7ea68 Artem B. Bityutskiy 2006-06-22  648  	device->writesize =
=3D pagesize;
> 1d6432fe10c3e72 David Brownell      2006-01-08  649  	device->type =3D MT=
D_DATAFLASH;
> 6c33cafc794d07c Haavard Skinnemoen  2006-11-29  650  	device->flags =3D M=
TD_WRITEABLE;
> 3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  651  	device->_erase =3D =
dataflash_erase;
> 3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  652  	device->_read =3D d=
ataflash_read;
> 3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  653  	device->_write =3D =
dataflash_write;
> 1d6432fe10c3e72 David Brownell      2006-01-08  654  	device->priv =3D pr=
iv;
> 1d6432fe10c3e72 David Brownell      2006-01-08  655 =20
> 87f39f0493edf70 David Brownell      2009-03-26  656  	device->dev.parent =
=3D &spi->dev;
> 004b5e6031f4e9f Brian Norris        2015-10-30  657  	mtd_set_of_node(dev=
ice, spi->dev.of_node);
> 87f39f0493edf70 David Brownell      2009-03-26  658 =20
> 34a82443b79dcda David Brownell      2008-07-30  659  	if (revision >=3D '=
c')
> 34a82443b79dcda David Brownell      2008-07-30  660  		otp_tag =3D otp_se=
tup(device, revision);
> 34a82443b79dcda David Brownell      2008-07-30  661 =20
> 5b7f3a500cd097d Artem Bityutskiy    2008-12-18  662  	dev_info(&spi->dev,=
 "%s (%lld KBytes) pagesize %d bytes%s\n",
> 5b7f3a500cd097d Artem Bityutskiy    2008-12-18  663  			name, (long long)=
((device->size + 1023) >> 10),
> 34a82443b79dcda David Brownell      2008-07-30  664  			pagesize, otp_tag=
);
> 5cacbfa9fe263b7 Jingoo Han          2013-04-06  665  	spi_set_drvdata(spi=
, priv);
> 1d6432fe10c3e72 David Brownell      2006-01-08  666 =20
> 004b5e6031f4e9f Brian Norris        2015-10-30  667  	err =3D mtd_device_=
register(device,
> 3a8fb12ae9fdbb7 Dmitry Baryshkov    2011-06-02  668  			pdata ? pdata->pa=
rts : NULL,
> 3a8fb12ae9fdbb7 Dmitry Baryshkov    2011-06-02  669  			pdata ? pdata->nr=
_parts : 0);
> 1d6432fe10c3e72 David Brownell      2006-01-08  670 =20
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  671  	if (!err)
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  672  		return 0;
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  673 =20
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  674  	kfree(priv);
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  675  	return err;
> 1d6432fe10c3e72 David Brownell      2006-01-08  676  }
> 1d6432fe10c3e72 David Brownell      2006-01-08  677 =20
>=20
> :::::: The code at line 640 was first introduced by commit
> :::::: 1d6432fe10c3e724e307dd7137cd293a0edcae80 [PATCH] spi: mtd dataflas=
h driver
>=20
> :::::: TO: David Brownell <david-b@pacbell.net>
> :::::: CC: Greg Kroah-Hartman <gregkh@suse.de>
>=20


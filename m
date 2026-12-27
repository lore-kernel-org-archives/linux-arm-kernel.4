Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0497606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 14:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=piEUyRnv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JUmnzBkc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=; b=piEUyRnvKE0z/BH2rIezEGHI4f
	FuVrz7/c3jQ90FY+OuiidHc+uS2GUwKfz2jfDSDoTO1eMju4MD/jrx/qQijFk9TnQaJhkYQo1f4xz
	SN8tsKxnlTaxtGXInKGdE71OC8mGNVY4VtPRfCaGE229a3Ee2vQee2aAh2caOS1m+PMliGTjPjhvg
	ERpaIYttDlDxjEQhCzglel05P0wK45aqPiyZWnd1yS1mJNdP6bOk80WS7XH7+b+NAbgDcz4fAbTj2
	VKIg3P79WUg3DkNSWRoMoaLFj58l+OESH0oKFycH1ELCBeRtnggGV3qrSf0m20OAhX0/5TJVBxqe/
	uHd0SI4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhopW-00000000ix1-02yK;
	Sun, 27 Dec 2026 14:02:34 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhopR-00000000ivF-477r
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 14:02:32 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3642419f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 06:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798380148; x=1798984948; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
        b=JUmnzBkc+2r8S7WMAiL1j3pQ5PtTlFmOmQXSIU3UHxkQN65I4+lqSsxfj5X0nrS7Um
         78xPhBJ7UK1DxQoariVlQMPrxe6eRmfFpuGfj9f4XGdDgJFUhUGQUQn41dS7wJluDjho
         Rq4lLyjp0HzK3qmeklbVoiHYAHDEY8GD/Ocz5Z9XRyUjQHpjJGK4a8fYRXp0XnLrLruA
         xFX75HD10XLcleks4aFwu0tH4soncfplyezHinTxw0e6tWKck6gVoOpMieaqDRFL6mwg
         EBdCvrezZaoGD7jhcjQACneHk031dzf9WmcXG73ngmbrQY3D/z7V1Og/ZgKzEw6OEFlZ
         4hog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798380148; x=1798984948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
        b=FR6o9xRu27RyKgqKBs65fwYLC2mpHKWHi8bqX5Uo9jECJWQsEQ3r3Sbw7HD27/iHqC
         2Sq6deCprLEixWU8PepsqcHpz6gfEc2Nmi0NJaIhJhPlXNG/s1k8AlVV3IK5Icn3Llzo
         tvCPm8IZjfRJqWb+HZTho6y3OE3uQGdTJMcU+qrlDY6Je58HbC6bXdmfY/7/rGayN2yn
         9DJLPVRkq6VPwW1/DMVNUZU5fuJPS1NqVBrmJsKIrU3AXFjId2pQpVf07rhdJiXSZWTU
         h65zYKYx0BYxDmBo/roG0R+kkNbZBk24uaPONGf/AF20QdMO8NEKhNfvxdQFfT+hrmwt
         zhzw==
X-Forwarded-Encrypted: i=1; AL+hErGA3BhU0Vmd16TVLPiqUadJb9G25e3FyTmDmQ01E9DoqH6nrRI3ToUHJeTZutgSHXHsA90R1w446g/D369cyEO2@lists.infradead.org
X-Gm-Message-State: AB4q+uFbu8DEGr0qew3dri/8Byj93ssnd+/B0y4gZbxdQg28BOvocymD
	tz90qEsAGVyq98Tqmsn7rRQnPIB2jxYGiiqC8+AdAavNJYXi9+AWzwzhLhtwV2+9Qlk=
X-Gm-Gg: AZFdTZcs1arLRPz7qc9RtROL4fgORkE200EciMZBnMgK/oUzcU5esOSzjhGH14zCuhF
	Ii+wjl0RZPiYolh2mBY8ijWaBaJZi66OFvoX8GLMLTaJkzcCsSGtcUxir/rUXGZepfGkoMaTfSr
	4Ae9Ah0f9krcK+0XxDHAmBwEWmPbIkAeECt5xky+Rx94H5+zd0D29jZII7O6gtXlOV/2zjRYQpp
	ZHx5Shq0CJGvX9Vy08d+vtAoTKPUr+nyL4aNkyYASgZ8Sy3uySMA+t968LC9qG3BZB+QsdYo80c
	lMQG6Eh8cwSUj/tErLZ6Il/94KcaIyJTEVW9PLy0wBFtFZ4rjXqbpC3GFpyn7yLq1ofZzr2SmDl
	smaKy7FGjI6tnK+vvQ0dIJU/qKlcIRI3xWMsGVOHaXIF7B7SFgqBNGZkGnCplByppFmmzF7oF/9
	1uwn/izIcyP7JQ43pIf0SdmOdawUbKygUpGMPNd2qDcyGMlwIrPL7O2BPBeZ//Fn8cr6R0KIQbg
	Im8GR6HxQ1985j5kNAqF0ub9C8/oup/jgNVoOff3FZ1iqAen5VWRaJnYns5EdRNgMcOUiiDpGpG
	jP/o8uWvR42uSHi+cskfiCAaNaGNY4lubdV9gNU3WQy4eTjTa1IGCVEriZp2txpUN4MYoJ2s8fQ
	H5g==
X-Received: by 2002:a5d:584c:0:b0:4f1:58dc:890f with SMTP id ffacd0b85a97d-4f158dc8b3fmr10995053f8f.9.1798380147828;
        Sun, 27 Dec 2026 06:02:27 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm52625271f8f.50.2026.12.27.06.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:02:25 -0800 (PST)
Date: Sun, 27 Dec 2026 15:02:22 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azEZi38YEIVuAT5v@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dwodsxigpgly4lu7"
Content-Disposition: inline
In-Reply-To: <azBmJwDKBRqGDbs7@monoceros>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_060230_036989_D2C32316 
X-CRM114-Status: GOOD (  15.71  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--dwodsxigpgly4lu7
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

On Sun, Dec 27, 2026 at 02:26:15AM +0100, Uwe Kleine-K=F6nig wrote:
> Hello Stefan,
>=20
> On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> > Could you please check if os_check=3D0 as mention here [1] avoid the is=
sue?
>=20
> While the documentation suggests this would work, it doesn't.

After some reports in this thread that os_check=3D0 help, I double checked,
and I still confirm I get

 62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
 62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
 62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
 62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2=
712
 62.52
 62.53 The installed operating system (OS) does not indicate support for Ra=
spberry Pi 5
 62.60 Update the OS or set os_check=3D0 in config.txt to skip this check.

in the bootrom output with the following content of config.txt:

	# Do not modify this file!
	#
	# It is automatically generated upon install or update of either the
	# firmware or the Linux kernel.
	#
	# If you need to set boot-time parameters, do so via the
	# /etc/default/raspi-firmware, /etc/default/raspi-firmware-custom or
	# /etc/default/raspi-extra-cmdline files.

	# Switch the CPU from ARMv7 into ARMv8 (aarch64) mode
	arm_64bit=3D1
	os_check=3D0

	enable_uart=3D1
	upstream_kernel=3D1
	kernel=3Dvmlinuz-7.3.9+deb14-arm64
	# For details on the initramfs directive, see
	# https://www.raspberrypi.org/forums/viewtopic.php?f=3D63&t=3D10532
	initramfs initrd.img-7.3.9+deb14-arm64

	# Inserted by /etc/default/raspi-firmware-custom


	[pi5]
	device_tree=3Dbcm2712-d-rpi-5-b.dtb

Best regards
Uwe

--dwodsxigpgly4lu7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxGmsACgkQj4D7WH0S
/k4IaQf8CxsN1htLgIDfClkzmZuSQKEiDXj6LY8GE08/8RdECwxjNg96zR0FGXgT
gVlnQuqk4QUM646lNarQTs58LTHXdNqfi6jdq0AXgpFgG5dq06mspIiLHy5fIBCL
IMtLEMFvQs97gQdrNvqT6MElVwvlClTZJJBidg2/FexywF6nBwC2/xKYvhbcZ1zZ
xcbZHdvEdN1YAvIhKSLoh5bWe4IeptB4YxO7NWu9OkQiXvldSl0fu/22vhqP7xow
kzAqjtv6kMK5OzbDLY+j0fkP2S66QroIZLtdcgj+5/sZtCps/2xHsQIDOZsqiXHn
Cov0H+LQkSBdE/opnkN13hJ+gb6wog==
=+yhH
-----END PGP SIGNATURE-----

--dwodsxigpgly4lu7--


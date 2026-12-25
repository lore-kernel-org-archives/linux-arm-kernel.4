Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884FA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 13:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jhTfwmjN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cHNNrncz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=; b=jhTfwmjNxArQ8JY0XDqDsWwGwR
	HRsDp78ElIyyVUy2lne13fXw4hpRtW79+xKY1AkE5mJ/EJye6GjtX7ihQqBONcSBZDrXqaBNcujo0
	BvxmQY65CbvL0RSw1eY5hWVsV8s9PMwm+AajmBpeU1edyiniSqtmLEFv9HZGb65O81SpKQqEUtHXT
	PS71GJZ2tv0oCPxKtDNx/dpHTdxCxe/sK/ReUvuHbqLCEdiEjLiSvpJVJcKl2BWIitOfgrzKmKKso
	Q1KRiQikn2AZ0TavRmO4jm8Mfr2dZKLXzDnSj3sENk/Xs94ak+YDyp1qUgeioRqbu0GoGjB9m3ESo
	hH/oHDzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh509-0000000GP3y-0nAl;
	Fri, 25 Dec 2026 13:06:29 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh503-0000000GP3F-3X5n
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 13:06:27 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso24572315e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 05:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798203981; x=1798808781; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
        b=cHNNrnczAbiV3LMo2/VSofL1aTJdCS+UOQ55cwYPYmtNwMkvjPkaFMnZtCKQNTbpsL
         9JVEm3WaxD8BU9QRErwfp/F0X3ZhylspyF9YAKJN2DjxuNGk2JwFizWrcgbp93LOZrI9
         fqZUFQ7tlYQsUPwP6YSVNa18RVMVpdTDOVGDpR2CEBIeb8Rd73SReM7FVTdl7BFaMWVm
         4Hv2FVGlo2bKYSgwYPx3Bv/qdqnuan/zWgFAwtfksrUJR7vWoYU6NPNzkrFtPgI7Wfno
         hLtc/ln9lG18LuuU621BCjOc8yL5ZoQ8yq+uW8LS2lyad65jaVqAjKzcgK8yYTme7BrB
         Lnwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203981; x=1798808781;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
        b=VHPomEj2736XfO6N6NuNi3qT+vdVHI7uvoLk2bQt2nXKQMoc5tuVES++GbM7c8nImz
         ohTUZlR4J06J8aitvVzduaPZOkJj14mCJc6pMGdIHWfkXXGMc2VSfnlr2fBlkNRYTwUM
         PVxY/cgJaNql8ZFAZGIqi0HrCBXrTHs0gzs9iU20ukG/19i+tfG8DAodhIN7eSI4KRFU
         R0XIoA4BdttrjqGMxq5Ab8Pd8KNp4XzBqqh/X5/vcocyj67Dv4gGy7IepvTu/aHCEF6T
         tGJWHQkHDZi2aute371zucAkdfJAS4lf9knUzP51EpIHFtkfSnzWX+B0H2WE+CU3vmgd
         9ddg==
X-Forwarded-Encrypted: i=1; AL+hErHsthDWq97Y9ovcnxeGjDJK89sFwL7DRXGBKBSvX1hugks+30AwHt51aDf5kuW9iEv9PZ00vjOlY+FY8crDNU5Q@lists.infradead.org
X-Gm-Message-State: AB4q+uF29qfkFFVQnfJFNJ0sSATkDAcn/dBHTgDp2EaQx9mdpj5pIG20
	b6txIitjeKH0fObwBzPHRefuxq8kKYLwwrPAPtKMmWgWapMq9DBWMThudvNEnLdghe0=
X-Gm-Gg: AZFdTZcmzZx7s9BAqWmaytgK3ii7ZVZyeuk3L7qjbz2pjYD43znqKnx2M67Ac9UhrbZ
	uWcQXL83BlbDi+wB7YvA81eQwW72TC9GrIzTmHw48WLkGdPk+/2sigMrXc97GFqkrPjSBej5wSf
	rnVmgfCG7BGpObJEMLwPtqE/zzrRfavz9lBtB5rvPQn6SKiUrcOiM7uwu6YIN2IJkndCyY5ZVki
	Uh7Q8IeEQc9k6+SMbxWIk7r1r4lXLMdljf/V9vKuMzZp9Eo+cIBnGVgBGkbr+0e9c72MAaRtUu8
	xtF39jZab9m5Fh5s1KHaJPfxWWia1kaFB3jfhZgN1Db3eBC0ZxKSj2jDFV+eH23gqF/zgGLZMuv
	eIDcMcO0jFxS2vGG0MwM/MGv7tHh7xVq2EqZl06bg4DUcyl6xRIeiJ/ZGLWD9LTTHZsSoxdASIZ
	UWL/Ts+IIMU+QMh5Be9DlPkiLW52bg3L2qcHFMMV//USFTV34fiNo8h2WMWtmoYc38NmMpEW7Up
	ido2/2qHeUiQL9xHBa3OvrEe+N8YDLvr6ClX1Khx819xJ5AcNlLfQW297ruhEGcem8pVbxPYMYD
	1Mejx/aJR5IAz+OXSiyvKvGg8lY2JBi4IIEbe6EhobQ94bXqALPD4Wo=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr193196975e9.11.1798203981139;
        Fri, 25 Dec 2026 05:06:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm423057925e9.8.2026.12.25.05.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:06:20 -0800 (PST)
Date: Fri, 25 Dec 2026 14:06:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Eric Anholt <eric@anholt.net>, Stefan Wahren <wahrenst@gmx.net>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <ay5oircIf0RCLGqV@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="a5rkli6i5r6sfyam"
Content-Disposition: inline
In-Reply-To: <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_050624_379991_52702A13 
X-CRM114-Status: GOOD (  17.18  )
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--a5rkli6i5r6sfyam
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello,

On Mon, Aug 10, 2026 at 01:46:34PM +0200, Gregor Herburger wrote:
> The bcm2712 found on the Raspberry Pi 5 is available in the d Stepping
> and in a c Stepping. There are two separate dts files. The
> bcm2712-rpi-5-b.dts for the c Stepping and the bcm2712-d-rpi-5-b.dts for
> the d Stepping. The d stepping does not set its own compatible/model
> string but uses "raspberrypi,5-model-b" through its include.
>=20
> These two steppings are not compatible. Booting with the wrong dtb file
> causes a crash at boot.
>=20
> Add a compatibles string "raspberrypi,5-model-b-d0" together with a
> "bcm2712-d0" string to allow us to distinguish between those two
> steppings.
>=20
> Fixes: 44839e2ac8ec ("arm64: dts: broadcom: Add DT for D-step version of =
BCM2712")
> Signed-off-by: Gregor Herburger <gregor.herburger@linutronix.de>

This patch became v7.4-rc1~162^2~19^2~7 =3D ef76568f5191 ("arm64: dts:
broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
7.3.x (as v7.3.6~2456 =3D e5038c8f5007 ("arm64: dts: broadcom:
bcm2712-d-rpi-5-b: add compatible"))

With the new compatible string my rpi5 fails to boot, the bootrom emits:

	...
	115.27 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
	115.28 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
	115.88 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm=
2712

and then restarts, yielding a bootloop :-\

Patching the dtb to use brcm,bcm2712 again makes the machine boot again.

#regzbot introduced: ef76568f5191

(Not sure if I'm supposed to also tell regzbot about e5038c8f5007??)

Best regards
Uwe

--a5rkli6i5r6sfyam
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsuakIACgkQj4D7WH0S
/k7COQf/XoE2Nc6RQWd43HATcXr9DMVkx3qJyKmKjtYM1uEE2owbPONUFWb6PUQD
la6DGDLe1edkbAmKFvTkCkn/PDjBhwAG8fP8PwjINrGQAggDFMpoG5AmFFKaHta9
h0ZiKrWHxFV2aN9JQ9MCscQNKVge4euFzRQv7dXr3ZJvPmpjaE9T9w5VgoF438jL
S/qp9PXE8zvlLefecoCHhaMlB5UWEoNUvwYcEO6e+B2neMQtCxD2VG4k8zMiW+g+
Is/cXAstiH8JCoTqwwoJOY1qhgaSnOw0kV21Ap7ZZIPpEhvOZFh66qFg6R+AUIlS
ocv7PnP8a+Q9ql8CH0YyLfze5PuvJQ==
=beIZ
-----END PGP SIGNATURE-----

--a5rkli6i5r6sfyam--


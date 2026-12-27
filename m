Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C35606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 01:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LYvf/dpX;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b6VKc53s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=; b=LYvf/dpXiEoyIQ4s7kdm/hDkQ8
	2Pw7LXziAbV/JuC2EkRVHQmng4KGpmvDxl/yfl5Z15nwfyj9pcQVJxRSf6GALEM8rxzRP+MQpdTTV
	P34n0UVdDkjxYKujYCl7u/JU0Kb6BffwG5vnRBGPEfXx1xnSlyumPXU96+6vwDtbB/jv9Eb98xynt
	JA0cG1wdZ3CstPUkombqnH0q2PJBaNH66BSpeSL1k8kwv4k7c6szTafxScXHPMKMiAEItLwF4wV+P
	yvfOZBICjijhs+JNQdITu77ATnifCN12ugFQiQw4Gvk7Q6b3zaGq6h5y/wnIke5wM0UQ9PsgGYauJ
	Ngtyefsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhd1h-00000000OHX-0j63;
	Sun, 27 Dec 2026 01:26:21 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhd1d-00000000OGj-13cx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 01:26:19 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso30176335e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 17:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798334775; x=1798939575; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=b6VKc53sKmXQqdhKukVXgnrPPGeD4Yz8ALYqt82Y6F10SxvYJ6I8Bd9fvT8pdOLZW3
         Avufiepkh+0e+h1iUv9T0mhLYAgfGjP8QM6ECKy8ce51ckSFXYBUJoPO65KwCcL3TygU
         Wdbd1D7Po53k9t2A77jtA00qN9egNQuJeYG78dkjWK01+X34uuHLFGSGmukEU7BlIvaA
         YPakKp/B/v1G/D65tn52vrND9nRVPSaWr6wHNV6HmmJgqPaOwWyI1AtY+3d1t7jIMiO5
         B1PvAjU7q/IsrQP5l+O60p48BFTYFWOiRV3Z/yAM5bMFvSYJYKhWya1Q2WoA3QY5KyiI
         gtIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334775; x=1798939575;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=qVsafjqhYyzZNoqryzR5dAm/1G2LrX+iu2tuGhnzrp0lXLrr+4KY+hU79/kkiVma1Y
         rPoMioGRmz3GU65dvWq8oWCa5w9eics9QRTXvPkUT5eAda28hM4sdvJkWFHfO2RQlAG6
         1knq5saGwH63Wk8NDDOTUle0UIWJG9fF0+tbyKNa+96Rk9BssnrwQ2awGom6KarfPfdd
         5s4q39DC2DS7olAmUjdfBBQ3Z7rE6aQjfLMH+bh7GmYjRAyHXHw3ND4IGNDUwvfCDza3
         AWj8slRX+IumwZNVsF8wO9qm2nwSZtoBhbQJK5sBwW2wFRPq6fxc+ko0/ksWNmqzsZdp
         WDRw==
X-Forwarded-Encrypted: i=1; AL+hErGhbcsPP2yKZl1NfuKWXoRwjXP2IcHryf8kxIiheA3spkn0opMpVqOkN30gTfmI3YwGu9m1CQQTbz8JJJ/Udlhv@lists.infradead.org
X-Gm-Message-State: AB4q+uGs5TU167QFxJRQ98wo1yD581bA1+TA/Kurnfk8hQsThQG1hAWJ
	N18ugQE034wcJcK2d3ne5rTV1cT3Oj796wcjXCfqpTP3zfdt0DQNRm1hqM83u6nmMFA=
X-Gm-Gg: AZFdTZehH6YcWp/M+CrD6LBzdowtOYdPbBxRTA5wm/jqsRI6ok4+ip8tm6xUsPeQ59s
	G8lNjrTzH8BMR/ZoSihvKB21/jN/g4v4vnUMWM4rt8UtCY2LrDkHgH3U+/q8jz2BHokTIPSUgyH
	tbQbhDIvhTL7C/rNtHqV7TKt+uqTw8r+oIQMxDSFOkpfhJ3fqupZQ78Y3NqWxAhaNNDZ/EDN7u0
	og7BcnCg6+y1ptRm22ojBBxxgYn+Osv52YAZBxjCHpXfhcpXYYV9tF5kKqP7E8f5P3UUFL4ScRc
	5HPCOCf4340XEDqeevV1mWzqepr7T2fSTvh3zFdx7gLktpqAKd9NzryON6soE7p0CXrkUwWnZBs
	w8546N/ljZZHAaIs+My5cELX7d2/Xe8drZryp4NMljWRM/r1hBc9QTiBdALQDONpoXvczZFb4YR
	eM9Z69zkGMtvK+ELniPVsAhAP/UASjW8ZU6SLG9p1DtF3glEOguILqp2Rjp1fGZ72Qor0BrFDii
	gCGHAuSklxifUfM3a1Pvh7naXd5mQcFBG2R39csKplX3nMGA6QXF2fQrj8FjOjFeA9TQhhLxLUa
	V7pssKatNgfBC3/4l8QBs7Ev24L3tN9cUewFlPx5didLelIIF4+VVRzK
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr248031195e9.11.1798334774942;
        Sat, 26 Dec 2026 17:26:14 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm52128977f8f.40.2026.12.26.17.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:26:13 -0800 (PST)
Date: Sun, 27 Dec 2026 02:26:08 +0100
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
Message-ID: <azBmJwDKBRqGDbs7@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cqtue2je4m4gjxsz"
Content-Disposition: inline
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_172617_708312_FAADA81C 
X-CRM114-Status: GOOD (  15.03  )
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


--cqtue2je4m4gjxsz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?

While the documentation suggests this would work, it doesn't.

> Do you use U-Boot?

Nope.

> I don't have access to a RPi 5 D0 board, could you please test if adding the
> "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

# fdtget -t s /boot/firmware/bcm2712-d-rpi-5-b.dtb / compatible
raspberrypi,5-model-b-d0 brcm,bcm2712-d0 brcm,bcm2712

is good enough to make the machine boot again even after removing
os_check=0.

> I want to understand, why Gregor needs "arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible" to fix a crash during boot.

I guess the use case is U-Boot (or another boot loader different from
the rpi boot rom) then can refuse using a c stepping dtb on a d stepping
hardware and vice versa.

Best regards
Uwe

--cqtue2je4m4gjxsz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmswaS0ACgkQj4D7WH0S
/k6XUwf/RwmVXf6i/rSoP0ysM25BPOYfs+onFJiT3Jb+1FJe9p3BEJwT/K5AanDG
HJopUh+h+xKAVLkAvMGsrAFfJC08AbrqMHnYqNh68oSbXENZ8vIdxjquBrf9hBWl
zNWVEWAqWNtyLrJJyCE+UI7i3f3nG6xhLWxTLhgfJTFs1+ZwN9uD7Famw4OmV+o6
cNng8mY05yzsIwTk0nHBs08wucavXvnK446thNVEiTGXmjruLycbCPF5ZKZXhvEl
wkHErZp+fTn5aL0D8BAN0OdPA9b2RwA1sVykro41bt1mNTsndzbqsvrKbz3NevrZ
/yrWd0nVwV75SiZpWJcdFlMz0VuVhQ==
=IIWT
-----END PGP SIGNATURE-----

--cqtue2je4m4gjxsz--


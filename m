Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0D7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iACofG8u;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Cdj09o17
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=; b=iACofG8uphnaJttm2BrXd+xiCF
	OfgxYF5c0pEQX6C6n9BeUJcd6+Uj6xChPW/Q0f7gJUDK5LTZTVbo6QHyw4Zoiby0FcHxtJJf++DHi
	GyVBwdXDNha5IXALGsflsmjolIv3tROfMAgbS369d2J//qfb/rCYjWj6Fk5NYXBdj/euikvgiEDK9
	4Qoyl7nq+vAhj2UEvSBBuNtrhQMqE9iZy1V1H9ZPBw1UVCCRFC++hzMxKI0O2kIFWZTO75SQnakS7
	bGd7tkgAZzESnTUcMBXbDV6H7y35et1KEfEKY0q2K8JHsArwyA7VNCyvoiT3sXd4uc1G8aFPKtAP8
	tKxsvpZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAPZ-00000002HZ1-3Dk4;
	Mon, 28 Dec 2026 13:05:13 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAPX-00000002HXw-0R4B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:05:12 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f16819c856so801036f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 05:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798463109; x=1799067909; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=Cdj09o17+vUuJhkU0nBQei0ZGiMx68EEDG6PbAM2zihHl3E9+m4Bna+Y8MaroPueEh
         sPxbQqlwzDTBGzTOC5suEcjeudzvS6NCewhSGClu+p5hlXVwWyFPQ2fd42pFrDNSNbyH
         rDJkJ2tVaiGjuSvTwmABmwoB5T5ptvkIMw64SyMqoO6Za4DmM0n3O9qh3ZzjUw6Ng3EY
         bxxoAMoYzdPVj7zGmVa181fgW93rTSgiMWim6JrsJJo8/joOZzCJg50e80gKFhXEQiOT
         /d+t0w9zzhmMHeqEixyCQqVxqYQu56933Z6R8NCgb3e6fvQwslI3vfTT69hGZfG9smRr
         QSYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463109; x=1799067909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=rvSycQaO919fmdZ6j7DxFhkIDinAcGD8KMnl7AjagYUGJUAQMgVel2A/RuryiROkVA
         6ICZj7FrCoWutvKBdDCy0JjxaX4GxR2mDKiSpDxjvsIo2jdmzlMwFuMtZJ0/bj1Z46xV
         50bcsvkUo553HI83+fhxddc07hUAcJA5r/QKlCUKiVOfoY3R/NPisvZxS7Q4CUjIA8E0
         Jvc3exBBVqcJGv4fUYDHl9PaPWA2atFyHT29Vb6baIFCHNtQrfbGpb8mlw7m8IvPYslL
         Eyx0BWC0jguUo14G5uQ3QXv61CSy+9uOLc+PK/iZhebKNExeOQxK/Ub1lip5rn+2Psqb
         ORFg==
X-Forwarded-Encrypted: i=1; AL+hErFKbYlyrnXifovGwqvrK8TMxMGzZSeu8zepsyyUl2NMtH1FF9jkditSq3K3ca5aX1OBgkAWG+5TtF0rswfxt2ux@lists.infradead.org
X-Gm-Message-State: AB4q+uFwDj3Cbwp/uRr9HUwpnGSuzDB/pQ1uFne+XbQP5IN4LtldMcGe
	FtyyP2DvklFpkLZ/tJueYR+1IRZCfYX9o3BjtYThQeoBRavcKW5MnAQISG/l6RS+ndAHuruLq/c
	JGqPV
X-Gm-Gg: AZFdTZfkPkk2sjfFye+nh5RG5npSLkejbAZSUCm6FL8waLH8d2TCh3FqzHPh+B7ZEjt
	7Eb7py9cGjArcTJiSZwBh4FCJ7T+M8JjtndND6xGAlke4H6pbGsi5WYCHIbWj/i2GhlsXaCkvhe
	z2+XOdbmcJmPn7z7CF8pyFUGNOMojzY6ot9Ywiri4xrLZak9KnjPryFUNxOzCXlNlKD5wmE1cKV
	XJkpHptc4/h/ITPfQYVFKyP/vdLpvxjR14KlsGJI2KSFGy3gF0WfKAQBc2ONtufx24NTWrEuCWp
	TZQiAju9rG3/GZgihK5RU1U50LUTVOU4VnfzwB4AxBt56/vPZsa7OP4EefeAlAyONY7F4RDSFi5
	Avs6wqxzwnMCv/x4lcemay32XM9LDNfQbye166G9394JtAUjWgPVoZELutb0jxuy4xkv3ATnwN2
	CoCru/MJ4055jiea6qMh42PBlsckLBALv/RGQlEDlaqODR6qWJ9WdVAlh/AwZennoSq6CjsGS8i
	iATyancaozcI4KKWbyvm70WAy3p1NcqbN8W7BQzxY/NY+3QOkPAMoNg5SV8NoK+MPVfN5Xb7K1f
	fhM26VMfnzZG4JkQFAOCHfTkxEW6XxuYQXOI9u8R7RSorP2H0FV4vfUK
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id ffacd0b85a97d-4f1490fd7a1mr20379976f8f.12.1798463108738;
        Mon, 28 Dec 2026 05:05:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm34829351f8f.35.2026.12.28.05.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:05:07 -0800 (PST)
Date: Mon, 28 Dec 2026 14:05:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azJTnz5xJot0kk_C@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
 <azEZi38YEIVuAT5v@monoceros>
 <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gtmpciduthpzgdgi"
Content-Disposition: inline
In-Reply-To: <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050511_165879_3EDC508F 
X-CRM114-Status: GOOD (  17.17  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--gtmpciduthpzgdgi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hallo Stefan,

On Sun, Dec 27, 2026 at 04:13:48PM +0100, Stefan Wahren wrote:
> > > While the documentation suggests this would work, it doesn't.
> > After some reports in this thread that os_check=3D0 help, I double chec=
ked,
> > and I still confirm I get
> >=20
> >   62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> >   62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2=
712
> >   62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> >   62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm=
,bcm2712
> >   62.52
> >   62.53 The installed operating system (OS) does not indicate support f=
or Raspberry Pi 5
> >   62.60 Update the OS or set os_check=3D0 in config.txt to skip this ch=
eck.
> So it seems your os_check entry in the config.txt seems to be ignored.
>=20
> Nevertheless there was a related issue [1], which has been fixed in the
> EEPROM bootloader. Could you please tell your firmware version?

rpi-eeprom-update tells:

   CURRENT: Fri 25 Sep 15:59:09 UTC 2026 (1790351949)
    LATEST: Wed  2 Dec 07:14:07 UTC 2026 (1796195647)

After updating to the December version os_check=3D0 started working.

Best regards
Uwe

--gtmpciduthpzgdgi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyXnsACgkQj4D7WH0S
/k72Fgf8Cl2n2CqUKeZwS17Ox9sdkZYvE08fZu60Eqw97UMuy8D46V1VN5wMcyI/
SPtMIsruehifOS09DZeEPBdI12poYdMFx8iXdOzXIZIch0ktIqD8eF8I/EtDGxj7
HZP0jYl2++3AkP3L8LZ8GmgUu13fLyZ0Yf4vS3rym6aLhnsOViqhAIDebLgZOBm4
q2c8nmB5WeYFFKmTiqkEORbIN6Ze1ZWnaVnDhl+jnZJReGeM3rBos05dB0DYly/8
0f6mu7Qm8cu7aawIvEW2RZp8dY1gfyFi1TxFuXtqWci7Ra/thJL1R+LRkTuZXMMY
YdLT7zs3TTOMoFBi3B6YBdwrYnQVNQ==
=Q5Be
-----END PGP SIGNATURE-----

--gtmpciduthpzgdgi--


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535A6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 23:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PZmVj42X;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=SKvSzgz7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2xWFEygiy511+jGXvGgoPgew4XK1sV3puwXEpfQGwbQ=; b=PZmVj42XkLeiOpPlVmEgqf2YzQ
	KWSMAxSzruiMKTNrFVO7TZaHlqGfRAgKKuOcQT95RMo4okbLf/uaSQM4E10pCvrfRTyBa0ub1o1C4
	B5AagGG/a4NtltCequcWcxFEsc9fSglcRBc707eYdK1xcjd8CXYA7Af9wF0fbg7QXK11JQdhYLpgF
	BJQH5CGuA8SS8hEF2qJO6gn5qG6KAOONO0wwTbsgMvc/+k4gWcCozqILaS8EYBoiGT6/TYCEGAJ8g
	o0SCfW8WRAqL+ILdFYXw6htdAZY7i3APBoDbYFfzv1tNkjHj2r6sAZs5wao28dhktOVolE9g3It6t
	UfF9u+bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAR1-00000002DW5-1z7a;
	Fri, 11 Dec 2026 23:53:55 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAQy-00000002DVf-1Sol
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 23:53:53 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 82DCB407A6;
	Sat, 12 Dec 2026 10:53:45 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797033225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=2xWFEygiy511+jGXvGgoPgew4XK1sV3puwXEpfQGwbQ=;
	b=SKvSzgz7CNDDiyImUf5ZgJM43ZPh4fblcMVWiAsyZ1GzqbSWi7mGeyMExutZ1zLp+5FGE8
	EdSIjQIExgSCSTf7H9QY59qtfJpmE65RhWA3LzmIlNZ/KXSwT7B9wCwjDCTao9GPQvDNH7
	Kcpk8MMDLd66NJqbB79xGL9ytmEbOWTSGTMegY7q8Jkix7Fl2x1F7+GJG8mp5s2fIfMQS6
	wX3jjTkg2vQ2kJXqjXvUgSeOtCuz30fplWJmn/x4S+g0N8hEDWFEG0T6p55uYieV+fV9t8
	XE4lMhx+fWuMpPsIJNVyFF52RZRrbZ+xlsEQzCba5m/DCWc9yd7LiERAr+EkOQ==
Message-ID: <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie
 A7 support
From: Alastair D'Silva <alastair@d-silva.org>
To: Enzo Adriano <enzo.adriano.code@gmail.com>, andre.przywara@arm.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, wens@kernel.org, 
	jernej.skrabec@gmail.com, samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, Jerome
 Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, Vinicius
 Pedrosa	 <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin
 <alex@sverdlin.org>,  Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid
 <lukas.schmid@netcube.li>, Cristian Filipescu	
 <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>, Daniel
 Golle	 <daniel@makrotopia.org>
Date: Sat, 12 Dec 2026 10:53:45 +1100
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_155352_568860_26F471FF 
X-CRM114-Status: GOOD (  16.18  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TRACKER_ID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--=20
Alastair D'Silva
0493 18 5566

On Thu, 2026-12-03 at 11:24 -0500, Enzo Adriano wrote:
> Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
> A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
> VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.
>=20
> Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
> V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
>=20
> Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
> and W=3D2 CHECK_DTBS=3Dy. The three schema prerequisites, in apply order:
>=20
> =C2=A0 AXP318W PMIC v9, 3/5
> =C2=A0 https://lore.kernel.org/r/20261127-axp318-regulator-v9-3-986b68f3c=
4a0@baylibre.com
> =C2=A0 Pinctrl IRQ-bank v4, 2/3
> =C2=A0 https://lore.kernel.org/r/20261203024338.13729-3-pmazzini@gmail.co=
m
> =C2=A0 A733 UART binding v3
> =C2=A0 https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.=
pedrosa@gmail.com
>=20
> The A733 CCU support is in the base. The remaining runtime dependencies
> are the full PMIC and IRQ-bank series, the UART driver patches, firmware
> clocks for warm reboot with vendor firmware, and automatic pinctrl
> voltage detection:
>=20
> =C2=A0 https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c=
4a0@baylibre.com
> =C2=A0 https://lore.kernel.org/r/20261203024338.13729-1-pmazzini@gmail.co=
m
> =C2=A0 https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pe=
drosa@gmail.com
> =C2=A0 https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
> =C2=A0 https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
>=20
> Card-detect interrupts on the A7S also need Vinicius' "pinctrl: sunxi:
> a733: do not switch the mux to read IRQ lines", in pinctrl fixes as
> a256b8c8083e, outside the stated sunxi base.
> https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedros=
a@gmail.com
>=20
> Boot: the v7 DTBs have yet to run on hardware. The DTB changes from v6
> are listed in each patch.
>=20
> - Norman tested v6 1-3 on A7S with his own firmware. The PMIC rails
> =C2=A0 read back inside the v7 bounds. PMU counting and overflow on all
> =C2=A0 CPUs, MMC reads and write/readback, EEPROM reads, warm reboot and
> =C2=A0 power-off worked. Card hotplug worked with the EINT-mux fix.
> =C2=A0 https://lore.kernel.org/r/z51JFKDjnRGxR5v8f-2sigY7Ih39S9_hQJF-C7-
> 0jwRzGvAZcyniqmAsBFOyj_Vci0JDoXGMbuWcop6uSGRMUon5bqjJFMIjMk9jN8TbaLU=3D@p=
roton.me
> - Alastair booted the v6 DTSI on an Orange Pi 4 Pro.
> =C2=A0 https://lore.kernel.org/r/20261127112608.2586434-1-alastair@d-silv=
a.org
> - Vinicius tested the v5 DTSI on A7Z v1.11, and Andre tested A7A with
> =C2=A0 the board file in 5/5, as described in the v6 cover.
>=20
> Still untested: physical rail voltages, EL2 interrupts, ITS/MSI,
> stimulated PMIC/NMI interrupts, suspend, 1.8 V SD signalling, EEPROM
> writes and write protection, the MMC2 eMMC pins, A7Z v1.10 pull-up
> behaviour and A7Z v2.00.
>=20
> Jernej asked for the board MMC0 supply to come from a Port F regulator
> provided by the pin controller. That needs a pinctrl binding and driver
> first, so v7 still uses SWOUT2.
> https://lore.kernel.org/r/Z0TCXVcTQNqeYPeVJpqj-w@gmail.com
>=20
> Andre Przywara (1):
> =C2=A0 arm64: dts: allwinner: add Radxa Cubie A7A board
>=20
> Enzo Adriano (3):
> =C2=A0 dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
> =C2=A0 arm64: dts: allwinner: add A733 SoC description
> =C2=A0 arm64: dts: allwinner: add Radxa Cubie A7S board
>=20
> Vinicius Pedrosa (1):
> =C2=A0 arm64: dts: allwinner: add Radxa Cubie A7Z board
>=20
> =C2=A0.../devicetree/bindings/arm/sunxi.yaml=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 8 +
> =C2=A0arch/arm64/boot/dts/allwinner/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 3 +
> =C2=A0.../dts/allwinner/sun60i-a733-cubie-a7a.dts=C2=A0=C2=A0 | 378 +++++=
+++++
> =C2=A0.../dts/allwinner/sun60i-a733-cubie-a7s.dts=C2=A0=C2=A0 | 328 +++++=
++++
> =C2=A0.../dts/allwinner/sun60i-a733-cubie-a7z.dts=C2=A0=C2=A0 | 340 +++++=
++++
> =C2=A0.../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 +++++++++++++++=
+++
> =C2=A06 files changed, 1728 insertions(+)
> =C2=A0create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-=
a7a.dts
> =C2=A0create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-=
a7s.dts
> =C2=A0create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-=
a7z.dts
> =C2=A0create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
>=20
>=20
> base-commit: e100b2aed274024be7608900fafdc59a386edb3e

Hi Enzo,

During Sashiko's review of the OrangePi 4 Pro v4 series [1], it flagged
that `r_i2c2_pl_pins` should live in `sun60i-a733.dtsi` with
`/omit-if-no-ref/` rather than in the board DTS.

If you post a v8 of this series, could you please also add `r_i2c2_pl_pins`
here? OrangePi 4 Pro uses R-I2C2 on PL10/PL11 for its HYM8563 RTC:
			/omit-if-no-ref/
			r_i2c2_pl_pins: r-i2c2-pl-pins {
				pins =3D "PL10", "PL11";
				function =3D "r_i2c2";
				allwinner,pinmux =3D <3>;
			};

I also boot-tested this patch on OrangePi 4 Pro V1.3.2 (next-20261209
plus the unmerged A733 prerequisites and OrangePi 4 Pro board DTS):
verified UART0 console, R-I2C0 (AXP318W), R-I2C2 (HYM8563 RTC
write/readback), internal RTC, PIO/R-PIO (pin bank supplies and PB6
status LED), MMC0 (4-bit 50 MHz SD High Speed hotplug + 32 MiB read),
and A55/A76 PMUs.

Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro V1.3.2

[1] https://lore.kernel.org/r/20261211085430.3084217-3-alastair@d-silva.org

Cheers,

--=20
Alastair D'Silva


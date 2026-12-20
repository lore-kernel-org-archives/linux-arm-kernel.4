Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712A2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1lXmW0El;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Guvbafwx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:References:In-Reply-To:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=; b=1lXmW0ElJx4C4m
	Pzo+DikkuCneyWePO0i3jzY+ocpfx9zr9urROQU+ANQiOWNqyQYSkWA3EcvnpyXDgvdkdazXb3VmV
	DeomV2d8sbdcvSmsunHU0X2BQKR4iVFIgljcV38uuCrxgvbYENxrjOnnWIGJImfXXvP1dIWJVZ9JU
	D3nJTYmaAReJR95yAdXUy8H5zwhG7n/PEzwGqU8ikKuLgiNzOFzA09paB0qzzbpwzBQuYqebH2JZd
	EhX8K3r08p6qFtp0DwiTZ/+I5WKgOhsreENI705kLsk/oWxONCLpEd6QrNCsoXd4WiwRSDMJyjcCQ
	Ktt8DgIuSSNQODGMpvlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hh-00000005SvC-40mB;
	Sun, 20 Dec 2026 00:23:10 +0000
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hb-00000005SrG-1jbG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:23:05 +0000
Received: by mail-qv1-xf31.google.com with SMTP id 6a1803df08f44-9248104e696so1382816d6.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 16:23:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726182; cv=none;
        d=google.com; s=arc-20260327;
        b=UDdRtFgmW2jEUgMHWqUxVsJr3HArXCY9kBaWzRhJxz38M1k3gpqjAPA99J1kGHNLu9
         qkHY8e6Io+6/IPV7olRsyVHyTzo+gvb2CJttmO+cpC/VB+vLNZzat1kDowgBbdOYTCoA
         XIj7QuLOA50JkF/ccYFsg02RWYD5oJPYn3KNs0p+eecy/sfMqiHuSLLMSv0j8CjWfwkl
         qrqL5rpc8lOQlxc2hg5UQAbeY5QH8gdn5S9E74Pwelf9bcB1YSyM7BTo6sXgSGxvs7Be
         FuF0fMhwCv7Cnyj9U4fwvOUFfdPZx9FxibgzfGAIIyLT/zYsxEkXcpD1OxoSdrXFg2GG
         c5Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        fh=zuUiHKVbRBmwg745UlTtZQtSUuEeySIC6sK44SR81vY=;
        b=o3f/HAAuFXN94qz1o/lshUdK5LXVF4j8gkrwsSDQk/qr9h2kSrZYJcSaVpXlzKGjqX
         cE81vBBrovIfUM+0mxyBZeL8FzRw2GPWqV6ssBq5hq6E7ymxHG+KZjv0fSuYPm9DgTmL
         pAW5xRBaNWDanHO8J8WtN0IX0TfqYUIcQwhMlT3TXSOmr2ooSjwA4Fg5K5xmsao1Y1N7
         bmSCRoq8HHka+rV7iFDKUlmrCBrXZyzYNBLHL21324XQIfgffzmMy6sRbGwtrm6mpD07
         2CqwvMq113M+2z6G5KQP5s8WoJ+pquWPSbUpDJFenTWLHgQcAHJXVvEoZFc6Bs9JsArS
         wLDQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726182; x=1798330982; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=GuvbafwxePaCZY/xFpobRZ+5ki82vFrO8u1YDfK26LpMWr5igEFtXjkha8UeugM/Uw
         qfb+7rP0txUJsuqY/X8nWhUzn0N0Y74IRllwBpiPyzd1DCpSeFlTjW9fu2c+AmnWrA+T
         8FjqUuejgmJkxO+U3Ao7ScLRDLhp+9dGOs60mlZlBHxMspMO8U/PsDiUEaLekSL5rriC
         zl6D8R03NL/Bd5aW4eD79jXw2X1SAhtk/H95kRHY3E1GWCQFmlEItUnFYom0uXr3hTpQ
         hOv/azU2LNhC+oHnO5vaw2BlTHDNn3uWL6DrKccSN4nHau+a7pgsx9JyO6YwhXBISh8J
         fmjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726182; x=1798330982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=VR2RdOMPXWSQg4gPQULHRHIqjpu1uGUryGja9a/Ab6O2tSrf8ZkEtDCfWojd0MAUaA
         QOc+It8auztNFI6qbCUluQj0YB1rdMHYKdKhQcqOvw1x4Ef1IUy4eFWjnkzvRpF7waca
         W2GHd8mGLF+eLUF4QKtvFezCx2IFi6bqV2CMgt8CMOn76VT3GvZbt0yuCgfvMsoTmmGZ
         ScChjQ+sBz0hK614w8F0w+dBiGwChspiH9jpJD/oR5v6W22+DRm9vQsBRfVUnj3yYu0w
         v2t5VSDH7g+nAG41BlsXjyvvzTX6aK2tKunOV2eTVfZ8eiBDKuHl3p5RE/GFibTOTG/Q
         ZuAQ==
X-Forwarded-Encrypted: i=1; AL+hErHcpjLVV19rreRH+hrtMHZsD7FstrfrT2uny7ONpLFrMdBeuoLmXkHQuT5bzoLJ6VeqJKFYsmPts5rE9rYcmIXq@lists.infradead.org
X-Gm-Message-State: AB4q+uGltDC4TEwXKQWE/+LxnCPrAZV5t5EVXM/6V+RiPO0vzDOTBCgS
	JaudGm60r3EuamapE1qgt6oy+J+tgxtEh/8Sea1cerBp0O47nJHYq36lWMOxabK7R+Y7P6saSmZ
	drWzpRVo9yDXVl0YW5/XwKC+4vLPF8A0=
X-Gm-Gg: AZFdTZecTgAhONQSPl2dJAdVqKmwPjd/i4IaB7hnCbyCdArFtxtCEWoAV/pw9upvKjY
	p2N6SgYFC8lWrMEVvR4IW0Uyceg+b/wdB4zWi+LFjp9138USvrQpvMutKuEScAO7N1LsQtwvjes
	ah69KOenqS56c9d9VtHyUpAkdE9xR69eC+/bu+Co2BiUKTV5H8+/0LMG67Wq2BueH70kUQiKUyO
	rpciTlYihRxHeXRC6R80CJ6lay/Xlkwt1abx6uDIJqkxXw5YrKlAfIPC09nyVwR/jJxS9zTcLz2
	LYrc0N96CJuuRqAUptghP1LVQK8CsAIZ7jXqo4rbgXV5pwciOAY5BhTOamBOI5f4U2rR1o5gecl
	sokxmfYWHAS3OFpR3bKtf+zDM/kHyVFkE89YvtHZ8YoJvPxTDn1GEyH5+VAZmeBubes11w8sTzo
	VWKA==
X-Received: by 2002:ad4:5ae8:0:b0:924:7a40:6367 with SMTP id
 6a1803df08f44-9247a4063a1mr36794686d6.34.1797726181847; Sat, 19 Dec 2026
 16:23:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:23:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <6900453.LvFx2qVVIh@diego>
References: <20261106061835.1316-1-yaozhonguwl@gmail.com> <6900453.LvFx2qVVIh@diego>
Date: Sat, 19 Dec 2026 19:23:01 -0500
X-Gm-Features: Aa3M54q6ZPw5gQP7oMQMF15as1zuf0xz8Nvo-baRqMYW3NEv6PPlAfHwVvGhCGA
Message-ID: <CAMMoWhc1o+Y0hAZn9-6K76ZHyaFiK3SuH2CT6OTHZH7foL0Kfg@mail.gmail.com>
Subject: Re: [PATCH v3] arm64: dts: rockchip: enable SD UHS-I on Firefly-RK3399
To: heiko@sntech.de
Cc: robh@kernel.org, shawn.lin@rock-chips.com, jonas@kwiboo.se, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_162303_477683_AAD1165A 
X-CRM114-Status: GOOD (  27.35  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

Thanks for catching this. I misread the schematic. GPIO4_D6 goes to
AT18_RST, so the GPIO-controlled supply in v3 is wrong.

Sheet 20 shows U20 taking VCC3V3_SYS and supplying the socket with
an always-on 3.0 V rail, VCC3V0_SD. I'm testing a fixed 3.0 V
regulator with VCC3V3_SYS as its input so that the MMC core sees
the socket voltage. The Wi-Fi module's VBAT uses VCC3V3_SYS.

With a test DTB based on the installed Armbian tree the voltage
warning went away. Sustained reads stalled with both the installed
and test DTBs on the same card. I'll check with another card and
keep SDR104 separate from the supply changes.

Thanks,
Yaozhong



On Fri, 06 Nov 2026 09:09:30 +0100, Heiko St=C3=BCbner <heiko@sntech.de> wr=
ote:
> Hi,
>
> Am Freitag, 6. November 2026, 07:18:35 Mitteleurop=C3=A4ische Normalzeit =
schrieb Yaozhong Li:
> [...]
> > - Describe the slot's own supply, vcc_sd, and use it as the sdmmc
> >   vmmc-supply (Heiko). It is fed from vcc3v3_sys, and GPIO4_D6 controls
> >   the slot power switch: holding the pin low leaves the card unpowered.
> >   This is the same arrangement as vcc3v0_sd on the ROC-PC. The existing=
,
> >   unreferenced lcd_panel_reset pinctrl entry also names GPIO4_D6; the
> >   vendor tree uses the pin only for vcc_sd.
>
> I you're reading the schematics, this is wrong.
>
> In the schematics file Shawn linked to earlier (and also the one I have),
> GPIO4_D6 is connected to the reset-pin of an AT18.
>
> While the vcc3v0_sd is an always on regulator coming from vcc3v3_sys.
> As stated in v2, see page 20 of your schematics.
>
> So you essentially just set vmmc-supply to vcc3v3_sys. As I said that is
> merely descriptive.
>
>
> Heiko
>
> > - Link to v2: https://lore.kernel.org/all/20261105102556.1365-1-yaozhon=
guwl@gmail.com/
> >
> > Changes in v2:
> > - Point the sdio0 vmmc-supply at vcc3v3_sys, the WiFi module's VBAT inp=
ut,
> >   instead of dropping it (Heiko)
> > - Rewrite the commit message (Heiko)
> > - Link to v1: https://lore.kernel.org/all/20260922055011.14972-1-yaozho=
nguwl@gmail.com/
> >
> > On the boot-time issue described in v2: with the vmmc-supply in place
> > the sdmmc controller now probes after the GRF io-domain here, and a car=
d
> > present at boot came up in SDR104 in 5 of 5 warm boots, against 0 of 8
> > before. That is a change in probe order rather than a fix for the
> > ordering problem itself.
> >
> >  .../boot/dts/rockchip/rk3399-firefly.dts      | 24 ++++++++++++++++++-
> >  1 file changed, 23 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm=
64/boot/dts/rockchip/rk3399-firefly.dts
> > index 0568dfa..03858a4 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > @@ -233,6 +233,19 @@ vcc5v0_typec: regulator-vcc5v0-typec {
> >  		vin-supply =3D <&vcc_sys>;
> >  	};
> >
> > +	vcc_sd: regulator-vcc-sd {
> > +		compatible =3D "regulator-fixed";
> > +		enable-active-high;
> > +		gpio =3D <&gpio4 RK_PD6 GPIO_ACTIVE_HIGH>;
> > +		pinctrl-names =3D "default";
> > +		pinctrl-0 =3D <&vcc_sd_en>;
> > +		regulator-name =3D "vcc_sd";
> > +		regulator-boot-on;
> > +		regulator-min-microvolt =3D <3300000>;
> > +		regulator-max-microvolt =3D <3300000>;
> > +		vin-supply =3D <&vcc3v3_sys>;
> > +	};
> > +
> >  	vcc_sys: regulator-vcc-sys {
> >  		compatible =3D "regulator-fixed";
> >  		regulator-name =3D "vcc_sys";
> > @@ -731,6 +744,12 @@ wifi_enable_h: wifi-enable-h {
> >  		};
> >  	};
> >
> > +	sdmmc {
> > +		vcc_sd_en: vcc-sd-en {
> > +			rockchip,pins =3D <4 RK_PD6 RK_FUNC_GPIO &pcfg_pull_none>;
> > +		};
> > +	};
> > +
> >  	usb-typec {
> >  		vcc5v0_typec_en: vcc5v0_typec_en {
> >  			rockchip,pins =3D <1 RK_PA3 RK_FUNC_GPIO &pcfg_pull_up>;
> > @@ -777,7 +796,7 @@ &sdio0 {
> >
> >  	/* Power supply */
> >  	vqmmc-supply =3D <&vcc1v8_s3>;	/* IO line */
> > -	vmmc-supply =3D <&vcc_sdio>;	/* card's power */
> > +	vmmc-supply =3D <&vcc3v3_sys>;	/* card's power */
> >
> >  	#address-cells =3D <1>;
> >  	#size-cells =3D <0>;
> > @@ -804,6 +823,9 @@ &sdmmc {
> >  	max-frequency =3D <150000000>;
> >  	pinctrl-names =3D "default";
> >  	pinctrl-0 =3D <&sdmmc_clk &sdmmc_cmd &sdmmc_bus4>;
> > +	sd-uhs-sdr104;
> > +	vmmc-supply =3D <&vcc_sd>;
> > +	vqmmc-supply =3D <&vcc_sdio>;
> >  	status =3D "okay";
> >  };
> >
> >
> > base-commit: 940de590b839f71d6dc846160534bf202401b8b7
> >


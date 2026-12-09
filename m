Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838F5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkSaGfpD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzy8IvOv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=; b=IkSaGfpDO6/Emi
	EZOeQHNLCHfpE4f/GF6PSwqIZIehjDZbNNpGbXbMfAMwwP68CwFJ9tvXgl4pgdZ09wiFOb/Ci+TxO
	AWvVfiMiMkM6ikgbZ/cBKvlA4rDWXMgtYk9DOy+bcGgGwFZBNXmZ4J5xdwE9GUEjMKkz9LX++BDb/
	Bprga/bUzr1GpLAiz2sJGLKSQ0WsRuO5tgGCEc5N2FQRdyYy8qOMsjtLHJFdoG4LxEADAa/iIBeBS
	npeho2U2y7NOnwRrHQGQ12UaTWJDnrC1FsOGjbuGwQL6eVlweeWA4Xi0K4FO2DUBeWVq8b7msbyrP
	5lH57aluH+INlWjzEpqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLI2-0000000CohP-365Q;
	Wed, 09 Dec 2026 17:17:16 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLHy-0000000CogL-3bJ7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:17:12 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b439e37813so745676a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836629; cv=none;
        d=google.com; s=arc-20260327;
        b=FV1leFZY/PXJ7J+V72qjPXijPBrMjTJyxpv2Khf2sw00b+Cd23L7CmcYydmQtoFc/2
         QJB/gwqbG+ciHe84nmP/Y9BImLzMRetMZVR6pDliqjH19Tu0CmK8mDNuQJSLj/sXRHh1
         EkA8pyFADB43/HRGIiIyK1XJhTI9yUHYkRMStndBL5QbNIXEHti9n+rCbX75aRI1C/6b
         +/UWHkVcEtURKLxoO0vyU8Sm5QYW6ZWCX6rt4iuQ3v7QegifrJXeuNTq60DhBkep2l8X
         U75ZXrk9at8cmC83oTudKkgFsu9DwssZt7WFjS/dL4axZADfFsY9iH8nCGju/pg6Yvo9
         Z47g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        fh=QxM9zSpvJb9j/KSqzlZTV4JMNi7bbDQ4gG3bS4ETkTI=;
        b=H9UoMJRxBdig0kQyJ6JEaa3D1zFC0WdH1OA1c0cG6sVhQdFG11DcmwcVrqmMKOEY80
         UUhURs9Q5A4M0jFQlfj1AUMeGRH/75JCR7vCG8ldpPcR5Ki9cKtdfQTIdN0D/s7W+L3G
         uEWKHokMmPKBGNddJQArjvyURcswRIUxJOTlcYhuNt0GLnkgMRlde/EMwlXAKbG1kCQX
         V62dsMalTUeqlTYoew8d/VHz0VV59/Y/dKqJIR0fkfd02eaFOQ5aqTZ83sf4BN2ZaQNR
         LK2OwD0OE65h1FyblZLQuonb+GPLxN7oNQwxzZIZ/z9IYZqEuK3r4AJsdd7hrGv1YPVd
         Aawg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836629; x=1797441429; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        b=Fzy8IvOvxUGF9coCJU53t4Ep9puY8MQyFvenyJV0rNiVMh5Jet4IKRmSpg7DKMRoy8
         tA3vZWflXfh2DeqAWDabW7BvmFuG2MGFOpPaQTaZJiz9ooFYOWRJTBIyiKGm1mqjMZhP
         +xEYJQaqkp/ysG7pGHU0gulDmxzCh2higy7XAYjBZp8F02DObVd7rdUba+fNU0yXXJUt
         ipaQKUxIrzP7hkbtfH/hLARqKyO3G0yRBVD6O5u06NHPPXl34t+q/U1Q+uRiNxo7ctt0
         pGJpl/ZWn/O/GDNSy9SzxibAuUG6geRi3oHNfcudx1Wt41asptEjVKHAqjZ0MgITTLjv
         V8kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836629; x=1797441429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        b=PFbv7ypwDWXwt27YpPkQKv3Nt8r5ShCURnEE7a2oTaMr/cr6uAfLMWoBbLPZBiZM7u
         ZicP41x7hNmUOQn6l3zf3LH6FWCZj2D/Yr6gRmVJcOJik3OZFiAv4X8rtfyAamdMXeGl
         9tC8km6zYuIvWTBjN0KUP+5jNJwd5URg1oBdIdxFsITP5f/eF/JCpkGgtlLF1dYgzxH2
         opRvl2JZnHHjjd1pKzrH3HKEo1DnIt86BKMx9SyNkjKyXp5bDT89pclHeMmMRy52itvH
         8Uvs/UqEeb8Z3uAQKNDCEwVq/jlZgrhF2RJCUjnL4yuu0cipiF4G2JraLv2dxxfTn8eq
         kXPQ==
X-Forwarded-Encrypted: i=1; AL+hErHhChJXrvotqTN/qLheDdUX7ddSxIJvo2BR7579e0wSL6Emj2gAy8VZe8hTyZFOVBTi79IP43+ukzlQ9D7n9vBJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFKXq8Lgb/FGsK+fRUpKImD7nS82gMhk/81L6NFFtFYpm2x5ntd
	P5DHcQSiKp4F2K87wD8+TS/i3sOkYChl5lhS1Ri9y0SVlgqR7YFHkGrgS8Iyn+9klt3ut+TiR+x
	ilArZi/BXIoK7yrQSXg8bGq3W7y38MD0=
X-Gm-Gg: AZFdTZdWKztVChwC3Axae46fejGg06CLMWOsJtvwat/J0F9YYY6zdk8ZL8BL99iZ7XF
	Yvbo1kTgibnnkmSl4RV2ybVD9CU4f9l+xGhLwYQM4t6UB2gBVByb5CeTIZMzR7utc/isd8fnkuk
	1YbktaYrJpEJZt5Ccu0UKYPMKQOn4LY+3aZQeahY4ntmu2tbLxtS3TTp1blk/U89Q1dcUyVfRFU
	ckEpWL1hySBGvqXT9M10xTpKPhodBVzDN+cfnl1vAsIM+bt3OxwVdAGeGhVHpLUMaloGVjpjqtn
	LAr2jG53WHKEoryewPMi8964duIJoY2ddnxzmuwUPXDaBkbEHxOwpFGzlM+2i+InJeDujfRKG03
	Xv0/uDtOgfenMXr13FS/EPV9nwDlThm1zLtym1Jy1dFLUk+Hnzhfvx7ER3ywIPcGzEE7AcocpCi
	O01aqEzOYojddZtakIyjSGvCZmJw0j9COiBND5V/S9ZJiE7QrQuUv+dPH4xY9Y9SaGmk7JE9AxI
	1pvWHzqMRyQ8ddcrl5SK60sHJG0CQmPBcbluGbY
X-Received: by 2002:a17:90b:1dc4:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b86f59701cmr3460199a91.16.1796836629170; Wed, 09 Dec 2026
 09:17:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com> <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <pog4hyl6QQitKUftOCKfUw@sntech.de>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 9 Dec 2026 18:16:57 +0100
X-Gm-Features: Aa3M54rNc6bsmGs70tCnVOnKRHJR53ImbJNb3cHM5SJgLAww5SKJtOHydnD5Deg
Message-ID: <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
	Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_091710_932587_E0BDF814 
X-CRM114-Status: GOOD (  22.45  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

On Wed, 9 Dec 2026 at 15:36, Heiko St=C3=BCbner <heiko@sntech.de> wrote:
>
> Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood via B4 Relay:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. Wit=
h
> > pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
> > this is necessary for this board is not known. But there must be some
> > kinda design flaw.
> >
> > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box base=
d on RK3588 SoC")
> > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch=
/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > index e869f7ecf93ce..8833d04480da5 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > @@ -348,6 +348,14 @@ hdmi {
> >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pu=
ll_none>;
> >               };
> > +
> > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_l=
evel_5>;
> > +             };
> > +
> > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_l=
evel_1>;
> > +             };
>
> hmm, not sure if that won't cause problems down the road. With this chang=
e,
> the board has two definitions here and in rk3588-base-pinctrl.dtsi .
>
> And if for whatever reason the node-name in the pinctrl.dtsi changes, all
> hell breaks looks ;-) .
>
> So I'd think the pinctrl override should do it via
>
> &hdmim0_tx0_scl {
>         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> };
>
> &hdmim0_tx0_sda {
>         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> };
>
> to prevent any such conflicts.

I agree. Sashiko complained about this is well.
Will change it as above and add a small comment on these overrides.

Sashiko also complained about input-schmitt-enable being removed.
Currently there is not "pcfg_pull_up_drv_level_x_smt" define, so I
guess that needs to be added as well.


best regards,
Joachim Eastwood


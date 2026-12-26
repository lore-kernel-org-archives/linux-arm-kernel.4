Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F7C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bOdzj7gO;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Un6MFaLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=; b=bOdzj7gO/hapOB
	9sIVdey/Gcufs0+2BjTFvH+hQazCLX9pocIkM9bCkOmcdF1tn1QuBqJMvTUFmEZ/ayDnhWUWpMsME
	7oCqPSEe3lBgzyDcswR7Nsq2R0OF2qiufzfZDraFS/ptzMzlxOiFbNJgpnK0tXtb/XPGgXDQzwyI+
	ZTNuSMPT4HfyjevKbsb1lrfHGQzqB4WLpzc0daxXBel3TPkKBKneoGVw5Uq8Q26/LRav3NPK+o4Zh
	RW39QbyIuFgKrAjmPuwKrdk/DbsNWhcUp7IU+JSHAZ71oVvxlCZogH7qOH1sv3QVKGEz0oV/WN6s9
	cGwKv/49JyjY/jAWkz5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJZM-0000000GzGE-3ICK;
	Sat, 26 Dec 2026 04:39:48 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJZJ-0000000GzFU-0t8V
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 04:39:47 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c59b602888cso606395766b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 20:39:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798259983; cv=none;
        d=google.com; s=arc-20260327;
        b=R5yoZpU+v+aXd4PWecxm48CFE3MAe+8lSRjNiOFRgEitFUmil3hKRP8nd5CD/oPc+T
         SxBgpnOPxIRE1PUPAKssQrwQRRJzx9Fa0Cf7vizTevWUirU6VEOfeGD2QqO3rt/Nul1Y
         R6LnGDfllko2h1kHZ/aaMbaFw2qeOsAL/Jx0DYWB5LN4C9Vt4r3HuC6MkuYn15jigY3u
         o4Cn4CRSKEbIaA6CVByv4atLHxOfq4+5nYdKCnyATMUWEI1JLF1mqxYW1IX5a+7NIQnN
         XhjVz07jlFA490GP6qcMkxsbMXhghQbD7LJGkaUPktWf5buHukBVnjj359hpWolv44Fy
         cVlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        fh=kZHBOt+oJtrcPrfZZJDtEPR2522DSIsHYHarCuzfx7w=;
        b=c+T7krZeWr9eSkRQcHu7dru4RJeSd7jObnLm5kYkuqTJKi6xwvyMi3Nzasm/vRNJK8
         OfW4vqevIRlSv7eQUthwLaxi9C8Bo0MLlkhELqNuiqWLab7XnUsduIEMHEgkraFwbP5N
         Yc4dSkBbg16dusdmCbLxQsET8RfCzN21Ts8IpW9VaxmI8W9MZ2UHH1pP7D7bnR1FP6lR
         9qRiO61JQCQ0BumLKL1coM4mu6uhpYQ2mLEV4wFJIe/0NbszUUSBpVE+2wVzY2tZaAht
         CPEyu1YBCkiQHgtCNEI3B43a7a5CMDDud1+nhkqYr++q6SyHEUadWoYyjhG1FBVu98+L
         lTiA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798259983; x=1798864783; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        b=Un6MFaLYeJAbRgiiYzOdbGIq0AnbU2jmVPD2QClSzIFsywMQkGtssCZeoKpmBASj1c
         V2VUg4AshIdRB+exNJYw1Vwxyi3p6Kg5QwkKQyFY3Dj0ZzQYpzLPynaIMT7zDxuhy1ys
         DQANAcHBwT6bXZV/Bzvm1WKXLTryWqOh8iXkrje+gfmfev+DoCtBpXHzygXDb/lkxYjh
         A8cnv24L1cJ7L2C+9wacvbD33iVCo3/JGF4OKCryiplqy+6VbpN6dRzcAdF0CDwcQzJk
         5GuXx1jsR3l30K2gySL6dBlUzzmKeFTc+nzHPpBh3Koira/E5RRr85V29eDvdeWu4v7o
         ChAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798259983; x=1798864783;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        b=wErm2JwHu7ivFpxGPGdKIYCK7o2dmWZw2MdK5imbdnEfyQy7IWeQEYppIfUkwrNlT6
         klyblXSLqgdWXrpdAAiAoMXkGaR3Ck4n1jWoDPHM1ljHeitkv66DZxNaeMgw0qpqGZyn
         mZEjmgPDb0X+CUXCQ7NQN9kljqS9NbJKSnbb5vQw+Sgux8cNIP59rn7oVIsb6Mt20+bb
         d48kwgbAzWFe84GfTgPPqXVG+fTz/CmIAkQKE4i8QN89zyVoXs3XH35JcmpS5SgCkUct
         /sLQCLhb94N0kxXW5NgisYpuVdmaeFQSIBvVUXMidvPMvUT6//qCHzUuUvoU7uWXdD46
         Wx9A==
X-Forwarded-Encrypted: i=1; AL+hErFXoNCH3ZRoG6/DtmiTAXQnh8BTKRARF16c6UEweIoilW4oFTbAbQwSn4M/XbA4kyiISuNUA82OCbCOY3UjNIsA@lists.infradead.org
X-Gm-Message-State: AB4q+uHRwZacpKAPj13AnRq72IDdILa+YljDHTUKun8S/aBfvrJx3+pH
	b0EvuJQk0+9mCn1XC+WPC29J/gKnwZbnDDkjdHEBohdLeH8jWHbVxwTwpGHh3vzzvO1NRnwrjdL
	jHggWWNvr+yH2uiQgdsc6S5vY2rZ03C+UunpsKDHOSg==
X-Gm-Gg: AZFdTZdwvF+JJhbELDwiGO+ru5keQnthux2IfihnWotCIrWlAiRcjgrC0ZP7IofNcsF
	kuCwWVG2fgCAYDOHXxDOFa7ov3sqs940VDJyVa1s6ng3rDPXH6lqo27RZ6xII1Aho8SQ3rwtvZ2
	SEPVV+7Zxl37bsfv/6iYhmijQnDCugOeaLCkpk+xQfkvPog690+Ja+3Q0FHyV1p0lUmrHl9FuIp
	osdn6QqDKKnBsJCj/Jlssl7/wJGIzyTtVBPB/hTkxI9GPSWPDveIoKof/D9OU6SiM4bdFH04X3T
	WvNj97x8uuxhpk/NbaL8V2UE0WZ6BWL3D20tAvyn/AZfzRV+I0jBzhh1fswoFWJahPLY5Hth+T5
	ZBrDyFFUqscfzz9o0/uMCMN4gtNaFdxv30kSr2WkvZt1vJfPpr8LSISzECkR6/bqo6cjmNKPbTP
	EEFgw3QJNRSBEOTHM=
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c59ea934c87mr762695266b.45.1798259982834; Fri, 25 Dec 2026
 20:39:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn>
In-Reply-To: <ay8B7eWYmNs_wHuF@saturn>
From: Alexey Charkov <alchark@flipper.net>
Date: Sat, 26 Dec 2026 08:39:31 +0400
X-Gm-Features: Aa3M54p8TWG2E2HH8XDwoHAJfsb5TLZonfr53FbvddBUeckbL6uJCK-lKKYv4mY
Message-ID: <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Pnut@vip.qq.com, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_203945_292746_4C2E6299 
X-CRM114-Status: GOOD (  21.28  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 3:59=E2=80=AFAM Sebastian Reichel
<sebastian.reichel@collabora.com> wrote:
>
> Hi,
>
> On Fri, Dec 25, 2026 at 05:02:19AM +0800, Ruiqi Liu via B4 Relay wrote:
> > From: Ruiqi Liu <Pnut@vip.qq.com>
> >
> > All RK806 regulators (DCDC1-10, NLDO1-5, and PLDO1-6) use write-masked
> > enable registers (RK806_POWER_EN0..5), where bits [7:4] are
> > self-clearing write-enable mask bits that always read back as zero and
> > bits [3:0] hold the enable state. Because RK806_POWER_EN0..5 are marked
> > volatile in the RK806 regmap and RK806_REGULATOR() sets both
> > enable_mask and enable_val to BIT(ctrl_bit) | BIT(4 + ctrl_bit),
> > regulator_is_enabled_regmap() compares (val & enable_mask) against
> > enable_val and unconditionally returns 0.
> >
> > While rk806_ops_dcdc already uses rk8xx_is_enabled_wmsk_regmap(), both
> > rk806_ops_nldo and rk806_ops_pldo were wired to
> > regulator_is_enabled_regmap(). As a result, all RK806 NLDO and PLDO
> > regulators always report disabled, which also causes the regulator core
> > to skip voltage ramp settling delays in _regulator_do_set_voltage(),
> > bypass unused-regulator cleanup in regulator_late_cleanup(), and return
> > 0 from regulator_is_enabled().
> >
> > Switch rk806_ops_nldo and rk806_ops_pldo to
> > rk8xx_is_enabled_wmsk_regmap() to match rk806_ops_dcdc.
> >
> > Fixes: f991a220a447 ("regulator: rk808: add rk806 support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> > ---
> > Testing (Cool Pi CM5 GenBook RK3588, 7.3.10-edge-reg23 carrying this
> > patch and the orthogonal suspend_*_state sysfs fix, 2 boots:
> > initial boot + warm reboot, sampled past 30s regulator_late_cleanup):
> > - Static / compile:
> >   * make ARCH=3Darm64 W=3D1 drivers/regulator/rk808-regulator.o: 0 warn=
ings.
> >   * scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
> > - RED (unpatched 7.3.10-edge, stock DTB):
> >   * All 10/10 RK806 DCDCs (dcdc-reg1..10) report state=3Denabled.
> >   * All 11/11 RK806 LDOs (nldo-reg1..5, pldo-reg1..6) erroneously
> >     report state=3Ddisabled despite regulator-always-on and active user=
s.
> > - GREEN (patched 7.3.10-edge-reg23, Boot 1 + Warm Reboot 2):
> >   * All 11/11 RK806 LDOs (nldo-reg1..5: vdd_0v75_s3, vdd_ddr_pll_s0,
> >     avdd_0v75_s0, vdd_0v85_s0, vdd_0v75_s0; pldo-reg1..6: avcc_1v8_s0,
> >     vcc_1v8_s0, avdd_1v2_s0, vcc_3v3_s0, vccio_sd_s0, pldo6_s3) flip
> >     disabled -> enabled on both boots; all 10/10 DCDCs remain enabled.
> >   * Zero unexpected regulator_late_cleanup() disables (all 11 RK806
> >     LDOs declare regulator-always-on in rk3588-coolpi-cm5.dtsi).
> >   * Full subsystem non-regression sweep across both boots (Wi-Fi,
> >     Bluetooth, NVMe, eMMC, eDP/backlight PWM, Panthor GPU/panvk,
> >     ES8316 audio, i2c-hid touchpad, cw2015 battery, dc-charger, lid
> >     GPIO, USB hubs): 0 regressions, 0 failed units, 0 Oops/BUG/SError.
> >
> > Tool-assisted development disclosure (per
> > Documentation/process/generated-content.rst):
> > - Root-cause audit, patch authoring, static/compile validation, and
> >   live RK3588 hardware-in-the-loop verification: Antigravity CLI
> >   (Gemini Neon).
> > - Independent adversarial bit-mask, code, and raw HIL log audit:
> >   Antigravity CLI (Gemini Carbon, High).
> > ---
>
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>
> FWIW the unintended bypass for unused-regulator cleanup means that
> this might uncover some bugs, see e.g.:
>
> https://lore.kernel.org/linux-rockchip/20261224-rk3576-hdmi-supplies-v1-0=
-de2670cf7eb9@flipper.net/
>
> It might be a good idea to explicitly not backport it to stable
> for that reason.

Agreed: before the affected boards get fixed, applying this change
would make them unusable, so my series (or some variant of it) must
land first, and backporting should probably be skipped (the
alternative is trying to make sure that DT and three different
subsystem changes land as one block, which is fragile)

FWIW, this PMIC fix is exactly what I did locally, but note that more
rk8xx variants are affected the same way, not only rk806.

Best regards,
Alexey


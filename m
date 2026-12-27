Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF19606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 00:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePg2p5rA;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=SQ3qvnwB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tbxn0Eg3Ypj7HUH++MSmQfimKoqBj7A8j5fTZDJvfvY=; b=ePg2p5rAOkkQ0bx5aGcx2iFYqP
	gWLeIrQj/raaHJaZv55WkQwyWokie1l8+zZVLu3V1S3ZaJAoJSYZdnYaOhL61kk2sA5sUzmPAwokJ
	WJ63fDy/jSRREy9m0mR90Nr5UOiM1xj3fjFWgAM6VzgP8yCrp/EEMonp/TLmyFLyrQQun2y73dD7p
	IUXY7cd+K5eITkecsX1lRhQxvWEH34xjoUI26q9EspqoNWwycF+u9dnR+fQRv/Z/dwe2IDJhTzHC8
	lNDX9q05f3Fn/OcZwOFP4tTmyHCM/Av8hNa9Oz1YV5PheR90sE4c3GdMmrPXVMofTB8a2X0waTLXu
	wYJDdGmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbx4-00000000MGN-0L93;
	Sun, 27 Dec 2026 00:17:30 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbx0-00000000MFh-3Vlv;
	Sun, 27 Dec 2026 00:17:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=tbxn0Eg3Ypj7HUH++MSmQfimKoqBj7A8j5fTZDJvfvY=; b=SQ3qvnwBWz2S7+1tU0zh3WHBaY
	VTnsspILEwy3atfgK0nADJGtmeKRYaUh7xgFB+MBeY5eKovFDIzcT88b9ynW28hxtlaoFPIUNh/Ad
	WtI+rEawajcrprtNKyBBY5Cz+Rj3h4pwQLYNITV+WaT0JmLZOkdh5EgRgbHTqCRfUrd0O5Mw7NqXJ
	lxmrGejZcD6ytEy/xhliY0XUMC8vJ2/2effPCZ8fyI0pZV0CchWibpNXO8Umi4eILplUj2H1eCGov
	4OXEV2biEJmnFo8ijVvp+JlOiAStzFfTvZZ3HkcBJks4midNbmx4na/4aHcERhV0aiLxMRJ7/aUc/
	+bTiCKWg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Pnut@vip.qq.com
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Shengfei Xu <xsf@rock-chips.com>, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org, Ruiqi Liu <Pnut@vip.qq.com>
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
Date: Sun, 27 Dec 2026 01:17:18 +0100
Message-ID: <hshKHVkPRXK-XLFvN8MhKA@sntech.de>
In-Reply-To: <iNcLXveJRyiNz691t5sfJg@sntech.de>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <iNcLXveJRyiNz691t5sfJg@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_161726_883388_E52D70B3 
X-CRM114-Status: GOOD (  16.53  )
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

Am Sonntag, 27. Dezember 2026, 01:12:16 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Heiko Stuebner:
> Am Donnerstag, 24. Dezember 2026, 22:02:19 Mitteleurop=C3=A4ische Normalz=
eit schrieb Ruiqi Liu via B4 Relay:
> > From: Ruiqi Liu <Pnut@vip.qq.com>
> >=20
> > All RK806 regulators (DCDC1-10, NLDO1-5, and PLDO1-6) use write-masked
> > enable registers (RK806_POWER_EN0..5), where bits [7:4] are
> > self-clearing write-enable mask bits that always read back as zero and
> > bits [3:0] hold the enable state. Because RK806_POWER_EN0..5 are marked
> > volatile in the RK806 regmap and RK806_REGULATOR() sets both
> > enable_mask and enable_val to BIT(ctrl_bit) | BIT(4 + ctrl_bit),
> > regulator_is_enabled_regmap() compares (val & enable_mask) against
> > enable_val and unconditionally returns 0.
> >=20
> > While rk806_ops_dcdc already uses rk8xx_is_enabled_wmsk_regmap(), both
> > rk806_ops_nldo and rk806_ops_pldo were wired to
> > regulator_is_enabled_regmap(). As a result, all RK806 NLDO and PLDO
> > regulators always report disabled, which also causes the regulator core
> > to skip voltage ramp settling delays in _regulator_do_set_voltage(),
> > bypass unused-regulator cleanup in regulator_late_cleanup(), and return
> > 0 from regulator_is_enabled().
> >=20
> > Switch rk806_ops_nldo and rk806_ops_pldo to
> > rk8xx_is_enabled_wmsk_regmap() to match rk806_ops_dcdc.
> >=20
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
> >=20
> > Tool-assisted development disclosure (per
> > Documentation/process/generated-content.rst):
> > - Root-cause audit, patch authoring, static/compile validation, and
> >   live RK3588 hardware-in-the-loop verification: Antigravity CLI
> >   (Gemini Neon).
> > - Independent adversarial bit-mask, code, and raw HIL log audit:
> >   Antigravity CLI (Gemini Carbon, High).
> > ---
>=20
> Looks good, but please follow the suggestions by Sebastian and
> Alexey:
>=20
> - mention in the commit message that it should be part of stable
>   to not break boards retroactively
> - drop the stable tag
> - as this AI assisted anyway, please let it find the other occurences
>   in other RK8xx variants. TRMs for all variants have already leaked
>   everywhere on the internet and I guess all those LLMs will already
>   have ingested them :-)

please ignore this mail ;-) ... found your reply from earlier
too late before sending this one.

Heiko




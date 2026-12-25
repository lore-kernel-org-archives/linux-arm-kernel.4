Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 23:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpE2YBuo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=TY/yOq5W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2tTdGntmdk8zdIDhF4drcJdcj8dH/HzOyrPorwXZCyk=; b=QpE2YBuo48lZOCZLT9fwtfWfGn
	qGcSIOM3nwHMuN5AMKrLoG6pk6h/VZae9lNiTxxy8hZYNl/nlnlPbPXSE7yybb8gqMg4oxQ/ZLMW+
	TsY+fAGbEwSjP4uadFhSmBpKfe1nVJV0VEizaaNnUB8AbyUbSlJ2oP1IEFtBx+yxPhqPEPCfFchqE
	u/cF+yMUchc0wt5EDxscv08Y4eZoWmta8B90xaxGjq/C1LRtFNzORDN5mbcS6djKll+1Jd1Zia7Ff
	WrVlHD3K5D7Qm/SpmCSYnUqgmYD1NasqAs3uerG5WrzrT7+5ZM4LMQUupHV5ci4en13eYAPioQ3ZU
	OUBuVXjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFC6-0000000GpZr-38sT;
	Fri, 25 Dec 2026 23:59:31 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFC3-0000000GpZN-44Q2;
	Fri, 25 Dec 2026 23:59:29 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798243160; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=XRhvuZMXKf3CjPFEyHjcx5ESHd4nzXAV0gPPfJ3MjmXt/2jU1C8i7dxzJS1xWEpptlSxsUZDNVQgo74yAXoYuOaJ4vyjRu9JfaAUheKdKGNh0YNdMxjY+zVmp2UQGIcEe4+3PAUje8GnBhFlFctV6UioG2ZNmsNj8JC/bO3KZSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798243160; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2tTdGntmdk8zdIDhF4drcJdcj8dH/HzOyrPorwXZCyk=; 
	b=LPyV0fOzqPVVPVEWC62LjQQMOuW8Mb+/+RredZd7MEmyjI8LROMqZciZf/x/V6IZxiUSdCZrZUiQkTe6yVImxDATL/pz1BTI6CNOH8yLN7NxeZ1+wDGsIQgtf3D/vffBuY73iEE2kxV4cZJkoxFqdKQc0uBCRI3e1E8rZHz1j30=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=TY/yOq5WGbBkAFRgya7cH2tARu4d4Hd7hXpp1zbfaoaOIcFg8fze+YJPpu7BMuZtsF16o7T4AtaD0l8fhPrzGujlh6PPUAe1swKX7vohBttBABe4BsW+1EVeFBgnEzZntugvokMbSMJOgU+PEmUaVA90eCJ6IPfl5rb5N2EG0EU=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=2tTdGntmdk8zdIDhF4drcJdcj8dH/HzOyrPorwXZCyk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798243158075358.00901867329026;
	Fri, 25 Dec 2026 15:59:18 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 1D9C4DBA334; Sat, 26 Dec 2026 00:59:14 +0100 (CET)
Date: Sat, 26 Dec 2026 00:59:14 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Pnut@vip.qq.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Alexey Charkov <alchark@flipper.net>
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806
 LDOs
Message-ID: <ay8B7eWYmNs_wHuF@saturn>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rddd2iltftu43lsb"
Content-Disposition: inline
In-Reply-To: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.232.21
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_155928_075387_BDD99301 
X-CRM114-Status: GOOD (  22.57  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--rddd2iltftu43lsb
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806
 LDOs
MIME-Version: 1.0

Hi,

On Fri, Dec 25, 2026 at 05:02:19AM +0800, Ruiqi Liu via B4 Relay wrote:
> From: Ruiqi Liu <Pnut@vip.qq.com>
>=20
> All RK806 regulators (DCDC1-10, NLDO1-5, and PLDO1-6) use write-masked
> enable registers (RK806_POWER_EN0..5), where bits [7:4] are
> self-clearing write-enable mask bits that always read back as zero and
> bits [3:0] hold the enable state. Because RK806_POWER_EN0..5 are marked
> volatile in the RK806 regmap and RK806_REGULATOR() sets both
> enable_mask and enable_val to BIT(ctrl_bit) | BIT(4 + ctrl_bit),
> regulator_is_enabled_regmap() compares (val & enable_mask) against
> enable_val and unconditionally returns 0.
>=20
> While rk806_ops_dcdc already uses rk8xx_is_enabled_wmsk_regmap(), both
> rk806_ops_nldo and rk806_ops_pldo were wired to
> regulator_is_enabled_regmap(). As a result, all RK806 NLDO and PLDO
> regulators always report disabled, which also causes the regulator core
> to skip voltage ramp settling delays in _regulator_do_set_voltage(),
> bypass unused-regulator cleanup in regulator_late_cleanup(), and return
> 0 from regulator_is_enabled().
>=20
> Switch rk806_ops_nldo and rk806_ops_pldo to
> rk8xx_is_enabled_wmsk_regmap() to match rk806_ops_dcdc.
>=20
> Fixes: f991a220a447 ("regulator: rk808: add rk806 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
> Testing (Cool Pi CM5 GenBook RK3588, 7.3.10-edge-reg23 carrying this
> patch and the orthogonal suspend_*_state sysfs fix, 2 boots:
> initial boot + warm reboot, sampled past 30s regulator_late_cleanup):
> - Static / compile:
>   * make ARCH=3Darm64 W=3D1 drivers/regulator/rk808-regulator.o: 0 warnin=
gs.
>   * scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
> - RED (unpatched 7.3.10-edge, stock DTB):
>   * All 10/10 RK806 DCDCs (dcdc-reg1..10) report state=3Denabled.
>   * All 11/11 RK806 LDOs (nldo-reg1..5, pldo-reg1..6) erroneously
>     report state=3Ddisabled despite regulator-always-on and active users.
> - GREEN (patched 7.3.10-edge-reg23, Boot 1 + Warm Reboot 2):
>   * All 11/11 RK806 LDOs (nldo-reg1..5: vdd_0v75_s3, vdd_ddr_pll_s0,
>     avdd_0v75_s0, vdd_0v85_s0, vdd_0v75_s0; pldo-reg1..6: avcc_1v8_s0,
>     vcc_1v8_s0, avdd_1v2_s0, vcc_3v3_s0, vccio_sd_s0, pldo6_s3) flip
>     disabled -> enabled on both boots; all 10/10 DCDCs remain enabled.
>   * Zero unexpected regulator_late_cleanup() disables (all 11 RK806
>     LDOs declare regulator-always-on in rk3588-coolpi-cm5.dtsi).
>   * Full subsystem non-regression sweep across both boots (Wi-Fi,
>     Bluetooth, NVMe, eMMC, eDP/backlight PWM, Panthor GPU/panvk,
>     ES8316 audio, i2c-hid touchpad, cw2015 battery, dc-charger, lid
>     GPIO, USB hubs): 0 regressions, 0 failed units, 0 Oops/BUG/SError.
>=20
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Root-cause audit, patch authoring, static/compile validation, and
>   live RK3588 hardware-in-the-loop verification: Antigravity CLI
>   (Gemini Neon).
> - Independent adversarial bit-mask, code, and raw HIL log audit:
>   Antigravity CLI (Gemini Carbon, High).
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

FWIW the unintended bypass for unused-regulator cleanup means that
this might uncover some bugs, see e.g.:

https://lore.kernel.org/linux-rockchip/20261224-rk3576-hdmi-supplies-v1-0-d=
e2670cf7eb9@flipper.net/

It might be a good idea to explicitly not backport it to stable
for that reason.

Greetings,

-- Sebastian

>  drivers/regulator/rk808-regulator.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/regulator/rk808-regulator.c b/drivers/regulator/rk80=
8-regulator.c
> index 3e51a758c..f4a7b0415 100644
> --- a/drivers/regulator/rk808-regulator.c
> +++ b/drivers/regulator/rk808-regulator.c
> @@ -975,7 +975,7 @@ static const struct regulator_ops rk806_ops_nldo =3D {
> =20
>  	.enable			=3D regulator_enable_regmap,
>  	.disable		=3D regulator_disable_regmap,
> -	.is_enabled		=3D regulator_is_enabled_regmap,
> +	.is_enabled		=3D rk8xx_is_enabled_wmsk_regmap,
> =20
>  	.set_ramp_delay		=3D regulator_set_ramp_delay_regmap,
> =20
> @@ -994,7 +994,7 @@ static const struct regulator_ops rk806_ops_pldo =3D {
> =20
>  	.enable			=3D regulator_enable_regmap,
>  	.disable		=3D regulator_disable_regmap,
> -	.is_enabled		=3D regulator_is_enabled_regmap,
> +	.is_enabled		=3D rk8xx_is_enabled_wmsk_regmap,
> =20
>  	.set_ramp_delay		=3D regulator_set_ramp_delay_regmap,
> =20
>=20
> ---
> base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
> change-id: 20261225-b4-rk806-ldo-is-enabled-e4c0ca0c55df
>=20
> Best regards,
> -- =20
> Ruiqi Liu <Pnut@vip.qq.com>
>=20
>=20
>=20

--rddd2iltftu43lsb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsvA04ACgkQ2O7X88g7
+ppkCw/8Ca8V8zYjjhoXbXcrM7RSbKJPpb9AyMejWAg42zJqezyfa6hjQS/Wa8KJ
Dner+lV0qA/67NWlx5KkRje4fmyIl+Ymrgo5fJ70rv5d0xZ/zA9EK80dbZyVjnyB
MUwrVeOlLZCaCHNnfsdfYoLKosgBb1JtR5F/Y4o2jSOSu71Ry4ETINTeugCXQoCT
l7Zq2s6soflpJiVolsRUleJmA+HgKjKPGqDk/t4VUZGUYhhjaLZ1zxHjaAVS3Z3t
BCiQiF6Ockbf7Rb/f5MDoBiyucv8kUnAM9zR7JhUdid54Y4olcgaJPVZHGqn3/H5
e4vhf/CgX7QjIW+Len75K0gEeQcvmE5LvYFyo9qwogaW55FXeVVdNefkPWLtJAfJ
ANKX1Jl9DJ5iXXv32T2yTXnQyj7DL/2RJxTd6pNDGiTsaTBEx3AQGQqpbgfMw+Mb
FJ0yDKjpyzJiestqJo+lRvPv3tBLmgp5Qvou5wDWh69t/cYNMJ0Lwjfr9EB8C8tX
GvisJl5SUqDHKe413Qos7VNc5De4Ij5jbG4y3wXb39dEBkftB6437m3U9L5l2Lxq
tlUVK0zZ6dBQPleszXBlLHSGWF9uv3eX/jP7YXvlWJNWT3BgS+mG0wJPQh9FfWBm
+V3C1A999b2qMxHaCbPbd8TC7TuR79OSd5K8qwqdSfrQ2AZQsS4=
=B4qF
-----END PGP SIGNATURE-----

--rddd2iltftu43lsb--


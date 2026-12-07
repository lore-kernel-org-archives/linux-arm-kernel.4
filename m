Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE38A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=405ASC5f;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xwSVUY7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=arT2+HkFgFDO8XiEMY28Tkp0bn4pGXySukEIqDly7TA=; b=405ASC5f2TLexxNnBwVH0Rh1wH
	i7diSaJVaDGiJ2w52Ie0TbU/eEtBHzPaYcwE6+CKcgXYnUhqVS85lmz9Fdzn40TuEO3UyA3iB9Ssb
	WSiZ7zgjncO11zzKKU2xq3fB6BIqTzzKqO+eqh3GI+IJvnGW4aAtz15EyIMVFow2dsDJhWvsv1Pqf
	X/IyQdpBHU7Y12UM5enqrGN+z3bCEfySiUjrBFuvKOyYuxya6RPzM0+af44n7lk/VqOWoqKMPUxx5
	Pxc+GjOl3OZCsvY9GwFgkevfTw2+nKMopriDYDf/3690SmTsqr87oItuuCEb2vUjiKvg6pOFPID0v
	BSVUEIrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagjv-00000007Z3r-0FAt;
	Mon, 07 Dec 2026 21:59:19 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagjZ-00000007Yub-2ZOk;
	Mon, 07 Dec 2026 21:59:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=arT2+HkFgFDO8XiEMY28Tkp0bn4pGXySukEIqDly7TA=; b=xwSVUY7wqcemlPrZsxY/A2+Kc9
	yVjf0dgHlK0IajW+QX8vsvcQolbS/egOQOwDI8QOaBMI1Gve5vj8eu/Mkny9kJX2BcNn76FXbtlpH
	x+AILBTR9FBIzKId5m0NMgnDwCaQVP4pQcx+YMGBJ6cM/9uRl+L3n2n3hUrJRt4F6Jesm3mILK9OR
	pcabhzdkmQX0dXVhdW534BWwuz19BLUXWJr1HvermbBBZMnqbiOOAgAIwC9heGJV5ni3SqQDERz12
	3qgU7dhiemT88xBxHbf8lY0oSruEAb9B/RFCUNU0o7PQT5wlT/Y9ht5UqLP8vBTd3E3o/cDN+UsBm
	2L0hBTWw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 1579567540@qq.com
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Cunhao Lu <1579567540@qq.com>
Subject: Re: [PATCH v2 2/2] thermal: rockchip: Add RK3572 support
Date: Mon, 07 Dec 2026 22:58:52 +0100
Message-ID: <xc07HWytR_yE7Z2AD0kHZw@sntech.de>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
 <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135900_492825_96C5A80B 
X-CRM114-Status: GOOD (  14.99  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 3. Dezember 2026, 08:10:27 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Cunhao Lu via B4 Relay:
> From: Cunhao Lu <1579567540@qq.com>
>=20
> Add support for the five TSADC channels on the RK3572: center, GPU/NPU,
> DDR, little CPU cores and big CPU cores.
>=20
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


>  drivers/thermal/rockchip_thermal.c | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>=20
> diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchi=
p_thermal.c
> index 5e32703960ba..e762daab5b01 100644
> --- a/drivers/thermal/rockchip_thermal.c
> +++ b/drivers/thermal/rockchip_thermal.c
> @@ -1303,6 +1303,31 @@ static const struct rockchip_tsadc_chip rk3568_tsa=
dc_data =3D {
>  	},
>  };
> =20
> +static const struct rockchip_tsadc_chip rk3572_tsadc_data =3D {
> +	/* center, gpu_npu, ddr, little_core, big_core */
> +	.chn_offset =3D 0,
> +	.chn_num =3D 5, /* five channels for tsadc */
> +	.grf_required =3D false,
> +	.tshut_mode =3D TSHUT_MODE_GPIO, /* default TSHUT via GPIO give PMIC */
> +	.tshut_polarity =3D TSHUT_LOW_ACTIVE, /* default TSHUT LOW ACTIVE */
> +	.tshut_temp =3D 95000,
> +	.initialize =3D rk_tsadcv8_initialize,
> +	.irq_ack =3D rk_tsadcv4_irq_ack,
> +	.control =3D rk_tsadcv4_control,
> +	.get_temp =3D rk_tsadcv4_get_temp,
> +	.set_alarm_temp =3D rk_tsadcv3_alarm_temp,
> +	.set_tshut_temp =3D rk_tsadcv3_tshut_temp,
> +	.set_tshut_mode =3D rk_tsadcv4_tshut_mode,
> +	.get_trim_code =3D rk_tsadcv2_get_trim_code,
> +	.trim_slope =3D 923,
> +	.table =3D {
> +		.id =3D rk3588_code_table,
> +		.length =3D ARRAY_SIZE(rk3588_code_table),
> +		.data_mask =3D TSADCV4_DATA_MASK,
> +		.mode =3D ADC_INCREMENT,
> +	},
> +};
> +
>  static const struct rockchip_tsadc_chip rk3576_tsadc_data =3D {
>  	/* top, big_core, little_core, ddr, npu, gpu */
>  	.chn_offset =3D 0,
> @@ -1388,6 +1413,9 @@ static const struct of_device_id of_rockchip_therma=
l_match[] =3D {
>  		.data =3D (void *)&rk3568_tsadc_data,
>  	},
>  	{
> +		.compatible =3D "rockchip,rk3572-tsadc",
> +		.data =3D &rk3572_tsadc_data,
> +	}, {
>  		.compatible =3D "rockchip,rk3576-tsadc",
>  		.data =3D (void *)&rk3576_tsadc_data,
>  	},
>=20
>=20






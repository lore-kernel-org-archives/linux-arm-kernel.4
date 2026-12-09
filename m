Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1EB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dOfZI+SP;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=czsjyhj1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ndBJMfOw3nk1puV0BIgNHGANXtUY+sGLx4QJy4P3BHE=; b=dOfZI+SPhi0riP3IvQSzmxfRWf
	SD03Epp+UkcXXmF55tXZXatGAmw0m8Wa/wTpKQKG1aASpwss2R0dVMw50Bfpa4j5CW18jhGzTAwtc
	o+kepYeVEJZuniOGW0FHkPwneL58guClYCripj291T+qk9dOtcO1YfSHeHN3E5TKOzXGxTC1a7jPF
	jlEL4SYFq3QhoMwZ7dwpA1V1mtHiMF956qOqJLE9QNOIC/Hox5ubzsINB+VhBbne7E3QzeRTKsc8k
	bHHyVSABVZmFWAfGqX1ZGBc77jWka0vIORwlG++iXE5xKBSbgVEAy3EPUb/1hSczqS5HWQdd7fd2p
	mYiQsY9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIl9-0000000CIID-0nln;
	Wed, 09 Dec 2026 14:35:07 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIl7-0000000CIFk-0GFU;
	Wed, 09 Dec 2026 14:35:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ndBJMfOw3nk1puV0BIgNHGANXtUY+sGLx4QJy4P3BHE=; b=czsjyhj1sWPMvxvQiMabx37Ais
	JvH3zDBu3qA/cRhtlyeqq1k8243oKFNCuXNpXcFTx368su6gGhJugYYMUO92lO5XxA1DkRAS1SBhg
	OubO9grTzzUui3mD/L0bE9K/nS8WYVJpgiJpqpyN7x5rtYzJ1l2kW+qFAyI1axaOL9ksBUxXQhdMR
	sFXDP7eNbk+2kjM/n1n4JTru7U2S8LzY8EdVdTSp3TnQZ69QePMmbhKRucDlu8/fNblRiyJLJdDr7
	GJnVX5EbT2Onqh2Gwcy9+q7/zCoI5qusmqbPp2Qyt/0osbFoONgBY6xRQHy69UxS/uTNZBCJlHvQk
	Ybt7OIhg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Viktor Oreshkin <imselfish@stek29.rocks>, joachim.eastwood@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
Date: Wed, 09 Dec 2026 15:34:56 +0100
Message-ID: <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063505_391735_8D8E02B0 
X-CRM114-Status: GOOD (  14.17  )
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

Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Joachim Eastwood via B4 Relay:
> From: Joachim Eastwood <joachim.eastwood@gmail.com>
>=20
> Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. With
> pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
> this is necessary for this board is not known. But there must be some
> kinda design flaw.
>=20
> Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based =
on RK3588 SoC")
> Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/a=
rm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> index e869f7ecf93ce..8833d04480da5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> @@ -348,6 +348,14 @@ hdmi {
>  		hdmi0_tx_on_h: hdmi0-tx-on-h {
>  			rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pull_none>;
>  		};
> +
> +		hdmim0_tx0_scl: hdmim0-tx0-scl {
> +			rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> +		};
> +
> +		hdmim0_tx0_sda: hdmim0-tx0-sda {
> +			rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> +		};

hmm, not sure if that won't cause problems down the road. With this change,
the board has two definitions here and in rk3588-base-pinctrl.dtsi .

And if for whatever reason the node-name in the pinctrl.dtsi changes, all
hell breaks looks ;-) .

So I'd think the pinctrl override should do it via

&hdmim0_tx0_scl {
	rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
};

&hdmim0_tx0_sda {
	rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
};

to prevent any such conflicts.


Heiko




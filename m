Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B13606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Okx9139L;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=CskIItit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x4QvF3sdkCG23lTe+l/Z1dE2VLFbUJRubNeJ3QGWrLc=; b=Okx9139LbjP2q9
	63akP1ManYJ5nk0lxGl8W2gYzzBsLMKZrnIf6aaXGdsQ5RgH/2XRWMh1eemvHI0nfuEBZvVQr2KnP
	FcMW6LmMA6+KqHt6MK8GgMAnLe0mnKcRcoBhJXwAmOUs6Fxhbp9HXbvkK6c0g+di2/4xv8p/XxwqL
	I02thPm3fjO2sQpF8r0lxrPtx1dhvj9XRuXYSLREamF0CaLA/nXdiEkfysKeEZUen4U15hd1dpaCM
	qdFvL/5+te3kADaMtO6hZAJsUfLeM+sK/wpyS7uBikSoxzoBlUkZNmS1/6r5Lh5NOeveCZ3xAD+Vv
	aUC8aGapv0xPe94MtyEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfctT-000000081uU-0HXO;
	Mon, 21 Dec 2026 12:53:35 +0000
Received: from out-161.mta1.migadu.com ([2001:41d0:203:375::a1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfctP-000000081tT-1j11
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:53:33 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=D1JY8joYQAN2tCYgJeqcByKstlNYCiMa2bfhjEfXWeo=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797857609; v=1; x=1798462409;
 b=CskIItitiPVqImAa+D0M792voixXLcN1ruilqjc6ytYJCX0r6R3vVh7uoMbCTlXOFeyH1GLF
 hntrCdPFhZOqYzARs2QJgGUIEWhm3OijT00robu5PjYQ2GwBVay6+Xu533qfJtkYUcJUM1ZloxH
 UnaTHmJ9Ighs1b0bD8g+bE/1w1iMsVyO2ddnxQjfPRZik5YNaUVB5nk3K8Q95sTMNHNzsANo52m
 Tn+OuE7uTbiGBk1wXtQ86XqpDWLaWw5bbMo5obMjueljj/YIWBFR5wtG5dKckhFmAD7SoO2TkFi
 p8nikIzof+ZE73Uf6wMKaBQv7keUiBT0soRKo5NSQa3qA==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8d1d5c89011f36d4;
	Mon, 21 Dec 2026 12:53:29 +0000
X-Mizu-Trace-ID: 8d1d5c89011f36d4
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 13:53:23 +0100
Message-Id: <DNQFBWVX3GZF.2GZAL4CF43TBD@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Midgy BALON" <midgy971@gmail.com>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>
Cc: "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Jonas
 Karlman" <jonas@kwiboo.se>
Subject: Re: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the
 NPU-specific IOMMU compatible for the NPU MMU
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-6-midgy971@gmail.com>
In-Reply-To: <20261221115714.99826-6-midgy971@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_045331_589509_FBF38D65 
X-CRM114-Status: GOOD (  15.28  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 12:57 PM CET, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
>
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
> (binding added in the previous patch), so the rockchip IOMMU driver
> maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
> ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
> list it as a fallback compatible and must keep the plain v2 behavior.

If a new version is made, add the following line/link?

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-c=
hips.com/

(or to https://lore.kernel.org/r/fd4e087a-982e-414f-89b0-96505ca2878a@rock-=
chips.com/)
so that the commit documents where the reason is coming from.

Cheers,
  Diederik

> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 7d16dbb27..2117ce4b7 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
>  	};
> =20
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible =3D "rockchip,iommu";
> +		compatible =3D "rockchip,rk3568-npu-iommu";
>  		reg =3D <0x0 0xfde4b000 0x0 0x40>;
>  		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
>  		clock-names =3D "aclk", "iface";




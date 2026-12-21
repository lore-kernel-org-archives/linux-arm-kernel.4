Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0030A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cd4g14w3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czf/xcUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4SjAiR53mQaBQ3nJEfLw3mJcE8Z8//rVOCeDAqPsoys=; b=Cd4g14w3cqvX0PoIpRM7bMrymY
	OLIsj1RWz/RzPJQ2v9sz66yhUp/qgA0dbj8wOEHpLDIPaDdWjOZrueoq5cbIaY9qvNoQFW5kMSd2p
	VuHlbHz4eIah9gbVRAn+28EYWp5ch10QGEf7XSn+Bk+BKl50YFqaS7qz1zPl3Tgqgnpeik+A9Q1sL
	MMXFwl4IGbh+1e2uwBZnVWvc9uvbGYnHVj+/4bU041tifZ2bz3gpKLKKgZ0CyNfdof3PiV7VMZ0c5
	qgYLComedurglzPjgK01cDdZMRmMa2+3AA+U6Hb3aypwwGF/qM/QfwR+vUVSc5v2Xnhzn7Me9XzO0
	SLe6g09Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjEg-000000097rC-09Y4;
	Mon, 21 Dec 2026 19:39:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjEe-000000097qx-3hXc;
	Mon, 21 Dec 2026 19:39:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BEC440B50;
	Mon, 21 Dec 2026 19:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D9E1F000D9;
	Mon, 21 Dec 2026 19:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881992;
	bh=4SjAiR53mQaBQ3nJEfLw3mJcE8Z8//rVOCeDAqPsoys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=czf/xcUnlb3o240pRhrARXRncN1MNNH01aMDJtCsYPJyYLS+QKdgyHALW+cYj23av
	 M0MAh0IqzzTe+x7shdta1PozAriueDF6t5gGvPlK+omrkyOpFP4d32EvzQ0G/w2Aj0
	 M6BOAhIqOc+0Ve9K1H/WunLUf3+qi1RppMZpz71z3QYuYOe+29XV3TBJ6uFFVpq0R7
	 fWN4ZbYuQCRmagt46B3zBaAFF/hxEQdu4cTfhrhlT2U5sQJngjmGSWCzlCKCmQSHs6
	 BWhCtpndXxPWcuH3yMTrxY5Z+P4mZz11mZrmudi8UGr0CcuN7UjMx+MAmIta3TQ2wW
	 BHeDKPxOfDh+w==
Date: Mon, 21 Dec 2026 19:39:48 +0000
From: Conor Dooley <conor@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Message-ID: <20261221-channel-subway-90c4901a5767@spud>
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-5-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="MWAVVGjLeaTrp27/"
Content-Disposition: inline
In-Reply-To: <20261221115714.99826-5-midgy971@gmail.com>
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

--MWAVVGjLeaTrp27/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:57:13PM +0100, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
>=20
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
> add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
> untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
> must keep the plain v2 behavior.  (The ISP MMU has the same limitation
> and can use the new compatible when its DT node is added.)
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml =
b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> index 6ce41d11f..2c275d59d 100644
> --- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> +++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> @@ -23,6 +23,9 @@ properties:
>        - enum:
>            - rockchip,iommu
>            - rockchip,rk3568-iommu
> +          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
> +          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the dri=
ver)

Not really sure why this comment is required, but not askin for a
removal.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> +          - rockchip,rk3568-npu-iommu
>        - items:
>            - enum:
>                - rockchip,rk3576-iommu
> --=20
> 2.39.5
>=20

--MWAVVGjLeaTrp27/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymAhAAKCRB4tDGHoIJi
0sRdAQCUFJ8m/9YntkHuPAj+vDphej/7hiEnqgr0IUPLAR4hhgD/QIZQx77Vmp0m
8z8kpzHjZniX8O8OtMMAby6InXbszg4=
=m2hg
-----END PGP SIGNATURE-----

--MWAVVGjLeaTrp27/--


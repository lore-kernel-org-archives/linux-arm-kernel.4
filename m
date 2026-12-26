Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1185C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 00:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OHC2oswD;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EURlYVb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ugJ/bCAiRjWKlhZNvZGY33M2hq8zWgifutjIS1uIPCo=; b=OHC2oswD4XSwhr9X4DZJCIF0I4
	a6MG2ELhyDh+tOGHLdIkdU1vPif07Jiu5onV9COyKFL6wt6k08U8rleClvy04yddqKdT1pWuIkrtr
	b8rqNVyxP3ozOe1juANddt6OKD7LQ7AGNfb/ayhCljifo97eBGgV8vf8WVd7M7UoBtbmwxVwl9lhW
	nyHp+w4iSdZSAvhfiHHIN9KufJqNidBYyoYGne884RfwtHIlmDEZ4oDZFGFhL0/CTBXl1dLZlBkUB
	FeWWZUAim9Zdw8lrzb/3O9ipq6egc74r4HCgpnxg8Ld5XivNyBUE5f3wQ5WiVfUP6zQlYmeihbU2q
	LudGZogw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFPJ-0000000Gq5L-0nLa;
	Sat, 26 Dec 2026 00:13:09 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFPG-0000000Gq4x-4AjT;
	Sat, 26 Dec 2026 00:13:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ugJ/bCAiRjWKlhZNvZGY33M2hq8zWgifutjIS1uIPCo=; b=EURlYVb7LhePsycPrO0nkRRxzy
	OlJtFYB2376xzfR3H2u4A7Zf1VI4P9Q3yX/pZxtBKCrTvgG6skeF+jcbiNnj1MzZiPykpQ/sRwct3
	RToH9tOwGCFdyETvtsD6PiaRWRqmOsn4sQh4JwfRC4epEBy1uNdIUkQ7GtNiEg1cyKS2ChUGqvOG4
	QM19G2E4TLsF7G9dpH2EWLst9cTDFLyrJKdmSv/034ieNLPs+L6WEgUVRkTKm1pkeOjFwCTJ1u2Rn
	qQ/1trdAa1GEzGPDl5HjS0qB3qVwLhK+kO82KH/RDk6UN0Uhz+7i0eCDHT5ackrKJkET0KLYrYTo+
	WCi7SrqQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Krzysztof Kozlowski <krzk@kernel.org>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass storage
 reboot mode
Date: Sat, 26 Dec 2026 01:12:59 +0100
Message-ID: <d-V1uWSyRfGFNDGX-RCaHg@sntech.de>
In-Reply-To: <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <179818817042.33409.33747274689612406.b4-reply@b4>
 <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_161307_056825_07FE5A1F 
X-CRM114-Status: GOOD (  14.65  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Freitag, 25. Dezember 2026, 09:58:39 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Ruiqi Liu:
> On Fri, Dec 25, 2026 at 09:42:50AM +0100, Krzysztof Kozlowski wrote:
> > No, ABI is not fixed. Whatever bindings U-Boot contributors wanted, they
> > HAD TO consult it with Linux first if they want that to be ABI for
> > Linux.
> >
> > rock-chips adding some random ABI bypassing Linux is therefore not an
> > ABI for us. Even if it was added in 2016.
> >
> > You never responded to comments, so I need to keep repeating myself.
> >
> > I will not repeat more, just NAK.
>=20
> Hi Krzysztof,
>=20
> Apologies for sending v2 without first replying on the v1 thread to
> discuss your comment.
>=20
> Understood regarding the DT bindings ABI policy; I will drop patch 2/3
> (BOOT_UMS / mode-ums) from this series. Before sending v3, do patch 1/3
> (rockchip,rk3588-pmu0-grf) and patch 3/3 (rk3588-base.dtsi pmu0_grf with
> only the existing standard reboot-mode properties) look okay to you and
> Heiko?

you'll have to drop the UMS part from patch 3 when you drop this patch,
but otherwise patches 1+3 look fine.


Heiko




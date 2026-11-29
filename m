Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A70606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 17:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yrbwuZH;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m1XuqUWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=afawuhb5iC6E3aec1Xe6RASZ1RJcYkWgtKKGdXe1p+8=; b=1yrbwuZHuDJNrXHm6g5eH+JeVz
	DBrC+JDli+lrBe8CZaDzTepl1Os9PSv9hUvFS2Spa6x0eTo/Tn7myKGcrJ4/Dg7WJRgR9jINWJrfn
	lTu5talljlMbdEBx6RvLDsfcaaORn3IdnqX0ov6imbhTfeCTtK7s9Tj5SZYrR88RDrvzQ1RjtxiIl
	PIlmWinXiaLhYvsWM6fAXO87RNasta0saH5pCbPtyN1M0aQpkRPo37Bom8m1MuQDGggoq9cIF6FpV
	lIOcX+0ZvLBSHr9b7qabhA8GFSRg109D/igyasJe52VTX5SpzUrhnMNvXR4JOvzutNw5B+Lgfquy6
	77qxU61A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiW4-00000002ID2-2uvT;
	Sun, 29 Nov 2026 17:16:44 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiVr-00000002I96-0Uyb;
	Sun, 29 Nov 2026 17:16:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=afawuhb5iC6E3aec1Xe6RASZ1RJcYkWgtKKGdXe1p+8=; b=m1XuqUWeuNf2oVqk9AwNxdbNHn
	pPdFlYKoglI31yhIh5EtX7SFTu9XrUwqwQBoUcClImyfplxmT47ZmErebv2W/zp0qNbdDGi6dWfdA
	mOw6sMjvFwjpFjvMtEUKB1rRW71/Ba9cwWxt1MkS24lvENuDWWIVt2xttFVRatEAaNt13hWamS3HE
	W9ZwwgFThQ22f+Iu8s+/E1WQ7AGEgCPwiZAQsSg68bV7Gu04+CwCWV55VBV1yQ0xdVrD9IC8biDEa
	PSpcZ47Po73nx8HUhs7Vf3mYqXBhZQCT4wOHdC1DsiYFUW3c9UgT8QaIEeUkBjELIQ3sP8xUVl5kf
	tuIEkoAQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, aiyengar1990@gmail.com
Cc: Pranjal Shrivastava <praan@google.com>,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Finley Xiao <finley.xiao@rock-chips.com>,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH v4 2/3] iommu/arm-smmu-v3: Enable an optional clock
Date: Sun, 29 Nov 2026 18:16:24 +0100
Message-ID: <pgU2399uR3Civ5ZQ_X0oqA@sntech.de>
In-Reply-To: <20261126-smmu-v3-pcie-pd-v4-2-c340c2dbd1d2@gmail.com>
References: <20261126-smmu-v3-pcie-pd-v4-0-c340c2dbd1d2@gmail.com>
 <20261126-smmu-v3-pcie-pd-v4-2-c340c2dbd1d2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_091631_176113_E2BF02D8 
X-CRM114-Status: UNSURE (   8.31  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 26. November 2026, 10:54:14 Mitteleurop=C3=A4ische Normalzei=
t schrieb Arun Iyengar via B4 Relay:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> On the RK3588 the PCIe SMMU's clock is gated as unused when no PCIe
> controller holds it, and the CR0 write at shutdown then hangs. Enable
> the clock from the firmware node, if any, while the driver is bound.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>




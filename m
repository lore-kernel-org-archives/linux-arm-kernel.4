Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61120606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2ts05DH;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SK2I263K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zqk9kk7GxC/6Un9vIWzYphggGUUbq0kicmBZEWX5t2o=; b=t2ts05DHyRlFmyn45/DSKAdS0O
	vQDJK1gknc+P2Wp28xAjT9UM/XZIrP601x+tyVUCkZk4827oNbez3X8CLDOKa0MaQOfAepjDsb4s1
	6UGfTmZsd3K2QB0iSMDb3tuVyv4zPCIF2ad7tiBHnCMudhKqrOxYuqVFwnWr4A0CopDP9qb5x63tt
	2NNypthD/dcMTQlqggtbKc1Hzu+ZMiXOVdVaulyi4mvTO3Rf1yfK92Yy/kyNkEW37hrqN1tajCgkQ
	hQYcL3wbU03MzCgKpFMKHiJ03Ab+quTIJq0Nso3rHX/lpi9VlaAKWqr2lANngPVKfLCFCiJoRyUtt
	paCvWfCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUbB-0000000526i-33a6;
	Mon, 07 Dec 2026 09:01:29 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUb8-0000000525Q-2eyl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:01:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D9E0E1A19B6;
	Mon,  7 Dec 2026 09:01:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A7C53602E2;
	Mon,  7 Dec 2026 09:01:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 202C811EA1531;
	Mon, 07 Dec 2026 10:01:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796634080; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zqk9kk7GxC/6Un9vIWzYphggGUUbq0kicmBZEWX5t2o=;
	b=SK2I263KwsymMIAABInP+Aa3uVCshggTCAsKHJiVIBShvkC18M1ki4DaVSNMjZAxGTsIo8
	w+/vOrw02hefotw1hEqJhEKE/yf8FiTV62JWnmJizi5jfN3JE5gXwYGd3ytTHFtWiAHZWy
	aIBL1A+L6UdokrdEysokgYNmD1AVARc+FiX5wN7S+QKM6oTAalwU00G6VGQgFlezDZB1J4
	VNBL0PhxkRQCTIM9iYUF5F/OfEoqn5V49FVJ8CtxzBV75tMZAoextE7QWb+3Rz5Sw8I/Hm
	UsS3QIvF6hjFTylnUiMixVSKF9PYRVZUxrwuFoDKdQnSmMC2jkc2++43Q5ZN1w==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Swapnil Kashinath Jakhade <sjakhade@cadence.com>,
 Milind Parab <mparab@cadence.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register address
Date: Mon, 07 Dec 2026 10:01:08 +0100
Message-ID: <1Gxpa8K2QaG14Y43brM5XQ@bootlin.com>
In-Reply-To: <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
 <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_010126_812837_DBA523C6 
X-CRM114-Status: GOOD (  23.45  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 4, 2026 at 3:00=E2=80=AFPM, Benjamin Robin wrote:
> On Friday, December 4, 2026 at 12:50=E2=80=AFPM, Swapnil Kashinath Jakhad=
e wrote:
> > > From: Dmitry Guzman <Dmitry.Guzman@mobileye.com>
> > >=20
> > > The address of register `RX_DIAG_NQST_CTRL` is defined as 0x01E5.
> > > According to the datasheet, the correct address is 0x01E6.
> > >=20
> > > Fix the register address value by replacing `0x01E5` with `0x01E6`.
> > >=20
> >=20
> > Could you please clarify which datasheet is being referenced here? The =
earlier register
> > offset is correct (as per cdn_sd0801_t16ffc_pmaspec_r130_v0.24.pdf) for=
 the Torrent (SD0801)
> > PHY implemented on the T16FFC process node.
> > Register offsets may differ slightly across implementations based on di=
fferent process nodes,
> > so, this may need a proper handling.
>=20
> I have the following versions, provided by Mobileye:
>  - cdn_sd0801_t5g_intgrguide_r130_v2.9.pdf (IP Rev: R130 - Doc Rev: V0.11,
>    June 01, 2023)
>  - cdn_sd0801_t5g_pmaspec_r130_v0.14.pdf
>=20
> I have not checked, yet, with Dmitry Guzman why this fix was made;
> I'm going to ask him.

After verification with Mobileye, the Torrent PHY integrated in their SoC
is an SD0801, TSMC-5, rev 100 (verified by reading the identification
registers).

In their SoC, both `block_offset` and `reg_offset` are equal to 1.

The value 0x0b98 is read at offset 0x103cc with this version of the
Torrent PHY, which means that the correct address for `RX_DIAG_NQST_CTRL`
is 0x01E6 for their SoC.

Do you know when the register layout changed for at least these
registers: `RX_DIAG_DFE_AMP_TUNE_4`, `RX_DIAG_REE_DAC_CTRL`, and
`RX_DIAG_NQST_CTRL`?

In other words, what is the correct logic to follow for these
three register addresses?

Could you also confirm that the register address of
`RX_DIAG_SIGDET_TUNE` has not changed?

> Right after receiving your email, I checked on the J784S4XEVM
> (TSMC-16, rev 130). The address 0x050783CA (register offset 0x01E5)
> returns 0x0B98, which is the default value of RX_DIAG_NQST_CTRL.
>=20
> So it looks like the previous address for RX_DIAG_NQST_CTRL was right
> I will drop that patch (at least in its current form) in v3.
>=20
> I tried to check the default values of the surrounding registers,
> but most of the expected values do not match. Was the
> RX_DIAG_DFE_AMP_TUNE_4 register dropped?
>=20
> Do you know whether a more recent version of the user guide can be shared?
> I will ask Mobileye (again), but they previously said that it is the late=
st
> version they have for integrating the Torrent PHY in their SoC.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com





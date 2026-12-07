Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4452E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NGSd75fM;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J5I+A7jG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VGn1CuMXezbQJ15rrd7IpSKnM9KUbKLPEv0btcC2oAc=; b=NGSd75fMkXgWY+DtvKtDW7DV1R
	rPj5Yk7CK77CRaWSLU2GLw8Axi01v3lDFrXapqHWOH4FehFFyzji5OmZnRKe1/atG3Ohwiv1vrI3N
	3hJ2zjOZadgo1N9N3qSbC9OcLuRrrzYMQYjCTAzqwIFY1ENGFavstAkHbCoyV4269YQ0HpUi66OKh
	qxoU77BBaPIXLefyr7LpH+EASZC1XcILyM/qHKYSjIYEepbltsIvMdu7BaGHokcLyV6AN9+l0Pzjs
	CBsp81V7u9CBF+X/WrfXN5wWAP66YAt1aRQ8D1KxY+2IFaguxQwf79Yz21XDKmWKru1WSwuBniX62
	Ia7oiCTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZgP-00000005yNa-0tkH;
	Mon, 07 Dec 2026 14:27:13 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZgM-00000005yLJ-1s9W
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:27:12 +0000
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E8FCF20179C;
	Mon, 07 Dec 2026 15:27:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VGn1CuMXezbQJ15rrd7IpSKnM9KUbKLPEv0btcC2oAc=;
	b=J5I+A7jG7gz7e/EyQ07TfdWzzo1O61hyWDiuVD7crk0h9T2ap+tfubq3Fw7SAd2wf1k01v
	r0rxIO1y3Ksta4jOkJwozY7mftG3gCi/mKKkNJoAoYjh2agIEO837Bb/OqIuVSMnYTNRGA
	H1U4Uy3i2JXth7qvMMmQi43Sqk27I54VZOW44o0TyZzG87bBywFy9M58h6hjotyLdeQx8j
	cJe6CWZfcyWx0mRXpOjHSnXyz1qdUwwixTRFvLA9HuiSRa+EHaaftk1fsLQnp4Cct34kFj
	IqIDJhgX3oNoOXfeqB+jxaY0ZdifAt+X6hIzL8K8nRrFs1/M0YkOzwCKtu54Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VGn1CuMXezbQJ15rrd7IpSKnM9KUbKLPEv0btcC2oAc=;
	b=gU7feoB410s3K0wRQV++iPcM3gBww1ovpPjAl8ON2Ty4+obGerBMcgrUNqb5Wznm/0jiyJ
	A4f1VWUqZv+0nfVkgQrn7DtQSRQVhhRIv+QwG8JeYt0572pcS8oRpJwJ4EWbtD/bUDKHuV
	SiPNf2n+MD8ZPfjYCnf4p/89U4Wnc94QFKBxUoRBZUPSgYDG7oM2kNdnvdRqTccY7KvXuI
	zSVwAfppisfUXNbvgMDNucBAOONz8fHETJeWLeRehE0DJFjBlAj3X1JfLRgXEdRjy83XvQ
	pC+ZxaC2C0+t/Q8yKbF+YTufu4IhC8Flkts5+uWcoo/V4wxaTZ2hPSgM0b2PCA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796653621; a=rsa-sha256;
	cv=none;
	b=FcTAP6mNS93g0elFgtvTZc08LAFIzE27FpN2EdKeGnH5oo/a5WWSV2CKcmimAeYuUTE4ee
	URxU3ttAzBVzQgRfxkXyGTp2PN5H197505MRzMd85/3ktfRtFhFVJyxvznPh77/t6MHnbG
	4mrxNHLrB0aTmDpvM4QcZdhNAe7v6JXF3W49OjGisGFRAnGmtY2DrZM7lvJGNV4M0BXrPB
	2xyg/RsrZfPZKAjzCLTUOSjOrY8k9BoKbUtRrPDvjSLedqEsKYCUvlfSvMH8PQpmIJcmmj
	jN2QkpMMn49dORVmboSIflejaHLFmejmCIwJkiCB0/ntme4Qj7ySOMXBObiaYA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id D8CF638053E; Mon, 07 Dec 2026 15:27:01 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
Subject: [PATCH 0/2] ARM: dts: imx6qdl-icore: minor improvements
Date: Mon, 07 Dec 2026 15:26:50 +0100
Message-Id: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACrCFmsC/x3MTQqAIBBA4avErBvQIVS6SrQInWqgX40IpLsnL
 b/FexkSR+EEbZUh8i1J9q1A1xX4edgmRgnFQIqMJmUxXAllfcwZFhS/R0Y3EFujbaPIQemOyKM
 8/7Pr3/cDYDCOPmMAAAA=
X-Change-ID: 20261207-dts-imx6qdl-icore-8a2e76174028
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 Roland Hieber <rhi@pengutronix.de>, Ahmad Fatoum <a.fatoum@pengutronix.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653621; l=882;
 i=rhi@pengutronix.de; s=20261207; h=from:subject:message-id;
 bh=vbTieJS3ojgNmW3eIUDsrOZEx91Y7yGz9hMm7+eQBtQ=;
 b=SktVDU1AcNi9Y+ixmdouRtpS86pME6t0QWa9k9AN0foSnNvnsmV26TXWU2lvaER6MjV8qdrj+
 h72wGr3zTVGBzFcT8HWqtYrmyp4p0Jw6A168yeJoR3JOWfrXRhxMb+x
X-Developer-Key: i=rhi@pengutronix.de; a=ed25519;
 pk=7hK3a66eGgF/KjGBASxtPv9fpQNKixAzvo4r/A2f64A=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_062710_906520_F439DF70 
X-CRM114-Status: GOOD (  10.67  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two minor improvements for the Engicam i.Core MX6 SoM device tree that I
noticed while getting it running on a recent kernel.

Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
Roland Hieber (2):
      ARM: dts: imx6qdl-icore: fix 'clocks' / 'clock-names' mismatch
      ARM: dts: imx6qdl-icore: support SoMs with < 2 GiB of RAM

 arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-dts-imx6qdl-icore-8a2e76174028

Best regards,
-- 
Roland Hieber, Pengutronix e.K.          | rhi@pengutronix.de          |
Steuerwalder Str. 21                     | https://www.pengutronix.de/ |
31137 Hildesheim, Germany                | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686         | Fax:   +49-5121-206917-5555 |



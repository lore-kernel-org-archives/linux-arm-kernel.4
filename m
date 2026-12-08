Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BDF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uPCW7/Ft;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CQI2bIZq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WR2ylRBYhwth8LAPdW0gx0H+PtUq8Ah2n8TQQ0DshM8=; b=uPCW7/FtPAW2aetLd0Y9SZ7+7F
	B7JbVKmlfJEHAepDnV/tOj4l0uY46NgEvBbJejq4dfou6rt/0T9TcM8YA6B3KfJh/FcISC/9s7HN/
	gS0of17DWzyCkafyv2PDEJZ9vGk5anGEoQcnKceMWgUKmG64Uj23cjKQMzpORHag7FuoEoY9QAaX6
	vntpTSdfAEH+AOt0Xk5/BqmQ1EyyIJwrPsT6N8evDk025NaN7xj6gRmdlAYRexmEMBallrmQTvYPB
	Li+qf1Jv00WLe7E0afVM7fw8v6IsddXZxiZBH3YgulxtMq8S8JpbJeI24gJIxfI4Qx6wl5bn9ZtLh
	joRhIRpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLR-000000095eA-3prz;
	Tue, 08 Dec 2026 13:35:01 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLO-000000095bb-3k10
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:35:00 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 82AB12008E8;
	Tue, 08 Dec 2026 14:34:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WR2ylRBYhwth8LAPdW0gx0H+PtUq8Ah2n8TQQ0DshM8=;
	b=CQI2bIZqAezcRtRYlQVTVa38doCYs0Y5NIfbsw7PAt/Tp8JhAw35H5+XupXOqKb4G8+rMS
	v8tNsYgvOi3UIDMhj1fSULpcuolR/ji40tsgeUFbrAgji84iNGbBqPEV8PqlWff4naOrhZ
	zNt3os4KDgRVIXkdml7p1hZzItCHE4eSYYt9S9WtAiyHvzkw5b7AJVM5WKmUA4tpKbXPcZ
	NOKvZ8q7cvBSjygrYJZycGq1vHG1TLlfM6zBNms8/3Pfsn+TqoaZ9ygJ9NayWnYp9wKqQH
	lkgXbD7/LWfDuN1+QasZVf9qUgAcGwRQN+rVe+iORWvhRch8vtUlolpco6bbQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WR2ylRBYhwth8LAPdW0gx0H+PtUq8Ah2n8TQQ0DshM8=;
	b=SYIjHgt3u6lQnfXnULn3nS5TlPXu/QNnpyJfD9A2tHVueqym21A9ueco+lgIp/R4SQ0Pr8
	efLfGv4wMz2JG4SWgjd/KDZf7exCQ1qbQ4KxCHe9XwORZKG2DoNLjggpj/sTL5GaiRpfXV
	99yEaMEbnEpoo9C9jiBjg/m4j4tHajljtyBy9cm4wMDA5Uc3v15TAM8iBxDR3fNNO0BDK7
	QtkiXmzJwaiEksIPwmvxw5e+mkLaKk07kKS9kRQk35xI6as9cDC/hJnY0B7+9/MgcWaqDk
	EJBI7o76YjPPnRlwrl/MBAIZkIGx10pupg/KVl17SNPnN4VLR1/KsFIrhoEb5Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736895; a=rsa-sha256;
	cv=none;
	b=J/bU22lTRX+dB5FKziux7sGli4mPW2qFa4thwRDFNh0LiGkQsyX2SMJ00ywYp4hnANGvSk
	QfPGySIGU8JxeEsiIaNsJtXVQJpD74ujp871L2PZ5OBq1+tMdpq5iU+wndyUCPCeIb0C7+
	FU+2FTIYY8Q+U1SKMDoqbEmPi40aLQo5nPWGjKxJymvdJBaXCclI47pLSZqq3WS/8pFVcy
	GTfonl1/k+QEnw8z5AvkEw8cS1TYzKETqvtXcI3f0r79BKyqf8Ijaz8NR69oIwFMTKyNF7
	C10VeTR4kQKQMxFSArLajkrVQjJ/uSHhDCigkXgbqqMLlq/Sqx6dWPs+XpwQSg==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLL-003QPd-1Q;
	Tue, 08 Dec 2026 14:34:55 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Subject: [PATCH v3 0/3] arm64: dts: freescale: Fix i.MX93 FRDM hardware
 descriptions
Date: Tue, 08 Dec 2026 14:34:37 +0100
Message-Id: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQQ6CMBAF0KuQrq1pixRw5T2MC+hMoSYU0gLBE
 O5uiy5MZPkz899fiUdn0JNrshKHs/GmtyGkp4SotrINUgMhE8GE5JwzarqlTKl20FFtFvQ0k7q
 ADDVTUpJQGxzuh9C6Pz7ZT/UT1Rid+NEaP/butW/OPP59eXHAz5wymhcAKEQVtvA2oG2m0fXWL
 GdAEjdm8aukB4oICkCZq1yr6lLzP2XbtjcrxQDgDQEAAA==
X-Change-ID: 20261110-imx93-frdm-fixes-56f8d5ef0c66
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053459_091423_3DAA6D3B 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes and completes several hardware descriptions for the
NXP FRDM-i.MX93 board and the common i.MX91/i.MX93 device tree.

The changes enable the PMIC's I2C level shifter, describe the USB2 VBUS
supply, and restrict USDHC3 probing to SDIO devices.

The changes have been tested on an NXP FRDM-i.MX93 board.

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
Changes in v3:
- Add Fixes: tag to the commit enabling I2C level shifter.
- Drop the patch describing PCAL6524 supply as fixed regulator.
- Drop the patch adding the EL2 virtual timer interrupt in favor of
  https://lore.kernel.org/all/20260523140242.586031-10-maz@kernel.org/
- Link to v2: https://patch.msgid.link/20261123-imx93-frdm-fixes-v2-0-dd97c7fca4b1@pengutronix.de

Changes in v2:
- Keep USDHC3 at 4-bit bus width and restrict probing to SDIO.
- Move the I2C level shifter configuration to the common DTSI.
- Address review feedback.
- Link to v1: https://patch.msgid.link/20261120-imx93-frdm-fixes-v1-0-78dde22a56fe@pengutronix.de

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Frank Li <Frank.Li@nxp.com>
To: Sascha Hauer <s.hauer@pengutronix.de>
To: Pengutronix Kernel Team <kernel@pengutronix.de>
To: Fabio Estevam <festevam@gmail.com>
To: Shawn Guo <shawnguo@kernel.org>
To: Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

---
Freimut Diener (3):
      arm64: dts: freescale: imx93-11x11-frdm-common: Enable I2C level shifter
      arm64: dts: freescale: imx93-11x11-frdm: restrict USDHC3 to SDIO
      arm64: dts: freescale: imx93-11x11-frdm-common: Describe USB2 VBUS supply

 arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 13 +++++++++++++
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts         |  2 ++
 2 files changed, 15 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261110-imx93-frdm-fixes-56f8d5ef0c66

Best regards,
--  
Freimut Diener <f.diener@pengutronix.de>



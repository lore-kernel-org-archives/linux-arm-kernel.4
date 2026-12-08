Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24971606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xgsILoVM;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TqFqB2ey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t6XMgxwOYLVvoDxxNvSq0zNpxhPrIZJsGfYUjrYAMLY=; b=xgsILoVMV+Y3RS
	SjI1o/QN9+GsTvPkPb2oGdbn63/nAtAnkjjcq0kun2ddlFLWYyqMYhtmwv35lX257rkJJ4A8LEh6n
	BNrTMnCdaHB7jcRvNJ4suU9EE4gI2W7IVms9P7qL5GsbEKdqLqeoqFyCbbUfZbmYgSzkYCf6+SVii
	TguMHFikJBO5rrSA6npPq8pkZmms0z74k7OW37yQcFg8LakZZkDzhCGtstfnTSIgIHvwrxTOvjK/Q
	L84jQB+FLFOFgoPMj23qSI35MIBLyfJCwWXfU/gOHGaYzQuVfciV3B7/59Etg0ppBH0pHi+KHyP3c
	STe438mRxsuwJzhH8g8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLR-000000095do-3CoU;
	Tue, 08 Dec 2026 13:35:01 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLP-000000095be-0UZF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:35:00 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2ACB4205C6D;
	Tue, 08 Dec 2026 14:34:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6XMgxwOYLVvoDxxNvSq0zNpxhPrIZJsGfYUjrYAMLY=;
	b=TqFqB2eyTWzKXaobjnje7ZxgTDz7nrOjMLLTH00edQJXfUQkt48FjNZXKhsc9966S+XfJe
	tyOP6UsgWSJJIm7PAzImRp20cFe5wOVgQcxTQbQHsVdTEG9bMbeyD8uMjmjA0W/JI+0ExL
	cR+QAWZYMVFGLn3eZOXAZxoOr7Nj/dJpCWWktsV7FW4ufkwcIKK06pXpJ9vADnsXTuZw0h
	wfhibze7W7YI/XSMDhf3cMCySXiVH70wwdJU+nzFWfGXUrSlsbl/zk0Pl0aw8GBov/NZcx
	MExpYJYaXjPcHwnGvtIb67Lfc78l5dYWONwFvNoiWg3xHKWPEIRyUVA8/epSrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6XMgxwOYLVvoDxxNvSq0zNpxhPrIZJsGfYUjrYAMLY=;
	b=XUVQX2EnEnc6827FV3IrOr3MpIL5iRQ+cmDGvR7vwgz8Jht10NiIAWq01lGCE4Y6Hv7bwe
	VErdhWymXaSNB0ZHY7a+ckbdX4VbQlLkky5DQQsJ0lir9FR+4aKeiwBn37fHOkNtEQhmjC
	0qUT040iXw+MAcxmOiQaQSin/CF4PVz9WFeoKuD4wri0/Tx/CxIkfjKWykLKVup7tYi27a
	4uRiIXcDmuVZfYQuFJfx8jno0CzVLIHYddFDom9ahTjwxMXaUnz2M/D+B2jq8NcCnNDtvN
	buTfnSnoM5N6qU3xTW0M/I7ka0Xx3SZGs2DPlT8zdGGMkmI/BixWLWROgQiuUQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736896; a=rsa-sha256;
	cv=none;
	b=dO5uOmFsP6TSTCCxMohziTYPCiUv67rrXOvXgeFaHqF56nSVdt+PCT9XEq7QMzL4h0pnHn
	5sOS4FcdHKj5W3627Kjlt/sSi9Dy5knPlEm+V+GHbE3jG/0ZK/89zZM7gvDhBjoaeiFkNv
	IOYBWQ9JdyAYyKItKEDKqBOxpw1VJnCz2wKApbqw/o8DvQF6AHo2F0g8+zshPp/C4U+nlY
	l7DTvpE7vKph2T/eaPijWd0N//HcM92971pilEq98rOrKsD7lf/uXBUOt7W/tcXxGmuJk0
	gsBgQuEvM5gVSeC/oKMsyS6bZC7Y17T/qz2JMpenFdhdw/4W84trLZw5dfuQwQ==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLM-003QPd-0H;
	Tue, 08 Dec 2026 14:34:56 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 08 Dec 2026 14:34:39 +0100
Subject: [PATCH v3 2/3] arm64: dts: freescale: imx93-11x11-frdm: restrict
 USDHC3 to SDIO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-imx93-frdm-fixes-v3-2-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053459_311509_A2D0FD69 
X-CRM114-Status: UNSURE (   9.28  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USDHC3 is connected to the onboard Wi-Fi module by default and can
alternatively be routed to the M.2 Key E connector. Both interfaces
provide a 4-bit SDIO connection.

Add no-sd and no-mmc to skip unnecessary card detection and avoid
the HS400 warning from mmc_validate_host_caps():

     sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts
index 6e8351d120160..40997115e4a26 100644
--- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts
+++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts
@@ -73,6 +73,8 @@ &usdhc3 {
 	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc3_pwrseq>;
 	non-removable;
+	no-mmc;
+	no-sd;
 	pinctrl-0 = <&pinctrl_usdhc3>;
 	pinctrl-1 = <&pinctrl_usdhc3_100mhz>;
 	pinctrl-2 = <&pinctrl_usdhc3_200mhz>;

-- 
2.56.1



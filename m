Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D7A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XMz+L4/r;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TQXnDFtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EQR+mbtAFemTXksZjoYFTghh0YzbQ+4VtTB7CiwURZk=; b=XMz+L4/rguV9nb
	BdDvdvS1NLI4ZL/BQGXF+MImeLAe9yDrafaPV7hULDfaRWtWtseJcKCotpUeC0/U/xddNx5EVC9dh
	d02aaC+vEAvpSOtaUVtIW2Vs7rffDoUNVoB4Oj/pl4045c49p8x40BT1uqVidWRESl2aOCBS8Gzao
	fntYhvHDyiavJSqnbmjZDortQ0TKduK92YBRQeXZoKG7puonaYwlgk+3KfO9QE5Wy/BH+EnxM4Dm8
	sKcgXxz4WB1SrlzV96e+9GJv6FT1UBuHDN+y+6eSU7qicdVgP3we6F478ZBkV51JbZD75n4TxVQpV
	AodLXNDCtj/DqyfVmdGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLc-000000095hl-18DQ;
	Tue, 08 Dec 2026 13:35:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavLP-000000095bc-0WPx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:35:01 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C04AB201862;
	Tue, 08 Dec 2026 14:34:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQR+mbtAFemTXksZjoYFTghh0YzbQ+4VtTB7CiwURZk=;
	b=TQXnDFtkMNlJnkTzG7M6dcVOiMmCM7hCjVpXWHbYkNNZuTjx3+18CT+wwrSyje2TUeTDdk
	CBX65KWYLuBHchLYlDS9cI+juO6tezEQERWVpRtqyZaTCxNxUA5a3spLyyYtBs9hfu385P
	QWs3YLFuMWdCi9eoRM9kMmE62tlXmBJKAh54eYisFQ8NhGENjk55Obvl+ArdYzc9JmhP0m
	X5eQtp9XmI5qCQQx2rduPx5I4hAwGWowi/QZ91t3IAFNC/447dLcR9b8M8EOBYJhNRyf+o
	UCBHYmNxC0Jto9xwrP/MCO7gzn3pk0Wkv7WPH2MqxuaixnSj3lT/d+puMpeMTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQR+mbtAFemTXksZjoYFTghh0YzbQ+4VtTB7CiwURZk=;
	b=YuwfaZFbo0RHV0qL6/Hz2N6PLLqSYWPwblzP605xQgETAygndaeXwzQJbBnJwAc163sMIj
	ry2xUXUJqHWFc8Y01f29Hip6cxEuBauud8WVM0/0pRpmmRKb1hyaurMM+V8QNfHAHcnizN
	S7xZJlEzsTSJRrYb7UevCxt//lmPCqPYFVT9p+A08HdNLbYSygC4/fetvbRHwpDk7RYZSE
	60Er4NycBNH1TPUwH/t4qGSVVOGnz2UZ9kVAc+UhTLNCE33DDQDjqbicM4cUZlsNxLfG2W
	1PRYQS5OyNm8DNESbv2FRl3q1TRBOlZ0V2iMP7FF0hWR/P2siClhmpb3dyp1xw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736895; a=rsa-sha256;
	cv=none;
	b=MQ7w/0ehlnLMvxlDmHNcSS/0g0ojj4XtkJbDafUVlNLcFqUay4tzYMNSn6xC6JNi3vu9O7
	6Rn7dE328smDklRcZtxs6KysNB3zzgRH14auHE6TXeL2RPirz6lNjAGFD8k/YOgiuK1VUf
	fSwtxYD5/D3Ezcm4Se0bf3YTZx6ZyO16vbkPoGh17Pt90ThkgbqBrgZPWw7M/UjkR9giCw
	6WhLnP75smCmUariCUwfN3D+witz4MvZuNjOYF8Fco2sRhAcifZOK7MuGr6Gy+Ue54uiCO
	0w66sMYImmKW/pVRPW9jj/pP49N9xmmypOuLZSc17IM9St+78cTFFDS9wftrQA==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLL-003QPd-2B;
	Tue, 08 Dec 2026 14:34:55 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 08 Dec 2026 14:34:38 +0100
Subject: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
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
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053459_328678_CF85CCD4 
X-CRM114-Status: UNSURE (   8.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without the PMIC's I2C level translator enabled, probing the GPIO
expander fails with input/output error:

       pca953x 0-0020: failed writing register: -5
       pca953x 0-0020: probe with driver pca953x failed with error -5

So enable it.

The GPIO expander is connected to the level shifted I2C output of the PMIC.

Fixes: 1a7d97c2d386 ("arm64: dts: imx93-11x11-frdm: enable additional devices")
Suggested-by: Marco Felsch <m.felsch@pengutronix.de>
Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
index 33ed26aafde88..b3dfe516b1d55 100644
--- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
@@ -216,6 +216,7 @@ pmic@25 {
 		reg = <0x25>;
 		interrupt-parent = <&pcal6524>;
 		interrupts = <11 IRQ_TYPE_EDGE_FALLING>;
+		nxp,i2c-lt-enable;
 
 		regulators {
 

-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6621D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OojSUr23;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FTWYsRz1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hhPyq7cKij43reQiHPexqZvsbxyk9EWrhYXVNF0yXN0=; b=OojSUr231fLCz6
	+kXKL6aP/2q9/ubED4Ww42ZF8JvNzOfG986aC+ZEpQmKRfK8jTTQTzGa21ZRuj+rqdKLMpR3Q96WT
	Xz8ObqSKFI9uMVKaLCJIf/qyT+C7C9qIkRDM9zLZ7aqTdJXE6zEUMQMrofnqPysPsfApIhkiomzvk
	GxUlX67rJGOz8VkYEvnH3PkuS2ZntYiQw7iXCIOFFQQvXKaLdf6woGXBYdEjJOOTCvN7l9uuYkPHg
	PJhQTNEaiHpTO7Rk9BS6DMIUd+hGR5nUmYVIoQ9jMEXeW4cmCPi6tKoATnE/T5nRob8YVojLAGMhp
	seq5dXJH1rzjsDV8abYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZgU-00000005yQ0-1nS9;
	Mon, 07 Dec 2026 14:27:18 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZgM-00000005yLe-1jN0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:27:13 +0000
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0E917201A8C;
	Mon, 07 Dec 2026 15:27:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hhPyq7cKij43reQiHPexqZvsbxyk9EWrhYXVNF0yXN0=;
	b=FTWYsRz1JkD1u/1vKbiUrLnwmoMnIwrpTkxt9Do3iicjtMIE90XddkUhtQp4ctZnHNpwj4
	vuZDb4z/5KvkkkCmt62ycgtf78S6e89e/EkFTgbemrYHSvehN6b1OuL3oG4b3KpPHamE3c
	tJCMV8w+L9ShX3U8Hsbkskyg7f5AQwD0C+SLSF4H1M3c5qpJ/E857lfEeWUvu2cdhj2yf9
	IWzVnV6Rvcr2o7AMC1OHphoWy7IWkQ7LubXhDJPF3cwwG9+h1B0GgVD4/V5gUsVmumYAGZ
	TjFBpH2q3gdm298MHodQQF6CRzg/IXCD5Y9og8MhLzL1z75+PgfZF5YNIH5yuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hhPyq7cKij43reQiHPexqZvsbxyk9EWrhYXVNF0yXN0=;
	b=RnCv/hLwpzHuq0adYgykSixYTe+fDtBgWYrNwxhmbBV3IKnczkDBL/EImemiYAHcUJBaR8
	N/otCax77q/9Yy8xg5TnRSo2ahMB1ww8QdtWJ8/cn16DXYpLoqqVpNkGlgYNqm8Sc3kzjl
	eYM8tCn2vKNLBacarAqoFNIXMIBMT5MDK4SvrNaSuTTW0lg9v+H/UO6duwTNjoDE0QR9NS
	VXit2tIUgtxAVXJbNu7cBYFw3jcnCW8Ncp5NnxieU7IB6jDe72yp1tUey8gm1+kGpldyrp
	3Fx2dkFErbWrsNWMeBO6DhPwroNHtR4ZJZFqniSjbuB4AoKxAg7AlrD+CZJwGg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796653622; a=rsa-sha256;
	cv=none;
	b=dyjG/IO8YtCDSO+mPveY3z9tdUZmHthVZ21/vquB0USRulL/FvMNoyISY+9KXlb+bEIyMp
	L0NGwEZOoqMv1I3wnUjM40EzR6KY0lCRg8Xky1eF3WjtL36QwKaZ2bhjdIflKNdV5OuZuz
	8RF0eRGoh2t+Uy0+MSW4Z/lBOyfmZAesHQ/9kVGR3zxEW83RlIOdeEQeQc1fvyMJ9kYrZo
	vXE88QguXocOs8g1x9VYoLqn5c/0H9GgivccjT0wGcEAqcFIiXAlU9x0+X8jGRkASBZS/B
	o0Rj7sqjaWCkL0rsxkErsVZTJbEs20YIO67NRBJ5dTQ+2ysF9cwHmDRjbHIewQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id DC89A38116B; Mon, 07 Dec 2026 15:27:01 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
Date: Mon, 07 Dec 2026 15:26:52 +0100
Subject: [PATCH 2/2] ARM: dts: imx6qdl-icore: support SoMs with < 2 GiB of
 RAM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-dts-imx6qdl-icore-v1-2-60c8aebe9891@pengutronix.de>
References: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
In-Reply-To: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653621; l=1055;
 i=rhi@pengutronix.de; s=20261207; h=from:subject:message-id;
 bh=r2n8IrWfIdVGRhl8N/OI/wcjlMMp25CtGdxgo+O0bZI=;
 b=0DBDlTEdphzEjgdsc0EVrWk7uxDvfzsh+X9ErJP9E5XK4IBcbBeVdQzK19hd9eVIOP5LVmn6I
 f6WGptyvOxhDJyVY1+RR6qtnIcL9iJKHbb3m5aJjVm440fp7zKtJQXU
X-Developer-Key: i=rhi@pengutronix.de; a=ed25519;
 pk=7hK3a66eGgF/KjGBASxtPv9fpQNKixAzvo4r/A2f64A=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_062710_933254_C1FB0E97 
X-CRM114-Status: GOOD (  13.57  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Engicam i.Core MX6 SoMs are available with 256 MiB up to 2 GiB of RAM.
Set the size of the memory node to the safe minimum value for successful
boot. The actual size of available memory can be detected and fixed up
by the boot loader, but configuring a larger size than available will
probably lead to issues due to memory aliasing.

Suggested-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
index 104b4c897c53a0af02bf733605001d883f7fe9cc..6234ed9786935d4ceb0e98f02b5c90dff9aa73e9 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
@@ -11,7 +11,7 @@
 / {
 	memory@10000000 {
 		device_type = "memory";
-		reg = <0x10000000 0x80000000>;
+		reg = <0x10000000 0x10000000>; /* 256 MiB */
 	};
 
 	chosen {

-- 
2.47.3



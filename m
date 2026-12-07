Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DCC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dimr11yX;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TNHZGn8m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zADd993ZtLs5SWJIrmYTX9JZxqUP4E4lQPh3FafUWIY=; b=dimr11yXENfvHW
	4OrmRMFUAt+2cqrtPCm6WIBELWUkM+/t3h8D/QcPXUXLjwklFMMFwsiNtyBn3N8qYNPsASnKdnSc2
	Ipp3aRxAMfZP0KzgGGHE8YCLPKVcMHquuvevW7GGQhY4yl5ASSJUfOCs/jNsYVdo/CY2uuuhrNMru
	ypZciLQWX7JWcaGXWDJgvJueiAAnvhJAax/RUVHeHkyjT5C/1awoxkBs7Oo9pryGkhOXz0qkbhFtp
	KRKAolyK2VTs+3elkwNfaH9JmwHUnHqn3a8j3n93nDwPGvat9ZT50bSeaRF+FF0SCf4SGS6ZK6Nba
	mkXdGQ+fW3mCghjH824w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZgP-00000005yNW-0WyL;
	Mon, 07 Dec 2026 14:27:13 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZgM-00000005yLN-1tNH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:27:12 +0000
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EB91F2017DC;
	Mon, 07 Dec 2026 15:27:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zADd993ZtLs5SWJIrmYTX9JZxqUP4E4lQPh3FafUWIY=;
	b=TNHZGn8mEl+G8TuEhxj99js/ZGjr+FZchDs/jm5zCF/2cm5QhJCCSNNWo6ZsUYO4KHOAIB
	YlSw6fij2r7ejxt9p/GJsJNsjnuWbeUmxubOV7TsUdiGzG/0MdqP/vnNO0vZITjsuLO9Dq
	/R9Y3WIDmBv9IWqMbm3v5chDQ6y5Ao656ImkdT+HmJ8GLxvZoIFWu0Pcl0Fu7B6d4Qn91O
	WgSrhzqeILNiEYrt41Ew3U7vwdsSbCG2lO0dsTsGHHHQ9/XgQfoJWPnTvtwnUUTXeiX7Ne
	jzoGhjvIQCNmTdyiMMMDVNiFUK71XrHJYz89hD3hnuHUAngtxlxlxU3m6y+8hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zADd993ZtLs5SWJIrmYTX9JZxqUP4E4lQPh3FafUWIY=;
	b=NUGgBWb59K9hMQ+PRkj3Xg9RdOl76y4MOzWcqYxhr6rxuRe/MRPgzovz2m0PbXVc8XFM/6
	+xHk8e+LKUdSyYld9VAGncFDx4tWqgMiUKWzKIMGn7XsrbUt8IzCjjpBQJ2orTHRjIwMgI
	UE4a3f6dk7VJ4j0HV26SpkRtUsEW+LvBuY4qvtm5kNMJto4PjgT9py3hPmdMnpP7M61yMr
	bOU4maVUoppnYnJ6ubOc9O595MBxeWNF4+8ABSX1psiq7ngbDLUtzcR/QVP0GLM1LLWV4r
	mUspr+rZbPfVZ9YZaEhJVvSwayEW74197vrbrkt/KONlDg+1eSFXh7wcKnRH1g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796653621; a=rsa-sha256;
	cv=none;
	b=PEnZ7pCO/3UZdNjfdeEFYZOo6ZLbLx9xQyTFBc7fzi9kAXRKa+psS/BruUk2tVp7i7LpgR
	/+m1Y4DRZ2acHLmInbwZfjacZYzmGV5HJRKku8kxi/rIgQablcMo/d5ufB32z/mPHu+RUr
	d7tQ2B4JBU8yiYEcJbbP4+/uGyYlqy+UJPzfwjFols3fSM6rCISLBN9it/ZkEMocjS8sFz
	d8Qe/28QJDu5DDcS0I+2iJ3M1f5ehbG5hQfjwog2sEGHgwwyOq3p0NpCyE9CORrOiiEZ7P
	uYNtiAQO5pFMfVbRMan/fL6Mo/hVOrQd5g1r5zuKx1qdER/V0T1eNFsPoXTuaw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id DA74438002A; Mon, 07 Dec 2026 15:27:01 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
Date: Mon, 07 Dec 2026 15:26:51 +0100
Subject: [PATCH 1/2] ARM: dts: imx6qdl-icore: fix 'clocks' / 'clock-names'
 mismatch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-dts-imx6qdl-icore-v1-1-60c8aebe9891@pengutronix.de>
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
 Roland Hieber <rhi@pengutronix.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653621; l=1304;
 i=rhi@pengutronix.de; s=20261207; h=from:subject:message-id;
 bh=oNweBYRZJbjJDPXqSmrpuhV+d45kvSptn3Iq92y1wEQ=;
 b=n6SCmK3w6nE20hNTtvNtcmxT0HhYuyPqToX47j0kG/y6QCmjCn9TzSWpJ7+wa3+LNP8+4xQ2m
 TnOtJnWDI8+Dm4Njzb0UOAqBihnTtx7P8imsLJsnepAa94ZZeN68uzI
X-Developer-Key: i=rhi@pengutronix.de; a=ed25519;
 pk=7hK3a66eGgF/KjGBASxtPv9fpQNKixAzvo4r/A2f64A=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_062710_909418_E890F6FE 
X-CRM114-Status: GOOD (  11.79  )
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

Kernel commit f3e7dae323ab ("ARM: dts: imx6qdl: add enet_out clk
support") (merged in v5.10-rc1) added the 'ptp' clock as the third item
in imx6qdl.dtsi, and thereby moved the 'enet_clk_ref' to the fourth
item. Make sure that imx6qdl-icore.dtsi follows suit, using the
'enet-ref' clock as a suitable provider for 'ptp' like in imx6qdl.dtsi,
and therefore make sure that the number of 'clocks' items matches the
number of 'clock-names' items.

Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
index 9975b6ee433d1daf4ed24bf2b91f167fbaa398ff..104b4c897c53a0af02bf733605001d883f7fe9cc 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
@@ -150,7 +150,10 @@ &clks {
 &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
-	clocks = <&clks IMX6QDL_CLK_ENET>, <&clks IMX6QDL_CLK_ENET>, <&rmii_clk>;
+	clocks = <&clks IMX6QDL_CLK_ENET>,
+		<&clks IMX6QDL_CLK_ENET>,
+		<&clks IMX6QDL_CLK_ENET_REF>,
+		<&rmii_clk>;
 	phy-mode = "rmii";
 	phy-handle = <&eth_phy>;
 	status = "okay";

-- 
2.47.3



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8C0606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XJVnO2Ec;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RIbNG4dx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sKf2VODE2WsgYEdx7N9wBFqJbO23GUb99pMrUO3fuL4=; b=XJVnO2Ec0PV6e6FnUgtCNywwCe
	Gei82EVWK+deyQXHBps1U8033Q+9t4TbadJe7TgYsqRyOPsFkdkNciJ5FI/k2stdKLyIWiROdXaUY
	OTXgNad+OI4yhb5OKYey2hHJoQi/psOfO/oQTOKWCpM1H1w6vWiKTRhFzBr2VaBgOD7iGvNVa4Hzv
	1nNbBEkqRKRCbLZsc5NXPIc0+GVQkzBC6EN3kVY/ReBA5Lu/FjfthM5OCuuqqwYW7FGcDrjX2/6+O
	gMp1+B//kQt2MIT20s1mER4NKRr2uL47KX4AsYOwjNh/VGN/339z1zvcehVqBdt9MWWBAvTI2Scvt
	zeGBzcUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY13v-00000004cMm-0RaF;
	Mon, 30 Nov 2026 13:04:55 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY13I-00000004c56-1tZ8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:04:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sK
	f2VODE2WsgYEdx7N9wBFqJbO23GUb99pMrUO3fuL4=; b=RIbNG4dxwBwhgRLCKq
	ZyAlDlS/6pAZ8wSupZM92Q2L9TDSjYbdwEfyCpTDTfxiX/c3gzU8uqTBIXsu3q2Z
	HdIMKv29cEi5Tl2w+zd+uJVrRouKrqw34uL6bgjQFlM1A8gPRt7DsKoVp/z8zVWs
	63aWYO3gibbyRimdvGdMQdNfs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3_xs2dA1rAW5oLQ--.55436S2;
	Mon, 30 Nov 2026 21:03:51 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: abelvesa@kernel.org
Cc: peng.fan@nxp.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] clk: imx8ulp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:03:48 +0800
Message-ID: <20261130130348.78719-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3_xs2dA1rAW5oLQ--.55436S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4DJF4kGF4rJr1kCw4fAFb_yoWkArc_W3
	Wvqry7AanY9rZrCF1Dur1fZryFvan5urn7XFs093s3X347Z3Z7Krs09Fn5Xr17G3y8WFyD
	Xw4IkrWUCr13KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiveH7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hdIEWsNdDctigAA3i
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050419_294946_6B82DA4E 
X-CRM114-Status: UNSURE (   8.78  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk-imx8ulp-sim-lpav.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but CLK_IMX8ULP does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: fdc1dc7dd53b ("clk: imx: add driver for imx8ulp's sim lpav")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/clk/imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/Kconfig b/drivers/clk/imx/Kconfig
index b292e7c..c27e0cb 100644
--- a/drivers/clk/imx/Kconfig
+++ b/drivers/clk/imx/Kconfig
@@ -106,6 +106,7 @@ config CLK_IMX8ULP
 	depends on ARCH_MXC || COMPILE_TEST
 	select MXC_CLK
 	select AUXILIARY_BUS
+	select REGMAP_MMIO
 	help
 	    Build the driver for i.MX8ULP CCM Clock Driver
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244



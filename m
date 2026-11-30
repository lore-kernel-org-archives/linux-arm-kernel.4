Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FB7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UT1eQry3;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f5Gm/3a8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4v7jsDr8fTJd6IqJAh3hw6ztDeL1xrf3Xe7V5tDGYdI=; b=UT1eQry3Qk3GsJmYeZRmcEtQTt
	kA7vXkgnh37F96gDzf/lfOSGrEpvnhWF0ya71eLUec4gumXYYDYICKMXb4lsmtbNB/vSxRkD8aEFg
	w8ahgZoUJV40pSBqDZ5laBE8c9cdwa/H58T3e1moLhgEJj3v/ZD/8hYnInaCUzyMN0a3LMN3ODLVq
	BM9wgKLMmuLVmG2rbEEjnizGu2x7dC4HD0zzmBrEXS+5NbPo/mQTT52wYhFdnh/5UOmSunHm2XiI1
	2E4SRMknFI9Cs35kBjSN6vQTa9/nQgPNdtFRgUawkFMlyWTWAikl9CpLca8pG7C20Qkfs+22zfmQJ
	rbY/BgLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Hn-00000004gVY-0vwm;
	Mon, 30 Nov 2026 13:19:15 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Hk-00000004gUC-0pbm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:19:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4v
	7jsDr8fTJd6IqJAh3hw6ztDeL1xrf3Xe7V5tDGYdI=; b=f5Gm/3a8SgM48k/yzG
	vzaUM3i5PkkDIN0s5fdEz5lHwRy9lIZ5kA4vSB1r3P8dqF4/EH077ogBq3BwGVHt
	/yxVfqeoJOBZyVk9D5+ew6yRpk/sHaXYR+Q4/1fS5SR0nnArNM9SCkFR8iwsCpip
	iVRAv5OhTZ/TlmKoVW09cDnmU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33yTLdw1rjPNqLQ--.61437S2;
	Mon, 30 Nov 2026 21:19:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: p.zabel@pengutronix.de
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	hppiscas@163.com
Subject: [PATCH] reset: imx8mp-audiomix: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:19:06 +0800
Message-ID: <20261130131906.82444-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD33yTLdw1rjPNqLQ--.61437S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4DZFW8tFyDGrW8ZrWfuFg_yoWkuwb_Wa
	yvvr1xJa1qgr98CFnFqFs3ZrZYya98Wr1xJan5tas3uay7ZF1F9rs0gr1Fvw17Ga18XF98
	XwsYyFW29w17JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiv31JUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gwv92sNd8zPYgAA3K
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051912_633690_52CCF946 
X-CRM114-Status: UNSURE (   8.80  )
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

reset-imx8mp-audiomix.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but RESET_IMX8MP_AUDIOMIX does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 6d6818abec26 ("reset: imx8mp-audiomix: Switch to using regmap API")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/reset/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c69..1fe8bde 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -156,6 +156,7 @@ config RESET_IMX8MP_AUDIOMIX
 	depends on ARCH_MXC || COMPILE_TEST
 	select AUXILIARY_BUS
 	default CLK_IMX8MP
+	select REGMAP_MMIO
 	help
 	  This enables the reset controller driver for i.MX8MP AudioMix
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244



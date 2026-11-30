Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE50606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AUBmWq4f;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AlWA/CQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DRW1NwJi4+ZiS52AwgLUjcIbdjA3m2cBqmiOm+uwmLc=; b=AUBmWq4fXcqBA33N2sLLmPzqCO
	YPFTJPtQb3ht1IoipV/EBx6z8tsJA+VjvdiRDZJsVnP6BQVYmoqxXqjxIs75CAZO2jwuwtgcqOcxi
	gGLOirkDSsoVKngTZm3+97pj6OaqpVcSK+DRle2NhILIwL1qbockgsQpQGHblVbM5ysKhGnqafqVk
	q9hnLCJBftlELDJwoTnLJJ0Ll5LDCXhhIjk5xUZ4Hg7h5UuxvnOAGWv+oCzsmlEupAXLZPYUEBO/h
	EZEd+0CnMe6F+7Pf6BOPgKhfCr1VxUqUU9MyRDCacc31ERmOd6oUalRaKDo5DmrJ/NVPlvZD/EfLr
	6ffv9alQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17b-00000004dFL-1tJA;
	Mon, 30 Nov 2026 13:08:43 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17X-00000004dEB-0Hnm;
	Mon, 30 Nov 2026 13:08:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DR
	W1NwJi4+ZiS52AwgLUjcIbdjA3m2cBqmiOm+uwmLc=; b=AlWA/CQtbSPmQ0MJrm
	hN/oN9wvohjtJtpUil92ZARNE+d8GJ3BIpvTSln68YmhQTDGRqk2PujqR1mIW+o0
	6FXXMkyP9vn0vpK21ytuKZ8lPbCtxZrifYKUFC4Hu2A2prQgkksMr85am2JrqGSS
	Z//Lys+2LarqaGwzgsjjbcr48=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCna8skdQ1rW4FmLA--.43163S2;
	Mon, 30 Nov 2026 21:07:49 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:07:46 +0800
Message-ID: <20261130130746.79597-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wCna8skdQ1rW4FmLA--.43163S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Gr15ZrWftr1UXF45ArW8WFg_yoW8JrWrpF
	4Sg34UArn7t3yYy3Wjya47uFW5uwsFqrWjyr93Ww4Y9Fyq9FyUu3sFqayaqa4UAr4kJF43
	XFy8u3WYyFyDArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gWETWsNdSVZXAAA3R
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050840_813310_B1C28016 
X-CRM114-Status: UNSURE (   7.89  )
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

meson-mx-sdhc-mmc.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mmc/host/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
index 79bfc42..63e38bc 100644
--- a/drivers/mmc/host/Kconfig
+++ b/drivers/mmc/host/Kconfig
@@ -504,6 +504,7 @@ config MMC_MESON_MX_SDHC
 	depends on (ARM && ARCH_MESON) || COMPILE_TEST
 	depends on COMMON_CLK
 	depends on OF
+	select REGMAP_MMIO
 	help
 	  This selects support for the SDHC Host Controller on
 	  Amlogic Meson6, Meson8, Meson8b and Meson8m2 SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244



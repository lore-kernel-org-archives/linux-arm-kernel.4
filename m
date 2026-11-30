Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97B8606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHOfaXR8;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKcr59A8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wPlAWlobTgS5comk4lolmRLKbynt7gcCXpDbq4B5zss=; b=QHOfaXR8OlOTgaAzeSpQx5NSsq
	OT19ghZSho18H675WNsyb++K3sXjDdFw18jp/mr2GuXKgcq/wnV+FWCfjE5xuvqcd9fMo9psEbq56
	R3qg01CqbW45597xgyMLpOAq9V/rpnPHsB5T17Kju2UWjH9Unp5SCgycYdX/bB0KM0wpfUAmCY8K4
	SYJWrqAg4bJA7ukzrvwO6yU4P+or2uob49FsQWyWsBOSiR5OOJ85lrpl7USsb/wfjk/AmdLij1RZp
	53l4IbGK6z6ikvjNNqTh/7tgecRrQZ2AowYTVo80KlXVas11PgKTNSaaHj6oVRUfQPcSuWQ0KrpIk
	UfQgGFaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1AF-00000004diE-2o26;
	Mon, 30 Nov 2026 13:11:27 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1AA-00000004dhD-0ogZ;
	Mon, 30 Nov 2026 13:11:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wP
	lAWlobTgS5comk4lolmRLKbynt7gcCXpDbq4B5zss=; b=OKcr59A8iftByC4YUg
	hiC7/gl5dQX8qNJeiWJ8YKcfEC6kt399MWxuk1e7F/1qtLhaz+G3vIOAlcQBXO3K
	9dX3bsGB0sg3uFP951KEedceIz+l51cjkWXOXYx+2RNAdTqO0S4UXCaEkd/kyjqb
	DAAoSRy60pkNGtwF3Q2hDtyfg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnvz3jdQ1r+VhqMA--.53238S2;
	Mon, 30 Nov 2026 21:11:00 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-phy@lists.infradead.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:10:57 +0800
Message-ID: <20261130131057.80313-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnvz3jdQ1r+VhqMA--.53238S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFy3KFyfJr1DXw1kXwb_yoW8JrWDpF
	Z7K348Jrn2qrWjkFsrZFWkGFyrWanFqrWUGw1kK345u3W5AFyjga1qvayagFyqqr4fCr43
	tFWkGF1fAay5ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRPEf5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QS0fWsNdeSv4QAA3Z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051123_145574_135A6FEA 
X-CRM114-Status: UNSURE (   8.51  )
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

phy-fsl-imx8qm-hsio.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_FSL_IMX8QM_HSIO does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 82c56b6dd24f ("phy: freescale: imx8qm-hsio: Add i.MX8QM HSIO PHY driver support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/freescale/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/freescale/Kconfig b/drivers/phy/freescale/Kconfig
index 7557b62..11a5188 100644
--- a/drivers/phy/freescale/Kconfig
+++ b/drivers/phy/freescale/Kconfig
@@ -41,6 +41,7 @@ config PHY_FSL_IMX8QM_HSIO
 	tristate "Freescale i.MX8QM HSIO PHY"
 	depends on OF && HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to add support for the HSIO PHY as found on
 	  i.MX8QM family of SOCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244



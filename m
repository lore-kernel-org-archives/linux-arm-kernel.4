Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4421606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWgq5fea;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAoKisHY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0pwznObPtltEvE+YzMCV95MNjU4Iudr302rmWwyZhZ4=; b=WWgq5feaLyl91MWaVz7+B93r0n
	q+81U2BC5l+V0WGHr7IMgnYzwCDhfyMmUg2z1yYNF9GRYmgbNz5abciEGy0bmlFEz7eKXoNQglhv8
	WUYp0ZzcxN6aE/jQPX3oJvUfKOE9HCntQonHSHk2lyGn8J7mbjbhhhzgJ2NLK9UBUwbZCa70dbrv5
	uJDA81/2rk60A0kv7P+DDpe6q8U8Zq8FgtatpXjd2nZH4SWoEPvKJmpdQz9QUmKZFE9XT67yCCHU5
	ufZGxBa7zMLon7ZOEnxs/qiRtTRyTT1dcPFRdV+bJ+eeByE34frh+TMt4LrA1p6OuFQqTE6ng+nfF
	Pu4z2syw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0hE-00000004WK5-202x;
	Mon, 30 Nov 2026 12:41:28 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0hA-00000004WIp-39qX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:41:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0p
	wznObPtltEvE+YzMCV95MNjU4Iudr302rmWwyZhZ4=; b=EAoKisHYgk/CaKhJz7
	zAbU3XFR1IZpKVSIGXrXaSmFoGk9ZVMJDBBS2RO9HJVnohfErHnbAMQBWKcst0ws
	2oQ4FV6K2fsSMA4rjzh+LumTRc4Fffy3URHRwCl6n1HAdGUsFJWzoV8fsswnBud+
	hurlri1CB51/Ck9RKgAM/RWEs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDXf57Ubg1rhlhyKg--.64918S2;
	Mon, 30 Nov 2026 20:40:52 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: alain.volmat@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Date: Mon, 30 Nov 2026 20:40:50 +0800
Message-ID: <20261130124050.73934-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXf57Ubg1rhlhyKg--.64918S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZF13ZF1UKryxXF4ktrW7twb_yoWkCFX_ua
	95WF17XF4YkrWDG3WFqr48Zr4S9ayYgr10k398KFySvFy3urWft34v9Fn8Ww1DJa18XF98
	Xr4Fyas0k3WxtjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR3kZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hTut2sNbtRF7wAA3V
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_044125_826366_129F04B7 
X-CRM114-Status: UNSURE (   7.91  )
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

The STM32 SPI SRAM-buffer path calls of_gen_pool_get() and gen_pool
allocation helpers. SPI_STM32 does not select GENERIC_ALLOCATOR, so
a COMPILE_TEST configuration can build the SPI driver without the
genalloc implementation and fail to link.

Select GENERIC_ALLOCATOR from SPI_STM32 so the SRAM-buffer path also
links in supported compile-test configurations.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: d17dd2f1d8a1 ("spi: stm32: use STM32 DMA with STM32 MDMA to enhance DDR use")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..b22eb37 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -1141,6 +1141,7 @@ config SPI_STM32
 	tristate "STMicroelectronics STM32 SPI controller"
 	depends on ARCH_STM32 || COMPILE_TEST
 	select SPI_SLAVE
+	select GENERIC_ALLOCATOR
 	help
 	  SPI driver for STMicroelectronics STM32 SoCs.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244



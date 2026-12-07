Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0785B606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ST5X5Z2q;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OiJiGW0W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CZ9lz81OeBpUe7bLPTPcLULxKm91RhtkPRGfWpH+uvo=; b=ST5X5Z2qE9Pp1wP4cMk8g5wSRy
	0/WBbFW4iXJ5pgx3ucEDiiZjBa1UPwuIjSQFp6v1wc+LUC9jx1htU0G3tQu29W/cqRmT7MeOvUKIl
	ZPRmxZCMIo+oeDv2kt9Q8RVdaCq3cQDeIeaORm+tC9Lwu+qdRqJjAKW1NvLu7ynkzNOVgN5eNDo3j
	i0Ylg6/WJNl9XxcR/Py458T82cDtUH//4fl+Ldy9x0Lfy9+caKHz/AXeiR9us4/YlGMBA9gT2J/Ck
	Jp0j5u9FsbT/YUW5Ja2bW2Kv16ux2hmH8jwvohuDI5FMcBNjzNsBk015h7Nl0OR6rtjHCttfCXaY+
	0TZm4RFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZvC-000000061jH-2M5R;
	Mon, 07 Dec 2026 14:42:30 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZv6-000000061fR-2OmE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:42:29 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584276;
	Mon, 7 Dec 2026 22:42:14 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4] dmaengine: stm32: Disable manual bind and unbind
Date: Mon,  7 Dec 2026 22:42:14 +0800
Message-Id: <20261207144214.935626-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa250f490f403a2kunm0b6462a0f6bf9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR0dVk9PSxoZGE4ZQkpKHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=OiJiGW0Wj0w1Q8Q8yqwiwP3gy6H4u14MVE0bNejzORulj9Rpd0Wip259q/vOktEgUAQASqphUR86hKoK4X/D6wg/fPODtsDNUAZ4Qy7H0fNNL+I/YIPAzMOo0a/BCBUGL7L8+rWrZY69//4LiM1DFANqvcq/5iYv6hxUU6DD+BQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=CZ9lz81OeBpUe7bLPTPcLULxKm91RhtkPRGfWpH+uvo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_064225_492217_4D429D25 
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
and STM32 DMA and MDMA channels can be chained. The three built-in
drivers are not designed to be unbound while those paths are in use.

Set suppress_bind_attrs on all three platform drivers to disable
manual bind and unbind through sysfs.

Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
Changes in v4:
  - Send separately as suggested by Frank.
  - Add Frank's Reviewed-by. No code changes.

Previously posted as v3 5/7: https://lore.kernel.org/r/20261204121630.1720746-6-202300460064@mail.sdu.edu.cn
Review: https://lore.kernel.org/r/axL-1Vi6ze3ZM5K1@SMW015318

 drivers/dma/stm32/stm32-dma.c    | 1 +
 drivers/dma/stm32/stm32-dmamux.c | 1 +
 drivers/dma/stm32/stm32-mdma.c   | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
index 4688cebaf7f7..f34e5e36fb5e 100644
--- a/drivers/dma/stm32/stm32-dma.c
+++ b/drivers/dma/stm32/stm32-dma.c
@@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
 static struct platform_driver stm32_dma_driver = {
 	.driver = {
 		.name = "stm32-dma",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_dma_of_match,
 		.pm = &stm32_dma_pm_ops,
 	},
diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
index 57318715d9f3..b3cacd57b1c0 100644
--- a/drivers/dma/stm32/stm32-dmamux.c
+++ b/drivers/dma/stm32/stm32-dmamux.c
@@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
 	.probe	= stm32_dmamux_probe,
 	.driver = {
 		.name = "stm32-dmamux",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_dmamux_match,
 		.pm = &stm32_dmamux_pm_ops,
 	},
diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
index 04639e4b554e..e2e638a1f6c5 100644
--- a/drivers/dma/stm32/stm32-mdma.c
+++ b/drivers/dma/stm32/stm32-mdma.c
@@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
 	.probe = stm32_mdma_probe,
 	.driver = {
 		.name = "stm32-mdma",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_mdma_of_match,
 		.pm = &stm32_mdma_pm_ops,
 	},

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0


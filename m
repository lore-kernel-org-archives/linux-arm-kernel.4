Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F09606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HRbrKaA+;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Bsyb7JDg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kt3lMOy84OQ70RmsuboeyD3QINGfcI9uhyseik2gO7M=; b=HRbrKaA+lwyubs
	kfXUeeolZfLihsxV2UifKomqgL6i8Ful7JoLTLkQnT4tmXrp3WX29aevaWq8m5BfwNB31il9fQgDi
	AL3iumyK2c7v5pl/O/guL5k3SZ3N8XJz8J7gDweI9tPK5slClce+q+HcjwEOcv/KrXGIH89fhVaZI
	8ufFvYZZxhjnbwO38asFcd9cmoMBVSmJsev1JoOuiI4KRxneNAgktnr2QXf4OUrabtAxLy9PGv+hK
	BI1ucMnGuEPc30xYQ6nYZPFGm7HZhKs9zIiv4JvkL3f7BNo7PjubIzJTZrJfn1zOh/bAvA6QGA0fx
	4xee75LrM48aVA/mIceQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSDr-00000000FKv-3aJA;
	Fri, 04 Dec 2026 12:17:07 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSDi-00000000FJP-48Ck
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:17:01 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225167;
	Fri, 4 Dec 2026 20:16:53 +0800 (GMT+08:00)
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
Subject: [PATCH v3 5/7] dmaengine: stm32: Disable manual bind and unbind
Date: Fri,  4 Dec 2026 20:16:28 +0800
Message-Id: <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa240fc69ff03a2kunm1884b721418a1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGktOVkJMSU8fQ0tNS01ITVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Bsyb7JDgEeABqTPi56OSeg0cro0Urujpy2R1P+5d9t/ayjjsNt4ox3nCO5kjaH770xE+MDIK0GdYC30cXt7PbmErGlCQNOmjhU6lMWx6u9Q5oYZ7jy1+EtkZ6qKY6n/Er9POY0uFzuvKNDyYN/FclxGBZ4lDtW1dvnKF1sxFifQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=kt3lMOy84OQ70RmsuboeyD3QINGfcI9uhyseik2gO7M=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_041700_810657_3F621562 
X-CRM114-Status: GOOD (  10.14  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/stm32/stm32-dma.c    | 1 +
 drivers/dma/stm32/stm32-dmamux.c | 1 +
 drivers/dma/stm32/stm32-mdma.c   | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
index 4688cebaf..f34e5e36f 100644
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
index 57318715d..b3cacd57b 100644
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
index 04639e4b5..e2e638a1f 100644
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


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0BD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nCqioEYS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVm+TjU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TcLDwUWfSkLK3qvchwASG2ld4+HLqFnB1+d6ou6wDS4=; b=nCqioEYSWRcLvx
	e2c+sj5nYGbpxxJ2BpAaUHkDr6oFJxldKVVYI3VSgUJ6VQ4Jbe2rB2VkUnU7CFLK99f29xNgX66Uk
	RefFxPe8iGebYOEH0RABDn0Sr/oA0+0iF6egVZ+K4bDBeigVAXwVs9mFe/4N79R6eFmejceiA4qWM
	1PWuxKuLK4XZ1OA+LFEDoPcwi07VEyJ2bbKbNt2Sgq1YzpE2UVu8qc1Q63mbtCbADmaFFLoIwAWDK
	xJ0kq58WujPf2o3s0XwnUY4k+2fXjM1VZ2rtj/69HdqzdB+XZzW+GP2SlItj6vCcltNpOkhWnMKYY
	COBPTYnd0TFSWq/Z3YkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay8N-00000009dSU-0ZZV;
	Tue, 08 Dec 2026 16:33:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay8J-00000009dOR-1uWG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:33:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E030440BA2;
	Tue,  8 Dec 2026 16:33:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9701F00A11;
	Tue,  8 Dec 2026 16:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747618;
	bh=TcLDwUWfSkLK3qvchwASG2ld4+HLqFnB1+d6ou6wDS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcVm+TjU8a1Ds7ZsKdhWI6ezL4ElgMgRl72cyJYE9RX+XhS+vvyG1dj6iS1j4qkhF
	 pKLo1cchW232OB3S5XEvFGfeTnE/ESQ5MzOlp7SQcmhAt6YBgB4EmLIEWnC/YISDEu
	 FmOMuIaRrMwPTjR5w4gQWFdCWTYMmPfMyTta0BL8Hmrb73raVdq0DDFpy68HPc12jX
	 yZcMNp36k60xFoWE7k5joHJGA9fLGZZdyhycM/6/0CXNIhKM12L0af2fLGE30/vlIU
	 nMyXVaUQmvah/iSGyZHW7G3B7ILi038WdxKHhPfnghQtnjL9BNq1BOpPEvRO+eXPoy
	 xyjdv98x4nA4w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Enrico Zanda <e.zanda1@gmail.com>,
	Cedric Madianga <cedric.madianga@gmail.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 5/9] i2c: stm32f7: Allocate smbus_buf separately for DMA safety
Date: Tue,  8 Dec 2026 16:31:48 +0000
Message-ID: <20261208163248.1658285-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

smbus_buf is embedded directly inside struct stm32f7_i2c_msg (and thus
struct stm32f7_i2c_dev), sharing a CPU cacheline with adjacent driver
state.  Passing it to dma_map_single() on non-coherent ARM/ARM64 SoCs
can corrupt adjacent fields during cache invalidation or corrupt DMA
data via concurrent CPU writes.

Allocate smbus_buf separately with devm_kzalloc() during probe so it is
isolated in its own DMA-safe allocation.

Fixes: 7ecc8cfde553 ("i2c: i2c-stm32f7: Add DMA support")
Closes: https://sashiko.dev/#/bug/linux-0de0fdd3-8e61-4777-a456-ad4761a2207c
Cc: stable@vger.kernel.org
Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Alain Volmat

 drivers/i2c/busses/i2c-stm32f7.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-stm32f7.c b/drivers/i2c/busses/i2c-stm32f7.c
index a32d44188e02..ee35abe33543 100644
--- a/drivers/i2c/busses/i2c-stm32f7.c
+++ b/drivers/i2c/busses/i2c-stm32f7.c
@@ -285,7 +285,7 @@ struct stm32f7_i2c_msg {
 	bool smbus;
 	int size;
 	char read_write;
-	u8 smbus_buf[I2C_SMBUS_BLOCK_MAX + 3] __aligned(4);
+	u8 *smbus_buf;
 };
 
 /**
@@ -2187,6 +2187,12 @@ static int stm32f7_i2c_probe(struct platform_device *pdev)
 	if (!i2c_dev)
 		return -ENOMEM;
 
+	i2c_dev->f7_msg.smbus_buf = devm_kzalloc(&pdev->dev,
+						 I2C_SMBUS_BLOCK_MAX + 3,
+						 GFP_KERNEL);
+	if (!i2c_dev->f7_msg.smbus_buf)
+		return -ENOMEM;
+
 	setup = of_device_get_match_data(&pdev->dev);
 	if (!setup)
 		return dev_err_probe(&pdev->dev, -ENODEV, "Can't get device data\n");
-- 
2.56.1.987.g2ec0ab4260-goog



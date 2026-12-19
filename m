Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9AC606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yIwEI7BF;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8UASrA3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SvGIYmguTCbL8eXjG7WukrbeIIUSYNGB1aRB1fD44Xw=; b=yIwEI7BFSarg2w
	p6MfQAqD1wku1v1e33RhkUW0oPPOj/tppWnesL+mRH7wc3jliV9CNHpbC9YRUBRx6v4y1o9j7tRMO
	O5r4oSg6B9/WiIzaUEnK13+ywUDUpwhvw9Y1VcDH1Ea8qGEJ/SkyraUbMT/1J/woUBLQFvkCNIwd2
	unuzc7PYyHoQIWITO96XBt3YvUiOBEJY2T0QcEZ6iNibX1LhMDvx+Ev0DaPwrsLMlDOnQx3AUkkLP
	RiMDlie1AE+XFzAJl8G3cdA2dsBRsav3NBbU+MukEObW8hkXbqJSyN7qIt+DKjxiyaFVqljBheH1T
	ZIncwhS0Kh/gs98nSsyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfY-00000004gOG-44ua;
	Sat, 19 Dec 2026 11:32:09 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfL-00000004gGv-31TP
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:31:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680029;
	bh=SvGIYmguTCbL8eXjG7WukrbeIIUSYNGB1aRB1fD44Xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b8UASrA3GX6trOZo5Iy0vniWYmxrQM8GwcpALYrNGNeQg4wA2ahvcGYSOuFOmkVAl
	 H6FIwG9L3yoN8Msd5L5WkUk79YxyeXb/qFutoPfMydhy8x/na+Uhr7tqpF8KvUlJ83
	 vo/9gb92rXSQLR9K28fW+a/8pxGjw7fqyyetCOREMdPLvRzz5PlNJ+qZkmhmpwcZ00
	 Aw4eY00/FGDGSoJA3+vHxllOebmI+jnbzaOAZjptBXd8+bwj5vCHO36pRZ5ghaUWom
	 FRIcLtHvvn5mVgn/WL5P0P0QnTh8p2tutewMGcIJFaxJ43vE8+FW73ihAt9+x4y42/
	 0/3Srjvb3Sc4w==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 03/15] dmaengine: arm-dma350: Check DMA mask setup errors
Date: Sat, 19 Dec 2026 19:31:00 +0800
Message-ID: <20261219113112.2900649-4-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033155_984431_9B864C08 
X-CRM114-Status: GOOD (  11.23  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller's address width is used to configure its DMA mask. If
dma_set_mask_and_coherent() fails, continuing probe leaves the device
registered with an unsupported DMA address configuration.

Check the return value and fail probe before allocating DMA resources.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 27c19c279901a28c88a13d9f913f1252e31faed3..8f114608675407a0ea776164d3922c33b94bb643 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -553,7 +553,9 @@ static int d350_probe(struct platform_device *pdev)
 	dw = 1 << FIELD_GET(DMA_CFG_DATA_WIDTH, reg);
 	aw = FIELD_GET(DMA_CFG_ADDR_WIDTH, reg) + 1;
 
-	dma_set_mask_and_coherent(dev, DMA_BIT_MASK(aw));
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(aw));
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set DMA mask\n");
 	coherent = device_get_dma_attr(dev) == DEV_DMA_COHERENT;
 
 	dmac = devm_kzalloc(dev, struct_size(dmac, channels, nchan), GFP_KERNEL);
-- 
2.54.0



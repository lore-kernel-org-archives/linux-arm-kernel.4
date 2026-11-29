Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510DB606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ieX+9TRj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLVAolno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WKDag+nmCHxjS5rIUZIVSEOP09+/pUgvlWFVOHi7vYo=; b=ieX+9TRj3c5z76/c/13095jKcO
	xpK4lu72hYewT7LD1ZkvmQb/SVve7DEFCmFyMmNwSPdjUm7/Bnw1ZLMJbKtbC6e69Lqc2pE/CjqCc
	OrCBHP20hn9IqbWCjfVqU5jfP7KQBUcp7gMPnYbSOjmYjwzQjB/71fuePeO8n/+YnkHqjHAS8r4e+
	3SoyuKdWbZ1Wr5egb/zUgMY7REL6IblNQ75WYLevyfQ6XyU6z3S3aMaqVVRZm5J6FkIJXzZg+QqxN
	MMfm3d91JJ6sX0D16Yu8CdfcXGRecDxyQdlDPRLHLHOixIpGuVOcnwHlmnGnyVGUGBEeomBVcpE5k
	kI3ZMF7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZNn-00000001f8w-2LaB;
	Sun, 29 Nov 2026 07:31:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZNm-00000001f8Y-1bdW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 07:31:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2854C4486D;
	Sun, 29 Nov 2026 07:31:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937494;
	b=0gWcACrj19loq0R3hfqkjZhhLuWbYc45iFu5+nlk+9Nt1njkWcE68ypL5nKgq3ZCK0P0
	 8jKWBaWuwNA2cWCROjA0MFKpILjfDqzjXz0etvZ6iPfAfYEQx0+fbgtEp7g0N7jHPYG3w
	 DmB7sW7iIlyKXdFZZXcFU+xCK0YAHTbv833lwQNBf0MNJUBiiaAdU3R724SzdurfkzoQw
	 UHd/C0ebRNfRLu6fhbD36VfDyVwIUmmx2w4UoOpoJIPswaSuIGdGhKrCWPJKDLUNzndaT
	 qoIhj1t/1V323r7buu7Nj2okbHZX0olekumUEt/FFg2vziYyyH2tNlCqiAfDDTqPS2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WKDag+nmCHxjS5rIUZIVSEOP09+/pUgvlWFVOHi7vYo=;
	b=ggi4VtEgv2ecqcfFd/LYFN21jOww1/F/Pg6L3lwcuUbY6GBu8OM2XBnBsF+ZaW4ecTX8
	 wJr8ezonhS97e2Yp+GcHTXNCZ8KuLDU/q1gjhTBY2d0OkTV/1tJtm/NlfKQ3NE9c/8PeP
	 iK1nV7ijwKC91jjn9hDcYJN+82DQSdxRbBYe/PAxG0zQOQqAE9WQldYP4Gin1Vtn1KmQw
	 znYdvumSsG4KaoOcMvfj2S3THI/8C+kqPp3bYRAa94zkVbbX8DHjFWKftIaxqRZfkqvoD
	 oDuPYDm6jAT0Y22mQYuoYe4ocSlpbRNTfPk92qoGDs7mdG6ZMtM/dD9+/Q7nlCp8C5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 167011F00923;
	Sun, 29 Nov 2026 07:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937494;
	bh=WKDag+nmCHxjS5rIUZIVSEOP09+/pUgvlWFVOHi7vYo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NLVAolnoR/PETuPhghXpYP0GhgciwgcQ49L6IO3TaFpHRjl2vOROZElTSXZWMai8T
	 s8kJ7aFCFBzoHc+7xr9GWSIGvWB81ZdYqzmPNz1Zz7OfqHOWPCllQ1f2bdvN7bPPnL
	 S4GMoDSA4UxFRVRJbQRerO9e906QUhMfsUA3w50rlH7DvhKUUigIwlJIwBa85DjvnR
	 kYZHwEZp3eHWOFTjf/Ot2S6dWR3OFsKMQgC5ZLTvmJFk6pPxPcX1aIww6YZJYvO4dC
	 iLNT2JgSvSNP0EiBm8ktMA40MIXNVIin5iKxC7UXr3UeajMsedbZEoJHBf4P59Tktu
	 fqUIj6vimQGzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97D494E3CE;
	Sun, 29 Nov 2026 07:31:27 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:31:23 +0400
Subject: [PATCH] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the
 component is gone
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfRXNsyQ1u8ilywOxgXaAcpeXeLy
 6/+cy5QDsIKVXJB4ENUljkC0wTc2M4DG/HRQBlZRCqN0mo8ZmRyKrHIHTvqLcR8DdzL+V3VzW/
 du4nd9u7hvh8f85QybAAAAA==
X-Change-ID: 20261129-s2p-d102-329143cec2f6
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937484; l=3503;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=t9WKqhqtxAjT1D9micbQtDx7yLuoTVRocuvK8Sc7Wjo=;
 b=Z7iMnnpL1xG1hVJj/EHDckCRk3zJnI4xl1gVl4lDKXeB5P0BBUQnt+f1oLttJhgVGWG3jndMA
 QyFekvvk7nPBXaSha7DI1fvBrqB6oHy/zcOhTjzGTKZj7PHgsVZL1GV
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The component is registered with devm_snd_soc_register_component(), but
the workqueue used to send messages to the remote core is destroyed by
hand in remove(). devres unregisters the component only after remove()
has returned, which unbinds the card and closes any stream that is
still open. Stopping and freeing that stream goes through
imx_rpmsg_insert_workqueue() and imx_rpmsg_pcm_hw_free(), which call
queue_work() and flush_workqueue() on the workqueue that was already
destroyed.

Allocate the workqueue with devm_alloc_ordered_workqueue() before the
component is registered, so devres destroys it after the component is
gone, and drop remove() and the error path that are no longer needed.

Fixes: 3c00eceb2a53 ("ASoC: imx-pcm-rpmsg: Add platform driver for audio base on rpmsg")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 sound/soc/fsl/imx-pcm-rpmsg.c | 36 +++++++++---------------------------
 1 file changed, 9 insertions(+), 27 deletions(-)

diff --git a/sound/soc/fsl/imx-pcm-rpmsg.c b/sound/soc/fsl/imx-pcm-rpmsg.c
index 6852f49a18ad..266ce3b3d333 100644
--- a/sound/soc/fsl/imx-pcm-rpmsg.c
+++ b/sound/soc/fsl/imx-pcm-rpmsg.c
@@ -696,7 +696,7 @@ static void imx_rpmsg_pcm_work(struct work_struct *work)
 static int imx_rpmsg_pcm_probe(struct platform_device *pdev)
 {
 	struct rpmsg_info *info;
-	int ret, i;
+	int i;
 
 	info = devm_kzalloc_obj(&pdev->dev, *info);
 	if (!info)
@@ -707,10 +707,11 @@ static int imx_rpmsg_pcm_probe(struct platform_device *pdev)
 	info->rpdev = container_of(pdev->dev.parent, struct rpmsg_device, dev);
 	info->dev = &pdev->dev;
 	/* Setup work queue */
-	info->rpmsg_wq = alloc_ordered_workqueue(info->rpdev->id.name,
-						 WQ_HIGHPRI |
-						 WQ_UNBOUND |
-						 WQ_FREEZABLE);
+	info->rpmsg_wq = devm_alloc_ordered_workqueue(&pdev->dev,
+						      info->rpdev->id.name,
+						      WQ_HIGHPRI |
+						      WQ_UNBOUND |
+						      WQ_FREEZABLE);
 	if (!info->rpmsg_wq) {
 		dev_err(&pdev->dev, "workqueue create failed\n");
 		return -ENOMEM;
@@ -740,27 +741,9 @@ static int imx_rpmsg_pcm_probe(struct platform_device *pdev)
 	spin_lock_init(&info->lock[RX]);
 	spin_lock_init(&info->wq_lock);
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &imx_rpmsg_soc_component,
-					      NULL, 0);
-	if (ret)
-		goto fail;
-
-	return 0;
-
-fail:
-	if (info->rpmsg_wq)
-		destroy_workqueue(info->rpmsg_wq);
-
-	return ret;
-}
-
-static void imx_rpmsg_pcm_remove(struct platform_device *pdev)
-{
-	struct rpmsg_info *info = platform_get_drvdata(pdev);
-
-	if (info->rpmsg_wq)
-		destroy_workqueue(info->rpmsg_wq);
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &imx_rpmsg_soc_component,
+					       NULL, 0);
 }
 
 static int imx_rpmsg_pcm_runtime_resume(struct device *dev)
@@ -832,7 +815,6 @@ MODULE_DEVICE_TABLE(platform, imx_rpmsg_pcm_id_table);
 
 static struct platform_driver imx_pcm_rpmsg_driver = {
 	.probe  = imx_rpmsg_pcm_probe,
-	.remove = imx_rpmsg_pcm_remove,
 	.id_table = imx_rpmsg_pcm_id_table,
 	.driver = {
 		.name = IMX_PCM_DRV_NAME,

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d102-329143cec2f6

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>




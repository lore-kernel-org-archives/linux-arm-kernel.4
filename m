Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88CA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 20:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f03dysTG;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=bypsFwMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sT2ti6/rOIYC3lZWbW3W0ZWcOOb6CATQY6as4VVrAVA=; b=f03dysTGNeTHhs
	d+BVg7QK0wavGmsL5tGoQZLhKUtetkyLVMVzw1LUaGcLHq0169WOHvXBjLNwpKXJ4jBNrDdzAS72S
	oI3W7s4uRBnVYBMxOrsCtapmXeyFIQpHpAcZMDXbJfW4UYb++r7XlPDhakEgXbIdmwHmynqhAbobg
	G4jk0EciFdTbOuAHPGdDglKjxTbXZ+IjnzwHQVFHPLgBX5rCmnixfHARp66SeOJkFtAfxXrzf8GB/
	Q+xjKaFrv84Au46TRq5cNLp1UJw87TcCUUn9Y0RUn+VqNoB87mtnzzi2LnE6LvWGB0mT7nd298dLH
	R6n+SQpzH/EGDtpPGHDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXl5n-00000002RBo-3XVn;
	Sun, 29 Nov 2026 20:01:47 +0000
Received: from sonic-euwe1-0017.asd.mail.yahoo.com ([34.2.82.16] helo=sonic.asd.mail.yahoo.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXl5l-00000002RAs-1RCO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 20:01:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1795982503; bh=sT2ti6/rOIYC3lZWbW3W0ZWcOOb6CATQY6as4VVrAVA=; h=From:To:Cc:Subject:Date:In-Reply-To:References:Content-Type:From:Subject:Reply-To:Content-Type; b=bypsFwMtoozltnprx7ckmNbNFWWCNhPgQBQokQLQvVAQwuVnIMfsDp2rgwEZ9kK/U+6/FcmgqaY6jqAECyLAc78wZglB5e8mXUu9dbUAJ5/wxfZJORllafUSieaq3qMizWTdV0T01yONE8362naEeh0jT3DBHAKK8IhLagoZFekwL8kcmPUqmiBbaOGNIvmsjhAdyEi3yFusRsW+Gose/OjiUm8SRSEff+Kyw6Fe/kYHwjXMIvaEGIXEXDIzInGOUG8h7y9M+DyGDUYf4wYv0vCg7qnEzGWXSWIru8kREM+RL8GppnouPu0sqIrnx/30Ltdd6WT9pgSyFPjp4tXeYg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795982503; bh=AW+170qbIvfrVu9eJs7XmJeh3Ft1jpGbhutddIvx9uO=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=jSwS5xii6axZCCOjmvV2SYSPCkBEAnKqs5Eb/4bb69V5HXNnGdnXjeF7Q6elFIUAHQ8xGy+Miu/5W8r5CwuLH7OGohq1i9kqnpjSLKkjEGg8D8PUily+2mOHZmg7zeRjdRccE08SXBWakqLgnPJklVmIOsmDMXg1v6kNtEyX2wG6+Zc4f4QnSGELiZj9DFcR7W4zRDUFr8oEedAF/KQu1S+iw5+KJbx2W2RyXiF0t7sJEohi8LXc4dadgEZc5+CA0wZfyXfF5/Cv38LxPpJ1HL+5oLd6qCQsf6QYnKZ0CcbSCs6ni5/XgYUouOQpzcG+GCTLSRg4ynyV9/FlhUDnuQ==
X-YMail-OSG: spWlwCEVM1lTCZ5GNEkK.Hj2abhLRMm9mYJvn5eWPXGVpNlcZnQimNdeWlCZHBf
 QRJCxqbi347HFsuXec0YWrhMogEXnXWth.I9xgbGAbjZQ36zLs46vQMG7JiL9IXKfLB6Lt19Hgw3
 RGh3QxV_V2WI_F_ntNmknJSYRGC3yApNtWH6oNOxsLCZW5yCm3J7OS0H5yuPjfSV4.94eHdNX3Ly
 AewL_zzM1738rviikFiK8aR25fsinJ780RRRAOSmqxkSeL7mozm.U1QbELL.umTQilMX5pf7M9v2
 PXjRrUgSE6wU8JX824kdMtAobWMud0ZVIQEO3hMMyh2m1b2qEIDtdr2OkOttUschCPtMlqgrJiD7
 OSysq3rwrYruRJdr4etnJd_9Z8VvpJ3JCKFeOHFCBOBakxmyBrY71UhyCOMmwZo7z3uIP5rh865u
 4v8GfdSeluRRjeUeU7BwLM4eXbG3eA_xFDJrdc6iFaYBSOfKByzXz5VJVq1NZqmahrgB08Ppqnqg
 0pqmh9ALxj4S5l0DBp_f5AqoKGJ7cmz5gEZ1n7cukI3Po3H3dQijRXWrFCp00lINWMewoKo0f49u
 K49OuvRscJPVxE0.Zn4TqCy7_LNaTseiyPlTS9E4f.QNs973MNwkTvNHQ3Z8QmQzbQy1ZXgWoe2B
 8tV3wXID0N8R8t2KqnSzBhFF1llwJ4YnhH3qJfJpZlXdOxbx_JPTg.YWAB5868Ep_Pz4GM7Z3cMg
 cW9D6t_YCc5zslTMbS9uBkkGnRLq.BR8IDcFYCp3gzjKKVVyw1iz5KM6AS68qNrendwoP6AWlDi6
 1_x_cQwPUFSCZbXOOl4NBT3sQgPHr1SUqokLkDI2mXljskQ87VImv0JsjSZQ9XORyadxr4JdOeIE
 tel0zsNK.0v5Zm3U21GCjiXckEVs3qEBPAnqnHGPoCUzMpWjm1QdCf2Ir0ukUllhpEV0eQaIa6vC
 _xtpcVff3CqIxkcm2ECF8qCmadZDITjPVpTbrXVmJedaQhLzDzUqzbjhMyKw4nBVvEy71ESbkpWR
 BUoR1WZofkuTiqDmV3LYckWTXdZnatuBxZH0Csf2SFOwZxbkSCwuvNfyUiBD8kG5UFcg2lbdK0ry
 gIt5EWu1q7d3yqTL873BCjZfwSyW6pROosiFAX7WO7TI9NYOfrJNF4kSWRgR2c3AtP3ZjbJEZ7R0
 XJ3XB.7OK6hDpOuJQHjsgQDNXf5dus9SB4svpFQ9Pot_6kyAPWIETsP7CNFGD.._lPtzhxAiSIbX
 FBtVq2uxm.hE20Z3HBUCRJnmVnyCxZmb_hr.Jz3tnYPQ1hKFzZgiSIQ._8ippvzuZJjtdHzsdz2S
 S8X4nPdLPHh.bz478mDx9f0xMzRQ0pWVSOH7SDWuJ_1MDrLUGk2Cjm7Oz4f.hfeLnKDkp.e8ZTdV
 qrfOT8SShDzzzFFChy33.6k_sAA3LiKC1bQxoUHCkVkZrnra08Fm1c2lx8qXJ1mNHs578dWaZW.M
 hbD2b_WdaaKzpMeHW.Z.Va.I0aep6AWPi8l9KLxZTgjhqFoggI4DDjpw0vUVwn8LRDnqyqI_g8aH
 a3U1fioQm9Y_T2QjHDLhvIdIRQJ8vT_Uc6RzlbvXSeES5sau.xoW7DcdzJlqPvtYgxVlH5eHcFlK
 nLszLFgr9QsVJGmHmasuWcVkiZO_OA4iD_S6nBpZzNugY5F5Y2rJEAht8xTvKDmAUNcoexYicKf8
 Nbs1FY9byqBVlJXmS3GENXOC_IFCKJK17VJgVpdTLcEdJXzb_QtkiA4NiQ2yr4qd.CXUq94MUCOQ
 OdZJbEBRZhk_XM7CwTFD7UYYEl3ruKoJ5l__34ESB_xZdAwW1UvXQdH.uDoOzZ.mBHv1h5OwXTOB
 k3LRX..BW9fks73u.z_rPLeSDdqYwarSKgu9b9auqiP4v7TzoDcl0sdBeA19HIaLsUklJctRoP_f
 N5n9czRUG4ycAnYuLxC4cUFBRG6t0f96K1YlsiKRGRntAxGUEbEujz4u2bBzG7sS_6Ubk6MFehlK
 oQAex_XQKyyxe2STkXSHzfit3pEomgw9BUf_RW1luGZd73A--
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: 76fd2c4c-f3b0-4163-96a7-c3b8fef1be77
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-105 with HTTP; Sun, 29 Nov 2026 20:01:43 +0000
Received: from dip37.lsn.ir2.yahoo.com ([87.248.99.46])
          by hello (SMTP) with SMTP ID d120bdd147bdc346f49ed47f1a497ef4;
          Sun, 29 Nov 2026 20:01:42 +0000 (UTC)
From: tomasz.unger@yahoo.pl
To: Vinod Koul <vkoul@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Tomasz Unger <tomasz.unger@yahoo.pl>,
	Frank Li <Frank.Li@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] dmaengine: bcm2835-dma: Add missing of_dma_controller_free()
Date: Sun, 29 Nov 2026 21:01:40 +0100
Message-ID: <20261129-bcm2835-dma-of-dma-free-v3-1-cdb1c9a32b55@yahoo.pl>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
References: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795982479; l=2510; i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id; bh=J1+P0kZjneB/QtwP2XTA1XwbFADFxKH+iGEHEqVunO4=; b=6/YDUv8/e+Pu3U+UyoNnSMATtnT9Fe65kUwgGAAtpw+wim3oQAKGAYJwsFEUgCDm5B8BEd6Z0 j9LtI8CYudaAA86ZLCvkXg4bsd70kaoNbjS7FNCsiT8KY+a7fj+VAQX
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519; pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_120145_528491_C70B23FC 
X-CRM114-Status: GOOD (  15.91  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tomasz Unger <tomasz.unger@yahoo.pl>

bcm2835_dma_probe() registers the controller with
of_dma_controller_register(), but of_dma_controller_free() is never
called, neither when dma_async_device_register() fails nor in
bcm2835_dma_remove().

The entry stays on the global of_dma_list and keeps a pointer to the
driver data, which is devm-allocated and freed when the device is
unbound. The next DMA channel request for this node is passed to
bcm2835_dma_xlate() with the freed structure and, depending on what
that memory holds by then, either fails or crashes. As the stale entry
is found first, this still happens after the controller has been bound
again.

On a Raspberry Pi 4 Model B, unbinding vc4 and the DMA controller and
then binding vc4 again results in:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000018
  Call trace:
   find_candidate+0x64/0x210 (P)
   dma_get_any_slave_channel+0x64/0xd0
   bcm2835_dma_xlate+0x24/0x48
   of_dma_request_slave_channel+0x178/0x2a8
   dma_request_chan+0x20c/0x380
   snd_dmaengine_pcm_register+0xa4/0x2a0 [snd_soc_core]
   devm_snd_dmaengine_pcm_register+0x60/0xc0 [snd_soc_core]
   vc4_hdmi_bind+0x4d4/0x8e8 [vc4]

Free the controller on the probe error path and in remove. In remove,
do it before unregistering the DMA device, so that no channel can be
requested through the node while the device is going away.

Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
Cc: stable@vger.kernel.org
Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
 drivers/dma/bcm2835-dma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
index 06d830d36882..cf29d897450e 100644
--- a/drivers/dma/bcm2835-dma.c
+++ b/drivers/dma/bcm2835-dma.c
@@ -1011,13 +1011,15 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 	if (rc) {
 		dev_err(&pdev->dev,
 			"Failed to register slave DMA engine device: %d\n", rc);
-		goto err_no_dma;
+		goto err_of_dma;
 	}
 
 	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
 
 	return 0;
 
+err_of_dma:
+	of_dma_controller_free(pdev->dev.of_node);
 err_no_dma:
 	bcm2835_dma_free(od);
 	return rc;
@@ -1027,6 +1029,7 @@ static void bcm2835_dma_remove(struct platform_device *pdev)
 {
 	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
 
+	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&od->ddev);
 	bcm2835_dma_free(od);
 }

-- 
2.56.1



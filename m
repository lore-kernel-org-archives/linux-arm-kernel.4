Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60169606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GuEvmDbO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMTIrtEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=; b=GuEvmDbOBcaFVUqHZAELCP7pdc
	XK/qtNZWJHCUkG6XAf2TKW1K4IxBroniDLGxUPlGQm3jgB1TbtFdo4hVcY1stGzLHf+Ui1LTfwsvC
	jaV08eiX0WdkPZx/KnVC5NI9YgI6rfXWn4st/bVX2Aonn1lNA6CSoYQNuWk5qyZA76xZILz85RTM/
	FK/wRrdYUk3sA66B+yBViKgLkK0s1yTiPibC0gfp7D4zAHeILZ02M3I0Rx6ApFk0xzt8Hj4hJhCqf
	S2HH1vh7iild1MqMqETxwiw9kttpntXPuyzw38EDUK/S0nvn1q5w4SNm0SXw9Vr4dDo+5rnrAR5N7
	BltP71/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw3r-00000003d8S-3Mm7;
	Mon, 30 Nov 2026 07:44:31 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw3n-00000003d5b-3GqC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:44:29 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f07a960666so77435165ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024666; x=1796629466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
        b=xMTIrtEV0x1LLIBNjCgAqHaw5OWZbsSECOA0qE3avZCNMSYSHdXeJkdIA9wwzsDsKs
         EvziPcrJUQS2ABW+XOQBymAW/3OXgBwjRQ0ck1hOOezJNGQKyp6Hl3AE3KFz+fUAQC2v
         6YO3zMq5oXYa1ksz4ZFjWP1WuedqIAdrCWH0Wqmy8G2qMmfIN/s/XO5+m1iPSXL7cowc
         R+QHnPco0nVFfwaxpTd3r1MUOvNvLXE/OU8U1O8jATn3TgDDGHa75xE2P7DRkIAr4NTm
         gXv1wNC9e1fG4uOGzatk7g/31XIwQbFIhzjn1rmHdyBCBDyn7SOCjgBiCy55kLRPxWzI
         A5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024666; x=1796629466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
        b=iccmniWpCWOxm6BcfKlwCCq71vYKOq78StiE09VoxTSTiPvXk/04K4NGkSZQCVHHJN
         UHyRYxhyAFYL9XV6RslZkPDC8S4cu62RODtV6jYSizni0DoTxCbvwMi27DTYL3qCp3p8
         gsXpO9NL5Q5w74xE16g/55zd0RLHyYifxCaIH1P2KONVrlEoqxQ7OJ+pdpJ6Dm2cDMk2
         OXIn9F3ONesGpdvgALEa0yzEAJ7hFyqvuGJOzHvHTXGpN4DBnpAwXzCU50EACmSBnEUT
         I5GxgKe4/5uWoGExM1MEB9mv4mIVs51yaq5p4Lr04kJ6Q5brvBhZ0Xo/Zb5c6D5X3g7n
         v9/A==
X-Forwarded-Encrypted: i=1; AL+hErFggGdCbaNz1heiGZHzjjwbvFmNRn7bHpLgzxW2aphuIjVZW9QrZ+PPjDMOZ5sPathbrbxmC3VgJQM00YoU3hs/@lists.infradead.org
X-Gm-Message-State: APuU4Z+6CJjXyUmhywgp0Y19QWzRfCKk7emwweo7c964sNQqRLXOibbj
	huNJJpkviGPXpPL5KizuUc9skiJa36r49EeHjOjGcxdx6d0/3v0bonzw
X-Gm-Gg: AZFdTZeBn0wVk1+bCurAUFPceicxoSc2r2xichdCI8Mn4hgK/LAbmbiH49Bk6bzpQmG
	T5MWYjbboxwt7zKo5K3JAslN+09SlrPa9xvb074r173xrDMwsQX8Ht999vMfB8Zc045vqsSIO6G
	GMaWaI3t3F60uxhZE6ymAHE1aLapOX6TD0XP7VsrPTBtfpVdGirw4vaTV+RL8Glx3gmR0bDCj9o
	REumZb5uLqkHqpX6zBcVVfEddasRz6r3UJdY4Vuolh9FO+F4v8Fc5CdLZDqs/XzifgIzE6KbYea
	UPrRACQRi4uTlbp3Kc47ocCJ3EC/GJJ5QeK9etaAevg9h11Urb7rdXsQnFZvFRqAx6PsyREIbFu
	ajrdeY6geW1/PF/RgXv0isHwPUECDBGVltI4VS/oMSR7QTspXpso++L6QuGJlW+8cCG770HZoDx
	aj4Pc/SRVQeYRMQeK0dNLbKcEok7aHNJyUxpAdo+DxoWDbMogYqid+8Pz1ipiSyXI0kV7eXaJjM
	7B4x2yRvgllLRW+EZbD/8iZnYe1rVeQR4X5js9F9+CJyYmNIfnFudIPFiZx1pxCPwpblIMCVMY/
	F4rNGXaCAsQevB6vQKObqDfectMu++A7OCOq2MlfrHwwCK0v7v+lFbVirDYokEpbNRg37ACnm0H
	YEMWZ6XqfMNpxTOi87UMg1qA=
X-Received: by 2002:a17:902:e5c5:b0:2f0:345a:25ab with SMTP id d9443c01a7336-2f03f18dbf9mr345381305ad.59.1796024666226;
        Sun, 29 Nov 2026 23:44:26 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0ebsm156612585ad.33.2026.11.29.23.44.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:44:25 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net] net: airoha: deinit PPE on offload setup failures
Date: Mon, 30 Nov 2026 15:44:19 +0800
Message-ID: <20261130074419.98169-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_234427_872671_F95576ED 
X-CRM114-Status: GOOD (  12.89  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_ppe_offload_setup() calls the NPU PPE init callback before
waiting for the firmware-side configuration and before initializing flow
stats.

When either later step fails, the error path only drops the NPU
reference. That leaves the PPE side initialized even though setup did
not complete, while the normal teardown path calls ppe_deinit().

Run the PPE deinit callback before dropping the NPU reference on those
failures, matching the successful setup teardown sequence.

Fixes: 105ce7ad57e4 ("net: airoha: npu: Add a NPU callback to initialize flow stats")
Fixes: f3206328bb52 ("net: airoha: Wait for NPU PPE configuration to complete in airoha_ppe_offload_setup()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/net/ethernet/airoha/airoha_ppe.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index f5369c4576..35754f8d2d 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -1450,14 +1450,14 @@ static int airoha_ppe_offload_setup(struct airoha_eth *eth)
 	/* Wait for NPU PPE configuration to complete */
 	err = airoha_ppe_wait_for_npu_init(eth);
 	if (err)
-		goto error_npu_put;
+		goto error_ppe_deinit;
 
 	ppe_num_stats_entries = airoha_ppe_get_total_num_stats_entries(ppe);
 	if (ppe_num_stats_entries > 0) {
 		err = npu->ops.ppe_init_stats(npu, ppe->foe_stats_dma,
 					      ppe_num_stats_entries);
 		if (err)
-			goto error_npu_put;
+			goto error_ppe_deinit;
 	}
 
 	airoha_ppe_hw_init(ppe);
@@ -1468,6 +1468,8 @@ static int airoha_ppe_offload_setup(struct airoha_eth *eth)
 
 	return 0;
 
+error_ppe_deinit:
+	npu->ops.ppe_deinit(npu);
 error_npu_put:
 	airoha_npu_put(npu);
 

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
prerequisite-patch-id: e29c14650c775fee7e7fa5755614582933aa0b48
-- 
2.54.0 (Apple Git-157)



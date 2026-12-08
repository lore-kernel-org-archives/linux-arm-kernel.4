Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ADB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DycHy3X7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jExKavpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=; b=DycHy3X7VkR7yo
	GxeMoCqgSzMXEfNk2NAjAXQUBXPV8b3mJaYXb35qXhsmktD6i05zKRhi+jg22YTcjE4YPAnPM+IUm
	3cbVlNXth7eaAg+pBS0MrSsKDpKQCcJaR+yyLIEhpxphv2AfvHS5MRYOnrx44HO0HLaIXI8FcLsSd
	gSW6XgUycKXu290CXpxvGTe29oz1DtzQL/IQygp3gN5bUgVwjAGkJglLLVWnQ4GyAWM1VMDJYb3Wz
	ik80PZkLb3ZitxYkQe+Azowg0GMChv8z8fHDocGAkQO0OphnlFgCAxmbb2Bg30f8wlT+JmIgIPL1Q
	69d/Wdg4hGeIh3HsR1dA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBb-00000009r1t-3QGf;
	Tue, 08 Dec 2026 17:41:07 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBQ-00000009qvE-1CE8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:40:59 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f04e3bf46dso820165ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751653; x=1797356453; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=jExKavpCD9oLv2HNBamzW5pAJm2eDbaYKUAjoN7ReOa9eEa2BwkYRwOBisW/4ShK7d
         hUnCwh4K31kj368Hf1/uGLxH9SiQVUF0/TZmobSd2yqxuuCLcwv62vkTnp/wUxnpdLQK
         WuRMpqtWGGwtRlwg4GRV5PKs+Ij4R+MVNmr9C2maKEiRu8KWSVc4pt4bleqBIK7dKWEo
         d7u8IHpEeXB720AtWfIZNV83mQ4eBek6FM9JC2nk5EjqspBcGUAmHrkOrqY/0PoP4Okb
         WJNuBwLElrEIs8HPBg7sl5jDYElL6ExEnkDWZVTmDAkpGh8szfOHW7cTf6/2kuR1YBYo
         9qBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751653; x=1797356453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=HxV0iHRIgS8Er90TIeP98aVZAwLynv7cSbTZmjxQSsTEZEQ7rvfD4Chlg12AV/C+VJ
         WrMgpysfLsQ6q1FMroJoxuYLtuLPO+v8dEfnw+mDFI6Xs96TMBIhReku4XVwP+VjQjeT
         Y1fw+Jb1pLp9kuYhyQ4J35vZGYgdGj4mr7fiPus5NRy7LJMVzCzWlAUL/vhQh3Oqk6OY
         NTDmz6a5V6jEdSA5NQAFQkx9b/KENwEJtgConSBh8sqymaywq/DeHXh4ysgRAxDwr08n
         rmjEUnrfAB2TRDDLDhwteFnNhb+sa5LyAsXoOcQSRdXBS21u1LabEVYkrGdUHBQiWENe
         qEMA==
X-Forwarded-Encrypted: i=1; AL+hErEDLcLXVphKHtFWSrlMpmiZSXZVx15fR7SQxwXCYRMAaszZJAjjVoWnseMttjEVQb+n4EJu8thZWv+SHWZxe1nQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGL6RVsH+X9v43M/JUtN9CcQuA6pnD0ChWzBlESrbziuMWwJVsw
	tdugXKLmbHdRXW/zq4wVjVA7bp5YEAQyoGfQt1sObs5OqXQ/2iuf7SA=
X-Gm-Gg: AZFdTZeIA4oyqNClcXwtl4/DpvIcMBq21Tv/A6F/crULAyTj0wC1ed6HoVyABKKQbNQ
	JlZKGYLlWPqysTHoZp44abxpsKWlBPLEn1jysukWY8OqkQmlfJ4G1BuBQObyEADCf4x2alTBCpt
	J64mchsdLyv92EHgwY/qjHK9sP2encyGUHyxp9xscRc3ATRjkAbk4ajkU6xpcS1AZMqsnCa4Mmx
	4UZQ8qzzEXHzZFwZl582yvwz4OEbpEF1gaCdWPHGhY7BfJNkBx9uTCMU4qG9Dh2NywrNunlFt6v
	w/KIfYD/a3vf4/Q08BmQrcgrYN+wOFbSQio9UR/dZEW4bkYd9GbxaNVwdQjgsKXPGBvHavQZUHB
	hX444EzuRQpBOrOKP616aQ6+Fjh/OS4mV4LPN+ucZ4Yklw0eNDM2TvAf/YoQKnc9KSX18d2wnTT
	iwckg4MxPDi6laoMe8Towpy0Oxm/YvRCAR1GC8tRMr95hjNLartSv1W92R1Ifx3sZLiTL2XixfA
	gagUJwBZm7za1K5kJ+7g8LCVDiTX4I1PQJ7/Tn/VfcBI0PQ4jhSFSAX5kmZtDJQisOhh/VF+T3O
	UW6G4S9GyXYdQyefsN5gk8+bf5Ehf09COaCVkGs5GH8fDGB9Do+D73IwJW6edAzW7yQd
X-Received: by 2002:a17:903:41c2:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f1ba168915mr150176525ad.25.1796751653346;
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] dmaengine: mediatek: mtk-uart-apdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:45 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.1@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094057_032194_75AF26F1 
X-CRM114-Status: GOOD (  15.15  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_uart_apdma_remove() calls mtk_uart_apdma_free(), which deletes every
channel from mtkd->ddev.channels, before dma_async_device_unregister(),
which finds the channels only by walking that list. The dma<N>chan<M>
channel devices are therefore never unregistered and their
chan_dev->chan pointers are never cleared. After root unbinds the driver
or removes the module, devres frees the channels while those devices
stay in sysfs, so any local user who reads their in_use, memcpy_count or
bytes_transferred attribute reads freed memory. The channel devices and
their per-CPU counters also leak, and a later bind that gets the same
dma_ida id fails with -EEXIST.

Unregister the DMA device before calling mtk_uart_apdma_free(), as the
probe error path already does, so that the core unregisters every
channel device while the channels are still on the list and still
allocated.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_ARCH_MEDIATEK=y CONFIG_SERIAL_8250_MT6577=y CONFIG_DMA_ENGINE=y CONFIG_DMA_OF=y CONFIG_MTK_UART_APDMA=m (object only, no new warnings).
Not runtime-tested.
Trigger: on MediaTek SoCs with the UART APDMA node (mt8183, mt8186, mt8192, mt8195 and others), root unbinds mtk-uart-apdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

Arina Kharlamova's UART APDMA patch fixes runtime PM accounting during
channel allocation. This patch changes driver removal.
https://lore.kernel.org/r/20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae

 drivers/dma/mediatek/mtk-uart-apdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..d1d3a3a20fc1 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -579,10 +579,10 @@ static void mtk_uart_apdma_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(pdev->dev.of_node);
 
-	mtk_uart_apdma_free(mtkd);
-
 	dma_async_device_unregister(&mtkd->ddev);
 
+	mtk_uart_apdma_free(mtkd);
+
 	pm_runtime_disable(&pdev->dev);
 }
 


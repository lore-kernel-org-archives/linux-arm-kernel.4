Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C9D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yICDhEkW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYtfMURD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=; b=yICDhEkWiyj3Ml
	9irw7CK6QBRwZOLDQQIt97jnAAb2nTBVa9M8a71eFK5vKbKZ7VelCHEfdk2vSGe28wqEzawLPnDxE
	EeSj50F9+U/jS4D9jk8+usF8/SHY6FYLX4zLqYDYzAU9Ymm2UrGnMq1c3LkLjYLvo79Ka3r7AWBkK
	JduV3MVRmINBUjHHfhedDnSoZfUUc51gRt0bLgWcUDsxujO35egLHCpEBohdATv3HmkPJPu/be8z0
	sb6z0xyMac9Xm7UGKRpa4NGlJaQfheMR7O8VH41p/3qJVPpSGjxQIFx3fpPg0Fu49zkhcK7HmUI/q
	XxAjVj1+CqSFvkGXbVYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmT-000000047FP-49m0;
	Tue, 29 Dec 2026 15:06:29 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmN-000000047Dm-1TJt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:06:28 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so3794323a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556782; x=1799161582; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=PYtfMURDlmrmkC6VnEEGsQZMZpDzsSd9KBfJhxF6CFQP9ER7EqF+LvfSlny0qkVw3E
         91fUkNeZhlC7r9fMa1VX6RBR2EMl4IxGYg0cOUbNegZaX+h+MeiqKkdaex/RcAVpHP1/
         dcl4+aT/Nemd6xFG47siFPqPdzBEMuCSarlnEGiAQS6Lq3uJfQEp0VCr7sB06otPR016
         35BnExVtV+Tw4Kphkfa3RVY4mKozpAOugNQAJs/JvI1bAnlAohB9IoE/VuUc6jkxCrQf
         DbhMaMNPr/AI+bQLujhkSLSFLRt6MWYANGi/pJ45jYvn5nw+m1hsJZnVrAVxDA7qW2Jx
         TqfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556782; x=1799161582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=bjRy2o/Ffp3ELCj/rtK6cmqw4xAewzRhAdXeZE9OwGrGVgpSKED5Vx8C/ec8fxhuQh
         t9TNhRRstiTLpax8YayR9lwlOXjvPeLSZYYumhyA+fIZgRHqOilg0uwkop7HAyRvVTUj
         jwrdBptZsRiuLclR8hIdmJzV0WEprDa82Pwbs7t6fffhSkRSpR+TvN9mrFJwXBDYrVQa
         ZDgZZsgQX6IqJOrvcD323Jh5xoML+DZJriNowoINM5nEZTpAF/ahKGHRX0y4icxbPX39
         SJUX6XjeRq8CeIROUoMi7E64s+cXcG1CKaUeoDpG1pZbGaE6IdW96vIAU0LkegT8QGQk
         mfbA==
X-Forwarded-Encrypted: i=1; AL+hErGSl5XX0JILugxikBpaQr67hvU0wKLxFd6qfxHwuoa/iozJMNDV4ZMymobsFihjyrlQf4CxykGifmEjuzxgjna8@lists.infradead.org
X-Gm-Message-State: AB4q+uFDBsrR+CGh7F/+OlFioc3TFxOLYjbtSX9fKowemE4mS9Wu6uWq
	rneHUJ94DYn4Jbw+/ekpmLt+nt90fKznXFvLzal+1Q2tlnXA8vyX7BVb
X-Gm-Gg: AZFdTZdolNbSgVFSYKX0OCHQdhtYiXRDr4FXKpzA7HyWcfOkvYul8eVjOmzDqzXyRHg
	S8x6Fd3QYb7U6DpmVJA2+l3xTmC9zQt3kjLZCANrVH9dcerFVfSUHeMGUB76h7KrxK4UzTStrae
	T8cQ9TvjGNCwRbjSTXtgfZEMxaR2lT/tLChQPh6XsY3XcM7n2MrAdshBVGPE6XUnhrEKxh8fbh7
	wGajMkfDdZZNvXEquZaxHYxd7dNquEPYuNkzJAeb3CFN70HAey7jRFDEOzKKr+ORP2x+5ebv+59
	Z5t0yVUKngmZ8UdKSkiyfxngLK19IzgM2afqkRAnfi98XOfTrCL5958vgmKx6L8hJ000IJKkpwT
	1xor0UpsQ0C0oUSbotDfvlUqC6mNDavAnS+noo/WpsmplD7dr/eAfrgIvsmX1YU4b4H4B9DhJao
	4Fkb/nq2CSPFm2xeE9wpQBM4G+usSb2uqz2EXxUwlgKAvvR3+WXm40sx9mI7EM2UTNrf1wGeEq6
	08JN1nc3i/d8UIrp9fAFOb3U4EvIafTpGggN+qS4Z/wU7+MGx7ciw4XInsZ+oetaZT1cOFjCY4V
	g2/tanLKEj3/d4C+J2rj8eAC0zCVgELeOVwo8k7APELX4cSVTHk=
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr13390749a91.10.1798556782288;
        Tue, 29 Dec 2026 07:06:22 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:22 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 21/29] dmaengine: xilinx-dpdma: kill vchan BH on remove
Date: Tue, 29 Dec 2026 07:03:53 -0800
Message-ID: <ed0f4b7bb12ef7bada8b72f27177563b8e415810.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070623_473878_591D2D0F 
X-CRM114-Status: UNSURE (   9.14  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virt-dma now dispatches completion callbacks through per-channel BH
work. Cancel that work when removing a channel, while retaining the
driver's separate error-handling tasklet.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/xilinx_dpdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/xilinx/xilinx_dpdma.c b/drivers/dma/xilinx/xilinx_dpdma.c
index d9a3542c4531c..7e147ea11368d 100644
--- a/drivers/dma/xilinx/xilinx_dpdma.c
+++ b/drivers/dma/xilinx/xilinx_dpdma.c
@@ -1685,6 +1685,7 @@ static void xilinx_dpdma_chan_remove(struct xilinx_dpdma_chan *chan)
 		return;
 
 	tasklet_kill(&chan->err_task);
+	dmaengine_kill_bh(&chan->vchan.chan);
 	list_del(&chan->vchan.chan.device_node);
 }
 
-- 
2.43.0



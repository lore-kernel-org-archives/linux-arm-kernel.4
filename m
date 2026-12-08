Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C01360A2630
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oT3dzlYq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJwyWqtH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=; b=oT3dzlYqp+A641
	vvWnCVL2JDU3x69Q9/7a1SG6EknJIwXvDU2dQPgyfAWTh60eRIlOoaCPNqA1Se86X6ckOty7gkP0+
	mdQggI/k3BjKd2TV5CGI31L4rTAmGKZQeYyu8rLzXGs39b4Q+dq2zjferuaaeLnarEfSSBqkEqs0R
	KxramzwnnCRfoHfnZaRBw4MTUp8IMbD2AHsJBOFkmrSaQlEDoV1IGTOQV+Uv0TPBGj96pr1H5R8C/
	UbZx7tWfEOeLcco4ctdWUueJqnfYIBVHZFRFdfXn/6oKd5z3N5S2db1XHpCRN9xGRN/jvU+svh/+Z
	ahyOAxy+sPp7Vm33omLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1d-00000009NhV-33b0;
	Tue, 08 Dec 2026 15:22:41 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1T-00000009Nar-4ATF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:22:35 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso813619a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743351; x=1797348151; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=iJwyWqtHtYA+0AvBV5wAizp9/x0QBUZqwWEa1uKXDaO5WQVzMfbAB+vrO1qWdOfd93
         SI5/0oTigKbqV71OqEvrxwTK3qkZd7PzDk081rXzHeLD2DEE12LFnqhXJ7U1dz3RqLkm
         FMZYFPFBiHUQpi3+78Fh0mAGCtRqpHLmx8rFeAn+W0LRJ3V5t4XzOF+IM+U5xBdJaSul
         x9tu7nYLMj6N3/ettvtG9LTGWtn3QO1I3/yA2wRqQnFam5wGIuB3RQpp7bUgXoiWjRUR
         1infAiJ86Xgk1MKJA6KKq0E80DiFXvjr/g0tYn1rkonl3IgyKQayrB4CA4uUGFj2Qn51
         xBJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743351; x=1797348151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=2r9CR3KBNluy0HaD2/cx6kFr4dObn7W5PDAPYdbSf6bGtS9HnQdZ3e8eDhLHkHq+eV
         DdzlPy9+x6EeYog/8GwUzwtA+2HrcbN864CQvxaQHLbetW5j9O1050nbU2DppFVXTq0L
         S9wDzguCj09fl517kwqzg6k5shnOzaYDub/ZReZFH3IOlXWfPzcCJc/QhbcS4UZe20og
         Zovuo9mhnEquXvEaWbpf8VTxgk/fArdB7RWPSxWDFWWnxkhgeEhgIFLJkPm2hMnx6gV5
         w0n+lkxhhGlIFFRDIS3KSTqQzKHzpfjALyjhl/Y2tPm8WLLgcjZSvVPiHzyn1U+ulQGm
         pdfw==
X-Forwarded-Encrypted: i=1; AL+hErGtnZ0uxKYf8ObkyOCZ/8+9XMFW8xrRQ71WW2o497PeyRzIYpDkqkvKrXexA/Gc1r/nhBjFGR62+jub6mWOGrVM@lists.infradead.org
X-Gm-Message-State: AB4q+uHEffgOPbGMidZKFMKBfiUhsIk77vCe+q/vJf5p1M6EHQvE5tCw
	ziYTZ/oD/97SGltygs5wxpcXq1nvCYQNsEghGwvAIgXBZFcTGGtgw/1K
X-Gm-Gg: AZFdTZfxuQa15OeZ2XxL0WNiRqQdZAC3d+m7BchNSVL4UjRQnygjXitlnemmMx1HL5H
	JeglcOsKNc0XKgciNdOEoNHfzp/lz+x9RPhUEnwUPPN8shcApdZaiSIkN/ISPvTeo14GoXMCmqF
	ZDByxOZmJKJBW4ioYcelpomCiKXvx05kfIDixAKV/XcpBcgZ0EuwHKYXuTG/mq0JrbageMzZIYE
	Sp1WPCc7ZFo4qH6MRsAaxQzIXaugo33yJIK4YlH2Y6CXgdZQSXlwkbVw3o6HdE5gG3JkoV77MB9
	e6FR8+Hd7MaW/ABx64wHvms0qKwnTawqhqlWcuCY4EeOKg3tV5WUhiw1dnDgQSfkDVjlhBs9Bw4
	fcPuhkhywbzyTYFLx/6eJnRbSrqdRCwmSWEacHitBU4PmBjH1c5V4JH7UosXMFkprQEYKaVQLG5
	p5omrOUvmwbj0jLoB0RHMfRdtru24/I2/K1o1ebF+Rs+E5Ws4i8ul+oilNSnNhpQYO/NKr8NnWh
	rmlJMeSkUTtKYwoGB8SXsv8s5Zvu2SrjI+WXVludGVHHmvyleycU/ntUa7XqwTk6LekR2Q2ucwK
	1Mlmwgj4mYF/qcFm3cjTi+6gfWp9vxQ=
X-Received: by 2002:a17:90b:4990:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b84bd0d7a9mr1723941a91.6.1796743350823;
        Tue, 08 Dec 2026 07:22:30 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:30 -0800 (PST)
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
Subject: [PATCH v5 21/30] dmaengine: xilinx-dpdma: kill vchan BH on remove
Date: Tue,  8 Dec 2026 07:19:38 -0800
Message-ID: <47cb023253f47117ed6846fa793590c30671a18f.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072233_439823_5836D0F6 
X-CRM114-Status: UNSURE (   8.84  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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



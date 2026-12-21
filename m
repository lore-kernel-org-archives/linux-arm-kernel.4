Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4FE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 01:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtOgjJRV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FM7Jc439
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=; b=YtOgjJRVvWkKED
	LPVMYtRnMOeq1eWyx9cGDFywMjNoRELs9xdepKZgeXDU11ucnFIZgmdK942zlgwxN+BWTNnnTokPO
	dDmzPNdLMgswgTHdpurIKttpqC7lovUA2k2I4i/uagqHn+G/QjqirjPB3X21rE8dRHVFYJFlv8g0F
	5StiS7JypJzIwsNUpz9nj06NcoxByS2rQMCeKI2uZZnjQveYOOy8hyPIVNt9IbdOW9DtEgpHNM5QJ
	lyjspmUAIJyb8pL/YQPuumCs/rrum3/ID71xXpJ0UzLlcN2Wtpns5xQw6q9aCjoviZk290DS0nt+U
	InNqUpQaRsao6xNdncjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS6W-000000071jy-1uHz;
	Mon, 21 Dec 2026 01:22:20 +0000
Received: from mail-qk1-x72f.google.com ([2607:f8b0:4864:20::72f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfS6M-000000071ge-2sLs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 01:22:12 +0000
Received: by mail-qk1-x72f.google.com with SMTP id af79cd13be357-95302c86c24so92548185a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 17:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816129; x=1798420929; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
        b=FM7Jc439YiGSsqbEVuqoP20xDLfaS+/CymaOUH7Vaa38X6n7QQSGa03JO9O7INBCNA
         qRrIbmn2fPLdpyRlgojkWdRvyx+Q9BBLX1wTkXsqRLB5NHEU3czkRBHjUoP6SGL1sGAl
         QZFiVeKRhNCErioRRqbbwC2l1r2y3fGgKfsFkkIB9UUFsY7yQ8KqSrdRwF9JztzafR7s
         tTkJ92zhCsnH5gFveX2z1KTAgZncKmy4S4rBJdKQEXcrnBC9vj4Cs8yW04s+Go7TD2j5
         HKtKa0aPfJ+eO1C8YzDVcwBABPEQdY51vVOH9L1JMqQDDg9nsNUH3veopxyre50IXuNu
         sL6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816129; x=1798420929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
        b=PXsDdTZmcFqmDcIMvhhwR5NF95PgCigh20W4djgm1LdVR7qCfZDqJoQBrBNWLM532L
         z/9EUuZPkN3CJLEl7NnSCYo7DPD2YSVwqurXxqQpbnALWcvx0Ju/0X5NF8/sNsR27uET
         a8fGEeMFA+LESO9veXDsLXbkZW1cg5XVTy/aTQxVyHCVMKL7eLJqnBGxAG+w3mgsu32P
         lNPMHjimwUH9JAcW4xYgE2Ik3eYwIRTTFbfFyt/AdgdQ6jXIoUnIttoeQM+e6QonK2Cb
         aZwXjIE4aolP7T+Iv56Ra1UOpoZkMRfq8rRyYni8acPzAApr9Q5beTlAou2xxx1v6aJU
         FbvA==
X-Forwarded-Encrypted: i=1; AL+hErHqhcwxWtK+hbZeDAj9yGEhOXkeA7ajL4dHZRqwZiWb998tfnIkEnb6rdBKoVhTkG8hbrzC/k13npifLYXpEZ2c@lists.infradead.org
X-Gm-Message-State: AB4q+uFcCAsthm6/1uzBZYwuCNI0D2CWY/Lj9A5YjBdrTRm0IpJaFWd8
	Ziu0p2mEy2IriYo6jh+rTXqk5kj967oJvAPualRyGOcx7/Mu++8l+UBJ
X-Gm-Gg: AZFdTZd5O/ik/sfKK1W+FOBEJreKrfUKbs6PFTT11xEd54lRiI1hn3heoAHBXZDfBtD
	dsMlw07s5dMbx9yBTrsaeGTeH2h9k3DQNTL0ydV3mvB+Jx/z535PtkXCDnJEyrDBp4CweKr5Zhx
	Nb+8Qw+CtP3lQCyVgZmw/6OCVrcPzN8ZTM1Hl9RAohZEQnvsG9k275OY1I9wVtAWDwK11kGGHK5
	3R2xr6wyi5ksC9FTE4p9Y1yoPWp0PHCWH3QuNgnEhTQf+i4vs5hssk0S3sbRlIHlpuu8PXOaFmO
	Nv2CH0YdgVhtXd7Iie4d/9MYBXz4jQgTBkaov75cBfBbPTx5U0TegMBv/9LAWZpyUaj3pjckA27
	2L3zxh/rFyKZjHkEvYAoE7BoqHPcia+G4q3wsWuyGowWHMxiwU/CRATCNJ7zNXw1P6iqn7W5j6M
	Ha4DuAyiTlvnrGdnKrQe+a96he1aP/tTmI6GJh419JoMDKJiC48IQXfiOdH2JvtKbyVqnhNhLbH
	ncry3ZKTqqh0jWonFju2Ph5rc7K1Irz69rDtaZTzypC4iXzDrbckGZ0rMu3Wq9ok6tWvB9txe57
	24noHMO13RS1y65f2iU6rWaDVT4MBDWtA2tGhT5Xm2O3uPuiXBghn+QSw4blKeKEyDyLjIRsoqg
	v+UWgN3bCD2S3tZz/WmLDhG4MXsIHJiUSxw3yY03DtzkrjZc9vPk=
X-Received: by 2002:a05:620a:4005:b0:94c:b159:dd2c with SMTP id af79cd13be357-951df239c05mr1110474585a.81.1797816129457;
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: stm32: dcmi: wait for the irq thread before returning buffers
Date: Mon, 21 Dec 2026 01:21:55 +0000
Message-ID: <20261221012201.22580-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_172210_734975_C2D1F484 
X-CRM114-Status: GOOD (  14.32  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dcmi_process_frame() drops dcmi->irqlock on the MDMA path while it
keeps a pointer to dcmi->active. dcmi_stop_streaming() does not wait
for the threaded handler, so it can return that buffer to vb2 while
the thread later completes it again with dcmi_buffer_done(). The
buffer is completed twice, and the thread may still use it after vb2
has given it back to userspace.

Set the state to STOPPED and call synchronize_irq() before returning
the buffers.

Found by static analysis.

Fixes: c1cde6574715 ("media: stm32: dcmi: perform all dma handling within irq_thread")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/st/stm32/stm32-dcmi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 53857f1aa..72a9170e9 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -934,6 +934,19 @@ static void dcmi_stop_streaming(struct vb2_queue *vq)
 	/* Disable DCMI */
 	reg_clear(dcmi->regs, DCMI_CR, CR_ENABLE);
 
+	dcmi->state = STOPPED;
+
+	spin_unlock_irq(&dcmi->irqlock);
+
+	/*
+	 * The threaded handler drops irqlock in dcmi_process_frame() while it
+	 * still holds a pointer to the active buffer. Wait for it to finish
+	 * before handing the buffers back to vb2.
+	 */
+	synchronize_irq(dcmi->irq);
+
+	spin_lock_irq(&dcmi->irqlock);
+
 	/* Return all queued buffers to vb2 in ERROR state */
 	list_for_each_entry_safe(buf, node, &dcmi->buffers, list) {
 		list_del_init(&buf->list);
@@ -941,7 +954,6 @@ static void dcmi_stop_streaming(struct vb2_queue *vq)
 	}
 
 	dcmi->active = NULL;
-	dcmi->state = STOPPED;
 
 	spin_unlock_irq(&dcmi->irqlock);
 
-- 
2.34.1



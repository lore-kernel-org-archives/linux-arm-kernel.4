Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D90606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2EF6lgb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5W4rcXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=; b=E2EF6lgbvqOTWH
	QrsXYDRwBAOEw9QcIuNbqakoncapVghRJKAtWZx/P51fDhTW0psMigHrYFAcMgkMD2ziTv/MTsBZN
	6IFfsaD7AkTW1Z42ZiNZWZGavcSIR1rfLt0wM7pcXIEjGngY9UgiOytTIszq24Nwr/4tG670BA3TB
	3vcKH85zWQVZi5dl4wMNqNuE6wq63iuCE/Oou7L7bjMdbnLJ1I1UFBhelcX7LcN9biVv1IZgJfyhM
	dIiVwKI+xuoMJGYOOVQOaXLTt3ywzBfrlZLUjW7TWKBerzQfOY++8V+TsHYxRGv42M1qPOsH0p0Lq
	TyY8ohZWnVHKhvG6qUdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRA-0000000BlvH-3Uis;
	Tue, 15 Dec 2026 22:56:00 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR2-0000000Blre-0VTH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:54 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-51f2e9e6987so1126642b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375351; x=1797980151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=w5W4rcXaFVEq1J96TJ/MSvlA61Fwjy+nhTfsklvYrbTxsfhxTzWCkX4J9CowlWsY7p
         Yd16AZAssw9rfEStvvZ+mTrLYbN84jjJ9Gdc+2vuybpZyRW1PQS7rCBWNhb4pNyLj34A
         912LUx3l5dTdcFWNTaWtn2EE7XWsHHF2dqAJRI8BTqcYh44ElJHZ49IKq760v6eJplA9
         IA/6f9OZzf456iIUOtl8eGe0OTnXFQTHW4EAGbwsFcjT2lOunKiXiMYxhCvg6kf6fEla
         2bGQgQqm0YTzOb3DXZPhLYNsEw/X3Q80A2ZSDQzZFpGQq5LZgOr1XAKFNsvYsa9lqvjm
         kCsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375351; x=1797980151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=LRGUh4rzldBJ2zKDKAMgnHnaqLX+eyDnIH5lmsZiGTqYfjSljzkRIqPPtmRZg14mga
         vbWlYAkIlWOOtT4y2JzZSbaOgrfOrSLR0OTRNOHcv1Lcaj9InQDi/LzJwR1rdXNVaaS6
         XRGRt8ycQ1ZikZUVvY1CJipJ5c4SkYEbXV5xfsq81oKaBNdCzb+Br5DW+MnLZz2s/9qr
         R2OVz76vwhx/1eCpF+v9OzPXmtjKi9hbK2fa12Ael1+v65z+ute8LUtGb2qsDa1PqEKT
         akLtLFKrBcmopx8fXeYCKvrj7QWnvDVFDhhDdVhK9G6/pDsoTFsZNZoMBVGNCrTH8fOl
         AffA==
X-Forwarded-Encrypted: i=1; AL+hErEqhkKPJtXhtP7IXr9YDa9K3bfDaXY43hq3SeqVy6yIXau6Qz9aSkgOVLCgfNf4CprJQG9E5iPGEF5a2Y+b5B1O@lists.infradead.org
X-Gm-Message-State: AB4q+uGyLJh0+3nqwvNdU4lClEjgFpRqcj1KN1HQI6f6eMxYHNMVOT+S
	iFz9Ej0rmFmMb2mFGacKjK1DF60TA5eHZx5H5Ks0pLdlHEIeMBrG6xNA
X-Gm-Gg: AZFdTZefJ9B4kFoRc4IPJjMIbl6jd0kIfI70ER8SWG4s+GWUBcl//Bp5FvKb32RdZd0
	u8QFa1DHNFl5e1XdpXGIdQwKo2EgjBJ+RxoeNcB+h96zluxxvUVV1Slq3ylzeaPR1bFNqpTNeWK
	03Gilr//S4EVZkkoLLSG9Q5DVJZvDxQRaOmwTE8NUfB9joZfhfN0uS1LpEb807BxhhNVa4rQP+O
	AmDWLv0NUzQ3CDKKu9lKwnSMyE3hv5bzTiYtTLSRpRGijvTqQ5qmtiPIVg+69CaePZ9NEBDLOZB
	RduDI98MvzrZ3PcmmT0/xJCw4U5DXnCrzycF8uKb4p6fhFMKcpVg3WIIfwAk7VmGKYrckBY3oFy
	Fm+qISxvxBCARQjCYOnOt3ebMvr4NJX6/UxwN7Z68zjygtZQ1tDW69JpNFqRZt14FudKnp/G/BD
	OGk7ORiJlWpci7xixptecUtkHPdqEK6SOF+f4WPYX7KvYrJG34YSzMQTM3o0k5tTXdW7nuf2DG7
	r5a0GmdFLS5Pmajm/WxDspGJoZP+uIJfH5gQVdpKQZSkvVCZeIPHjp5ZNosnR5eiiBw61nuUlwT
	/+RMdEWo3nVEARIT835yMxcYczdf2aAiSmtN6aFZ7KvB38C+vd3D2AOQkAj31YZ7jtgWXGqpDD9
	ejdKI91YDMUuWH2IeumR2sPwqAbKQ8DByAJI17laPutZo6jz6J/q2WTAXSWYK6bNRnQTOqOblX8
	RIGpBs1R8Xygb4tc7sY4GlAwW6ob6d4n1miUiBHOsACcxaFoD2lvRrFNtVFxLYh9QZqLszqjg1t
	XNumTyfzoxN9KHrqg++moyRI08=
X-Received: by 2002:a05:6808:c121:b0:4a4:64b0:bf5e with SMTP id 5614622812f47-5824280957fmr196492b6e.2.1797375351027;
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:40 -0700
Subject: [PATCH v4 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_145553_049847_867EFD25 
X-CRM114-Status: GOOD (  16.58  )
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

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed
descriptors. Retain the active cyclic descriptor until synchronization
drains callbacks, while returning the other collected descriptors for
immediate reclamation. The tasklet remains responsible for descriptors
it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6fbee63d0e16 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @retained: active descriptor which may still be used by a callback
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Submitted, issued and completed descriptors are moved to @head, except for
+ * @retained, which stays on desc_terminated until vchan_synchronize() drains
+ * callbacks. The caller may free @head after dropping vc.lock. Prepared
+ * descriptors remain available for submission. The completion tasklet owns
+ * descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct virt_dma_desc *retained, struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+	if (retained)
+		list_move_tail(&retained->node, &vc->desc_terminated);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1021A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CAsjQ09P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXbdKKOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=; b=CAsjQ09PGkoJGf
	W3TB5ELM+fF0srkHQuVJe07fj6ZnBvRG4dsRx3g6zRJyQIvnIEbtdA/4J6q97ww1peo5nTUwGGGXm
	ppNHii3I5Uj+LGrr/+MtChJq4viPrSiSLYB1Ph1w+SKwkFoUzx1htVAtPVQFWqwKZCAt30BZEBuFa
	6xMf+Kuk7Bj2YFdjDTZ/pbnj/ae86IKoMvcP6LnhSfRiK/x0NgjU8ApSxypTNDidfk9d+Fo7pN1yX
	79skDd1+WgQDPNmL8yfe/IjjBW+QWVyX+ojTFw59F+ZExk33lJgQ/VwUcB9cDTvjL2tdl0LCONkf6
	yY+W4Tkd9225A717YQuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomv-00000004GlX-1f8g;
	Sat, 19 Dec 2026 07:23:29 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoml-00000004GgT-0ZD7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:20 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-865e37abe77so1801748a34.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664998; x=1798269798; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=QXbdKKOLrsVM7f6rJqXAjl2PL/2+yVyhBVTtwLd5u7itKlDJJEP/+34qosevXPzwsJ
         dSXSItBFmBs/jd6eQ5iuAyyPmcvOCUdGvQ/S2+J9FJd3fkWb1GKYKKFuA06574pf+MR4
         SmCXVcVIjNLbe3dXQhfACt6mDKULvzVe4V5Fde50gkNg0fa5U2IIrZoimNAeJD5F/VQc
         sOjLAKAdvh0vDn4llZIoGbgGaVS3KL7XaErq5btQC5EBCgw0H/ej6XNUJaSYEMnau96h
         HRaCTWLd3Lefl/G68ebrIztQEk0NF8My5ksHe7n75VpMa5MI6dVOE8C/cmuQ0APaoVCl
         t0vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664998; x=1798269798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=Mf5YLpEHmUpo5+OCYD+rg38fCliLJBTucDEG36zTS4FiDNy0CzLaZGG0KvscdRLo0g
         +lduIVVwjkXMjKZ1Ujv+aYPA62wYxI98U99w2H+ClgFi5UrER/pRJEoZycr2M/RvPnhc
         f1pUI8mCdXBkrkMGiGy1zE6VhfUVlkERM4N4K1LrJNJwIRf64PvPUBenwkzgUAwuu6Oa
         w81YQLGvltXCzmZQjzbYkMYrKdAd0huB2s55/ytDHaI4B+jQKUp4F/Orh6sy5lmAmuBn
         raczlzPHbK3kkZJQWQ7fvETrdRdVBhI1/qT/v7AMidp+8SgI1G96fC0mOwFyy0QFgVon
         z/VA==
X-Forwarded-Encrypted: i=1; AL+hErGXMZdy+A0puJHW90B3lOLZp5tPPL2qIy2dahMLOJcu+SN9AcNl9JyQnjxiVl+1DfARfohf1x7WgZl3iWDBE2mP@lists.infradead.org
X-Gm-Message-State: AB4q+uGhxd/zkpvVBLCYCWOaNf+P53TKy/MgNL8df3sYRKY9lIW0wJ0A
	6ZTM6xQqtmbmtxxIEGm98Qin+j5qtAR4KfqQApw9V7QoEStn2//VBBN5
X-Gm-Gg: AZFdTZcEZBT7pIYXpbVwFd9SIR/6Nz8NCLELnwZ25IFEUmIhOhof0xDdHev5JpJf7/N
	+fnpRQNRAC1XWfezUN5xFh8XDg5lH9vsyvVJ8YfGhanS2f0uwOnb3T1DAvd1C5tDw6NiVoKaSMj
	JaHmtD1DWlwUzEXRqQFCshhnaByPUmNZ6QEQbpbznS6cDOpiQSdo2/KN7MPcrSngVoE2pj6Q+98
	qxw4nw6KTMicN7R6aJuf6bUNXO08rk55R0lKGlYm3QZ7wVrrOrSPhUVcgjOxunSGIvO8HdgeBbk
	T0RPsaipYd1y1LsurYBIpwOM2qIta5l3AXx7dwU/RuJ5kWkcK2+HirqUqBNqPvhFdZuhm+eaXm0
	wucR1/mAwNMvegqwxzxYQgQlcFeUU1hZpOnnj1wexe5ufpwQNQcX2YL6PbVJyGg9AMIx/swAtHo
	quDvF9Z8yxroIVGwduw6N2OX2IkxyVilnP7zlCkLR89Jp+QuwZOOnfLcb0orT/SM1FN5f3CkkQ0
	wHHTOMuajKlNPlHEJMcR2PUAMp2050iKsKzljto9DuTk3dz8NAc0lk6NcjpdfYqdFHdqDVRmJSG
	MCl7Gt3UzbNP7TQzdOpKEAK5bEsBuuc2IIpJgipaNOnV0EYQrG2zgcMii0ytfB4RBkmAv+MbTXz
	9wklFEfJgJJNpVjvI0Dl1ZLQmlfRMcNrx2d7BWY3EnyYCqmqlVhbZ5tNWDZia3n743w1Pv7QxNJ
	JXmoSNIFsofObkUuyvtqp0h+dOajjeoF4qlO5u4PaxFLDg22TsG1Sr/eiAxeLCC+IhIKarKzvGa
	VA=
X-Received: by 2002:a05:6830:4492:b0:862:bda5:b876 with SMTP id 46e09a7af769-8664ba7cce2mr822314a34.12.1797664997961;
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:06 -0700
Subject: [PATCH v5 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-1-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-CRM114-CacheID: sfid-20261218_232319_300781_D56FB06F 
X-CRM114-Status: GOOD (  16.75  )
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
 drivers/dma/virt-dma.h | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..5d47c330633b 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,34 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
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
+ * descriptors it already detached. If @retained is non-NULL, its node must
+ * still be linked on a list, or have been detached with list_del_init(),
+ * because it is moved to desc_terminated with list_move_tail().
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
@@ -232,7 +260,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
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



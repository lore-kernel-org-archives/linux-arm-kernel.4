Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1880606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dOr3mwL1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEtZx75G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=; b=dOr3mwL1pgwJO2
	pTs+m/KFpjUMk1hMjggOscNA2JLIGpds6iRGhmtR8cXNKO9e2lShJEElCK/j5lGSFRoz2oG20PSso
	ZZONraiG+Tf8XZZva7FuHoZM0ZHt17VA+U2m38opAz6RcgFbsCZvx/mAdfkis6T0u3qitx2DIm/l8
	gKsZfttfBe81uSq4gAEZHsSak+7ZSypgV+4/Tv6w3zyQ4ogIunkeYsLLwIaggk6PYzcIMdke95TWA
	FPzxUYS4rx4qJhPUpJ8EWP5R65nIVLnbRNO07cv+2LgGIh8tzzGGUEFxgeVRUomMls1F7P5SXVCpk
	7sJ2nOlkGbN18Zj3JqBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqV-00000002s5E-2Coc;
	Mon, 28 Dec 2026 21:01:31 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqS-00000002s3b-33qG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:29 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-73d0b393271so3184588eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491687; x=1799096487; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=YEtZx75G3tlGhztKHV/O9DlgtKLGWLYVnxaRsJZyzT3C0uvy+V9XvrUd4TQMEvTlaP
         v5VsqL7Xxdd070Jq9DjoZHFLig53QsHFQ16uD3LPyo5L67PBfsNIlIyrpsqE8kyFPPXU
         THZlEMTfCPUSkV+NX9WMClgKoM5VScyHTt0VyjKqz1CAdv6KbKtQrV2+BpOmzzO7zARh
         fg4n6j+gcIfHgCad1OeMcUS3Zt8blkdTwfULV56BThaPG6mpp9V05dMAE0HPdOYALHck
         N56lPubBYRFy6IZcB7V46VDQT8HE/N0dnM58hy2nauwXwhdY7zNxKfmPaWvPIeU0+PVC
         WnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491687; x=1799096487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=zm3PnKGj9oH10oSB5Dk7tfwrWILgg5bG7z1AMU6CgXECOnzxtD/ExPIaNBvk8wDpqY
         H24F3d+o9aEba0vIl4ttR9QGFb7Uh7uqEYapMUD+yzZWIa9MBMTpG/X9syLxrXr6Pkjc
         Cyp0e6Cpm1fNpOoLTlaOTyN+mrkzNpUyhCp5LqpHzt0sftFsQvQZeZKNfxW1Z5V0Ct2w
         ktTTJl917PgpUS2/xqoqI+n+eVLkgO8RkQ1m5tQf1bFCYvAVkAj8FIQRHXXy6cwPa1YU
         BQgK69c0E2zH/ImnbbN5MElEZ3fBnP+zAkHfsvRnnafVxY6QAyEp5MGF7g9J9W5HfGHz
         aBeA==
X-Forwarded-Encrypted: i=1; AL+hErEBHtEc67T4AtfbfEQsUv2/+vWm9lrd9+AEEFYv9u9YiQyj2BDsMCIyxwJxmImG00y6qNIJzorElNmoY2drJePs@lists.infradead.org
X-Gm-Message-State: AB4q+uGtCmRBDWpc+RQlRyrdougsOzhTmBWOCHUdsb6vvur6ToPVDDx4
	0r6GPVvmIdK+ly/BunXW4E6DqPFQXMCOoSSEFyGWQyiPESlaPzPh+go2
X-Gm-Gg: AZFdTZfrhahvT+X6UThvimrSf1zHhXFqSk7qm+VfWP6pv3GvxOcy5KXNi79f9CdYkM/
	K2SyKvEFBCPmZpSX4Yx5pVf6CdYatpgYfz+f9hHmY8k5LN+hixiYx/G2bsihV4DQWgPoMXegExz
	6lU4r+tfryouGJrM0rhJFbzQPEmlevm/bDdlJfBwxCzTZ7/JdjlGqp+x3E5qMOIJwW9SpmnwsXI
	QY9jD4frZKqiy/bhY8j4cPnbtGyjPXMWkEFAQUriLU1F2dGGIeRuYXcKJmno3mpjaX20nCu7oK1
	k4c9FhzwZlni8rjLyDE5tmZl6eh1BT0owqlki9wGRnuwQej6SZjqeN68+Ow5K5DRUH0rPAMFJLK
	hE30+O1fdgDQs07GiYesmK0BcBnQ4t+cbr5DLArgl+W2sVpYJBkIPeHOAWFEffl2fiH/ytrBcrZ
	r4ndjr//RrPB9yVaHpPjA0kJB3xg/vfwD5H/gSpmegkmd46YbWmPjOqoADlhvJ3iIftYy7ZffFN
	NbQWZM44Zanfsgl0gDqhvwoWmVjNsBimAjKGidU78g5RmVaZisR7Qt0dH4GMbz1ZjWphwdoatO+
	DnYnqohApEclwm3LixBsJCHeR/TzxQYHGBUpQH0SxhKRPRsDOdE9SGwZC5LnCkg4CAOc7hXWOqW
	kyGz+62OZwyWW3EmOat0zIiGxMPWI8JCH8kPm/9ReeWYbR9ipmc0qgCALuRjpEq3KeHW5FhWD/A
	yHdsuYknRFglWgnZvg1QrLf9uDRlsLaoGn5vx7GW+LesbbLEdZ9euTyPJkPjp+Tpy/6Es591dx4
	1rD
X-Received: by 2002:a05:6820:2206:b0:720:c441:597f with SMTP id 006d021491bc7-73ac5715270mr16561240eaf.43.1798491687392;
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:57 -0700
Subject: [PATCH v6 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-1-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_130128_781502_6976D7D6 
X-CRM114-Status: GOOD (  16.51  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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



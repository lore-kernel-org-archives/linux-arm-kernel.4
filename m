Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331C5606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3rFSFLJn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrqcNEtL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=; b=3rFSFLJnS/e1Z8xr11179w7wuG
	F6cFWw02U/tUVu9JLgiruFZBeG8PHadJcAJwH6mWid6WAI9X9XvpA21ReBmxgF0wN+XktBKSmS0wk
	clt8GcIUrEwozassH8wq/2ug970VQhbfb15GkRDmnPTChGQtFDul/b39mjxJW4E3oEvkwbgBTXLjB
	CRw9tcvtGXTylpKUWK2gzVVOrs2BgCj97VkmtEWU7t+YyTUqikH3D/Ha86SlV9m/ZbFFL2Hrdqic6
	95qGI3WeXbPYEsi9lSQYA/9UeFOKy9LuBLavu8gp8GWxhzU1DrNIi5p/1V+XolURe5Uf0Aj7uX9Q4
	0TIyjP3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjHk-000000023k5-0LaI;
	Sat, 05 Dec 2026 06:30:16 +0000
Received: from mail-yx2-x04.google.com ([2607:f8b0:4864:41::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjHg-000000023jj-1plo
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 06:30:14 +0000
Received: by mail-yx2-x04.google.com with SMTP id 00721157ae682-8b4d0c15898so2652127b3.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 22:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452211; x=1797057011; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
        b=BrqcNEtLlmIIkrBAdzAk8KzLDqqkQtT/TUzAt5wgaekb6HsVoJ6Jd/BM22l6YDtBF4
         eeAlBYJUcYVvELdBGKOdFgoECYyFHxS05OzPe06ljbQkaeVhAeir5hEH6EU3SJMx+sH5
         QtpL+Za6S3HBCvINPGfjo6wh2Jp4GcWwuInEA7wKluaIaZRT9IFdHl0/z0P9hEc6vc0v
         DB+YuDl5vr6C2omPQC9PqDQMrrNo0surY187zDTrOTHkYdgE7hpwhk+mQfRWhB0GjJOj
         bl07s0ZrmP+pX5gWQTwlBniKt5tqMWYLg8y7RrPCekzgSzNpCKZ1PBjhFf7SzTSGvxiJ
         64ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452211; x=1797057011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
        b=EFWCAy9N5pFcYo8v6W/U/wiVhxJH01eJ/fKF2S1RBwYCVyakNeOyxR6jjr6Xy6HCgj
         ODtb2DvtgYY00HrX2XXZ4CEvQGj24rN8NleumhrwPHHrOGoJgL11fd4Zq6fULpcyytEp
         vu0R6bIrB97izNiCUswyuAf5WVTaLxkoT70cGKJKvYGmcK79VFYcilxqqbXcSwhTMbhZ
         towImrFlVTzEcbE+1wzI7qqEopP2yiOJ5uRtmvXGWOeQU7mgrO0SzGdC4Kj8tTVoOSuy
         TxnXETB9dbHFZY1IOzdyKdAzCI2w0gpw3v6k0+0c7ZUvdqHE5aHkexU2g0qqiszMf7ws
         E/vA==
X-Forwarded-Encrypted: i=1; AL+hErHMyND8zQlL0XujRORdzx46mQNeQ0B7R65AffiUnZblXB1/44jpRk/GNv9AN3mFv/OIxxVkJgQ7ekO9vHWrkSia@lists.infradead.org
X-Gm-Message-State: AB4q+uGDLoZlY386qyo5nBmJE5yxOU5dhcOXqutzpOiPnulrO2Py2tCT
	6pvkeP/t5BHPYnfNj+ArQSREIaCDkZSuTcosTDmndnrJUTmISVs5jtDC
X-Gm-Gg: AZFdTZcQASr68UTAOiOllYC8/94oKM6SksU7uQjZ5M9NEgoepiQPiEmBn5SM7qNaPE8
	RIqjRp7nP8XL7X0OJvsiWIUFQTO0W9yYkyRsncV0w7FZXOkq1rX03CJihmMnDrTHviQeJ62jk8W
	S8jiF/d+Kmxz0S/7udcOmXYF6+6d8/GbfDnY3qInBvIZQPXOx3LH+aWPzw5uqk38uwzxx2iQBcY
	dBgXrvYcVZ+ZzjVkY1U0lqXFgbKAFlFOF50qNCvwqtd9T3DuoPnkWq9q9R62qJOrnWZjLIjs0TL
	KLRHd0ba8tc8zqr6jXjwHMY073ySfJm9UVA9LKfJG9iN9B2ukAgpv7gapnOrnSp9z3x8YYgPq+B
	i79GqcUzuDDRjj+bG9gZrzk32WdYTA/4MzYyyxwiINgcdBDGHPY0m4LZzPRIx0cM1d4js/QZ++i
	J3lfx8gUHXDCf4MPz7pyol6usCsuEUoTpmy2+fwjtymLybRV8QfS3uBpKd16581jyVILaab/Nte
	6GUoyuK7PjER3O7J1g/IsBTCePdYT+cOOa8ndIFMblGqNiRuXYJy+J2dNCxJsl7m37VcdIVfq+O
	q3pS8CSwYzHXY9IjmJoqTVdZbOVfJD+4SbM2Tr4167tmGWePaRHfsAi6H+VxH1ePfXkTksQ6MTj
	WM6mRgqJ0qSTFQ9SG1SV+JIHLrgxt
X-Received: by 2002:a05:690c:3510:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b660d4b699mr17510257b3.37.1796452211007;
        Fri, 04 Dec 2026 22:30:11 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608668f9sm19557057b3.9.2026.12.04.22.30.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 22:30:10 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH usb-next v2] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Sat,  5 Dec 2026 01:30:00 -0500
Message-ID: <20261205063000.75015-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_223012_524472_83C26750 
X-CRM114-Status: GOOD (  13.23  )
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

req_done() explicitly disables local interrupts around
usb_gadget_giveback_request(). The completion callback may acquire
spinlocks, which become sleeping locks on PREEMPT_RT and cannot be
acquired with interrupts disabled.

Use spin_unlock() and spin_lock() around the giveback, following
the locking pattern introduced in commit 8d63c83d8eb9
("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
and commit 09bf21bf5249 ("usbip: Fix locking bug in RT-enabled kernels").
This keeps interrupts disabled during the giveback on non-RT kernels
without explicitly disabling them on PREEMPT_RT.

When pflags is NULL, acquire ep->lock before ep_del_request() to
protect the request removal and status update. Release the lock
and restore the interrupt state before returning.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v2:
- Acquire ep->lock before ep_del_request().
- Keep ep->lock held across request lookup and removal in
  pxa_ep_dequeue().
- Update the kernel-doc for pflags in req_done() and its wrappers.

v1: https://lore.kernel.org/r/20261205031306.25065-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 39 ++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..2c4e46533999 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,17 +650,23 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held if @pflags is non-NULL, otherwise unlocked.
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Acquire the endpoint lock if needed
+ * and temporarily release it around the completion callback.
+ * Return with the original lock state restored.
  */
 static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 	unsigned long *pflags)
 {
 	unsigned long	flags;
 
+	if (!pflags)
+		spin_lock_irqsave(&ep->lock, flags);
+
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
 		req->req.status = status;
@@ -672,20 +678,20 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 			&req->req, status,
 			req->req.actual, req->req.length);
 
-	if (pflags)
-		spin_unlock_irqrestore(&ep->lock, *pflags);
-	local_irq_save(flags);
+	spin_unlock(&ep->lock);
 	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
-	local_irq_restore(flags);
-	if (pflags)
-		spin_lock_irqsave(&ep->lock, *pflags);
+	spin_lock(&ep->lock);
+
+	if (!pflags)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -702,7 +708,8 @@ static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -721,7 +728,8 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -738,7 +746,8 @@ static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -1180,9 +1189,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET, &flags);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)



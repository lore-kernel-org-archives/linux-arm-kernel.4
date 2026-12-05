Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579F6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 23:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ABEuJN90;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYrVailh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=; b=ABEuJN90QSGNf1IguW7tXbn8TI
	4OK3KdWmlguyf7+Mf6rnaboogGlsidsPJC9841zrKzpjvungTK8GBRRXXY0Y0uE6JyvfkTiCk17XF
	DtoTspylbJwuvun3Bt76OXTTz7R3GfeXdQWuiIWnZaBkdde+l0SZz9dAI65rdXBhM1418WvMESE99
	vTkderLPQ1YmGmGDnVJjx/IEwqTZIWJz/dPvF6UB//9MG1CVhYR7gr1quICkCeVOkGHnQYfFpNF7X
	a8qqmeUa0pR7tTlFVa+UYQZCNzeFjQmFGG/DRx/qTueRxaW3m+SYCTGW+h09C9yMopA0GzzveeI9y
	0diga5qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZz5i-00000002zF6-48Ew;
	Sat, 05 Dec 2026 23:22:55 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZz5f-00000002zEX-3rfH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 23:22:53 +0000
Received: by mail-yx2-x07.google.com with SMTP id 00721157ae682-8b2fc584e77so5646657b3.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 15:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796512970; x=1797117770; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
        b=fYrVailh16zv/TCoxVCMdhOPyENs1RjvfoQjGZsJ3UQUKzTfQyOBEVHp93m0JgWCBu
         RmJjfyQT7+gOHabD7i311X9a4pEwrQrjHyiH6mhHcuIPmUHSDUwR0xsWwyORHvEMiOU3
         34540Ebu/lP1NqlK0fTaR0xWqa5HK+7gy1AsdyGMU1guNf1Ke07wt+4CFinqJ+o/lclF
         a9hz18+HTNPdmEQ1wcjwuS66DhnbRgkKw5J2s/hygJohz2yDnNHfVNQ2J28ZqOfLQFjD
         4J9WSnSarFzgHH/h3uhLgmKQFxBh0Jjjd3t0lJ1yvMU+J5iL2EaYMpJEVB58JTpiW+7x
         xdJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512970; x=1797117770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
        b=GjTEuNhs6XDCqzHqKUtmU0g5lqorVPPOV8fuSRc9wRtxGUwuaFotMEuNNFo9YNocDG
         Q+qgH7b0+VaWbaL6ZzOk1VbgcuV4pzBoI+HcwZ6YLYkaLRtwO59J0YCPmBByQa63TBg3
         GyfIrVmVy68/YBM68D0k/pfmfC2H4y2SpY2imqJ/kDO8jqhIz0WQsuHJ2Pd3EptTI0vc
         AxZFttF4aF1eV1dmj719AC2ksCtN4out6LU2wCROAEWXQ5E94mUt6sQ/7ygy9JOTiEUT
         zXix07usCxQKKCg6vJ3gjbhymkHy3aXQm5oynC25x/lzNUTC6shwDFbF3oo03AMIWhQR
         GnqQ==
X-Forwarded-Encrypted: i=1; AL+hErESix3yPpGeceFI0Mm6A1LSH1WiOEWNXUQTjluceM6/QUovK4hd3hoFEmezp8jhH4nAgjUYVtXdvCcRY8JUDkKm@lists.infradead.org
X-Gm-Message-State: AB4q+uGGBj/5G+Q27eQlPoJ7gdJM7QL6sc6WGo2fs3QkCBgBarvEauFY
	Bt2Smu3wLszMpdlUuVaYIZVbwIzXEEu5miScLqHFYlZyvxnsu0rT6wSs
X-Gm-Gg: AZFdTZegMbXQVnYZC50Wj2v33n2Do7JCAu4S7FLcuCatY7J/fg1TDaAodiweVnpAZdb
	LosSg1wBoqEX+/uXZoZOvQbkMAZGDx6ORew7U5fI8OiAMGMgOAb/y8JpNaxU+CdCYKgMTqozD/D
	C+rhucsbGEtXngtyQlfNXO2KiIYiy7dgkgjX9Llg03ivvhI4vNYP+Lu4QZsIBb7N3oON0ckXqF7
	GTc04p334mOQi/KMvgqeuZc6oHIDe9nSSGhI8CvwOYlZK0ubpdiZ28UOPgg7h3TdlU4W3d0Rt7P
	eNHfke2/Z6EYljG3mP0rcCPnPlAwKJM24ABgdVd/MsBfY4cysV3OQYabpiXKJDNwZtDQXuJ9myA
	HjZDrrKm8MOrcK0HHT20JlIpLev5gSiUP6gL420zq829aADn8R7q1uPKvnkE4nW2p1ndJiLsXMo
	9xnzSzy3s6vKSDCyWXnO4K+yUVN/OFbYuVLtXf6V8oe8CE6lmvd2oIQXp4C22xueQk6J2qfwXkO
	gj1zNcGfTADGsASPFa08sNYDBEMYBqPDEhl1yzK8spVfIPCVOcZqWbXkPp/qpd7YXaQ81zzXE3o
	1Knbj5ZG8JlnwkPnfBoqw6fCsVAd36HO1dXvJj0sdnpbLHxpwn9ULJFAEuJgcfLGISpvoJ0kHCK
	o5d4YqhE=
X-Received: by 2002:a05:690c:60c6:b0:8b3:38f3:8644 with SMTP id 00721157ae682-8b659da7a0emr22870407b3.11.1796512970476;
        Sat, 05 Dec 2026 15:22:50 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm2681699d50.5.2026.12.05.15.22.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 15:22:49 -0800 (PST)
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
Subject: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request completion locking on PREEMPT_RT
Date: Sat,  5 Dec 2026 18:22:47 -0500
Message-ID: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_152252_030563_5ECA023B 
X-CRM114-Status: GOOD (  16.02  )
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

Require ep->lock to be held when calling req_done(),
ep_end_in_req() and ep_end_out_req(). Acquire the lock in the
previously unlocked EP0 completion paths to protect both request
removal and endpoint statistics updates.

pxa_ep_dequeue() drops ep->lock after finding the request but
before removing it from the queue. A concurrent completion may
retire and free the request in this window. Keep ep->lock held
across the request lookup and removal.

Remove the now unnecessary pflags parameter from the completion
helpers, update their kernel-doc and add lockdep_assert_held()
to req_done() to check its locking contract.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v4:
- Require ep->lock to be held on entry to req_done(),
  ep_end_in_req() and ep_end_out_req().
- Move lock acquisition to the previously unlocked EP0 completion
  paths to also protect endpoint statistics updates.
- Remove the locked parameter from the completion helpers.
- Add lockdep_assert_held() to req_done().
- Update the corresponding kernel-doc and call sites.

v3: https://lore.kernel.org/r/20261205214738.93588-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 84 ++++++++++++++---------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..32285d66393e 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,16 +650,15 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held with spin_lock_irqsave().
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Temporarily release the endpoint
+ * lock around the completion callback and return with it held.
  */
-static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
-	unsigned long *pflags)
+static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)
 {
-	unsigned long	flags;
+	lockdep_assert_held(&ep->lock);
 
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
@@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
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
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock held with spin_lock_irqsave().
  *
  * Ends endpoint OUT request (completes usb request).
  */
-static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
 	inc_ep_stats_reqs(ep, !USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0);
 }
 
 /**
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock not held.
  *
  * Ends control endpoint OUT request (completes usb request), and puts
  * control endpoint into idle state
  */
-static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
+	unsigned long flags;
+
 	set_ep0state(ep->dev, OUT_STATUS_STAGE);
-	ep_end_out_req(ep, req, pflags);
+
+	spin_lock_irqsave(&ep->lock, flags);
+	ep_end_out_req(ep, req);
+	spin_unlock_irqrestore(&ep->lock, flags);
+
 	ep0_idle(ep->dev);
 }
 
@@ -721,35 +718,36 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock held with spin_lock_irqsave().
  *
  * Ends endpoint IN request (completes usb request).
  */
-static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
 	inc_ep_stats_reqs(ep, USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0);
 }
 
 /**
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock not held.
  *
  * Ends control endpoint IN request (completes usb request), and puts
  * control endpoint into status state
  */
-static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
+	unsigned long flags;
+
 	set_ep0state(ep->dev, IN_STATUS_STAGE);
-	ep_end_in_req(ep, req, pflags);
+
+	spin_lock_irqsave(&ep->lock, flags);
+	ep_end_in_req(ep, req);
+	spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
@@ -770,7 +768,7 @@ static void nuke(struct pxa_ep *ep, int status)
 	spin_lock_irqsave(&ep->lock, flags);
 	while (!list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct pxa27x_request, queue);
-		req_done(ep, req, status, &flags);
+		req_done(ep, req, status);
 	}
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
@@ -1108,7 +1106,9 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		switch (dev->ep0state) {
 		case WAIT_ACK_SET_CONF_INTERF:
 			if (length == 0) {
-				ep_end_in_req(ep, req, NULL);
+				spin_lock_irqsave(&ep->lock, flags);
+				ep_end_in_req(ep, req);
+				spin_unlock_irqrestore(&ep->lock, flags);
 			} else {
 				ep_err(ep, "got a request of %d bytes while"
 					"in state WAIT_ACK_SET_CONF_INTERF\n",
@@ -1121,12 +1121,12 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		case IN_DATA_STAGE:
 			if (!ep_is_full(ep))
 				if (write_ep0_fifo(ep, req))
-					ep0_end_in_req(ep, req, NULL);
+					ep0_end_in_req(ep, req);
 			break;
 		case OUT_DATA_STAGE:
 			if ((length == 0) || !epout_has_pkt(ep))
 				if (read_ep0_fifo(ep, req))
-					ep0_end_out_req(ep, req, NULL);
+					ep0_end_out_req(ep, req);
 			break;
 		default:
 			ep_err(ep, "odd state %s to send me a request\n",
@@ -1180,9 +1180,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 
@@ -1993,13 +1993,13 @@ static void handle_ep0(struct pxa_udc *udc, int fifo_irq, int opc_irq)
 		if (req && !ep_is_full(ep))
 			completed = write_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_in_req(ep, req, NULL);
+			ep0_end_in_req(ep, req);
 		break;
 	case OUT_DATA_STAGE:			/* SET_DESCRIPTOR */
 		if (epout_has_pkt(ep) && req)
 			completed = read_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_out_req(ep, req, NULL);
+			ep0_end_out_req(ep, req);
 		break;
 	case STALL:
 		ep_write_UDCCSR(ep, UDCCSR0_FST);
@@ -2074,9 +2074,9 @@ static void handle_ep(struct pxa_ep *ep)
 
 		if (completed) {
 			if (is_in)
-				ep_end_in_req(ep, req, &flags);
+				ep_end_in_req(ep, req);
 			else
-				ep_end_out_req(ep, req, &flags);
+				ep_end_out_req(ep, req);
 		}
 	} while (completed);
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)



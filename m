Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD83606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 21:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVyj2P5+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6wJ9H4f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=; b=SVyj2P5+Q6S9/yHSZVd0ksf+Bv
	D85qDCtF073d/xWnZ58hc2yFVXcQbYx4CvsYtMrtIZdpf8YqpahujSD1QYnK8W8TpHxtOVx3gIWBe
	ZZMYeet61/IcElmB93GNrMjl1sSFEafYi1Y3JvbTDJ9h8qTWltXuSrkvhoqIvVEvDu6PuOHsJIlUc
	3wDOAxS7Liu055eV4xFGTHNa4n9Yp//jCTd0/118JZs8WlF6vQensq/1lSZh2UxflLNsXfZm/ONDe
	ZfbKG+fmuigAoCzaImjc7EADjnNQBqwGSW3B/N4w2WP4z2pKxVHGT/OLX4ecOTxso3lVSuXWarn+v
	+U1AdMmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxbf-00000002uSD-231R;
	Sat, 05 Dec 2026 21:47:47 +0000
Received: from mail-yx2-x0b.google.com ([2607:f8b0:4864:41::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxbc-00000002uRs-1lws
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 21:47:45 +0000
Received: by mail-yx2-x0b.google.com with SMTP id 00721157ae682-8b50788d48eso4973027b3.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 13:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796507263; x=1797112063; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
        b=y6wJ9H4fDypeIM+YsEGNs4I8bY2qw4j2sQ0j+KFJYSkR9e/vOIYJqVqppJXSF00oqP
         ujyBQPG4vL8BjwcI6Y/WLHeUqhx23dns/HJvSAJb8OCbigYdk6qHltKjGchHhsZrIM6N
         kzXzuWDeGXqD9DVZ3pMC+Bt9tyhcGcm44c9YnpcNu39CS8KzDzuO09EdIpfmh4PWMVZV
         9KA4344kZLtuO6OhWaA3PP+VkcaRpSSvfA9wbLqfj3rZv4KWtN8+USzw0QeLlOkWYWjK
         6Gvh01S7WMxaAMwTvpfbKhbfQUFtX//o4+X4dZ67bLYHFNQsIQ2IEPGHRBUspgZK8qcB
         uL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507263; x=1797112063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
        b=pesY8XZVoqivGGNLNchzYyXz3nxE2X6lRB0+UJz8QXUS22eBRNpM2vINNi1glZE4NU
         chID8wwYI0vyPoda9V0jgBWvpASENK72FZzrPgKQgVI1JEq8cy4eNi13H+62D8quXbuz
         yBCWzm/txrEPPf1gslUt9jqNxCgPa4NF0OPHQ4Fmh8fZGsLMgCw9ylDM2w6qD+S+GDr3
         GjGjo4vP81TD6Y7LdiF530QEbkOjzGh36/gNdiB/1l4/t8NnqsSnIwgXMms3NWX5p+CU
         ES4d3qJ1N5Q4TzxKqQfAhvBWJ6P95uUBsC459ULbIEVyWbSlDdY5gTcryGbJ/kL9ZrOS
         qiqg==
X-Forwarded-Encrypted: i=1; AL+hErHEWRbuHneHyCbWKDS8F29T6asH1mxXQ3NsnBeWcryIdDdaucjNedn+jeMFDuZftpbu3K7J/xxK6/HR7kvp4aO0@lists.infradead.org
X-Gm-Message-State: AB4q+uG5qkqssHbg6+QMTpggR8ctkWztW8194cHLR+51Rc6k8c6SCwAN
	Bygktqz3gjNsus031xXV+PDpEv0OlwSTRiej8FGUHEK4SBlcP4GFk9qn
X-Gm-Gg: AZFdTZeJmjJlLmaGoG866Ze7yolIom9enU+e36QWqnMBvleu3HUeWx+SLyfKZGrYgwP
	XChgVgyoMBM+nJSLHjYC6tWQzRYH081Xw5AtclcUwY4m7vTRRM2mAs720B7aRztR7hv0quLfbDQ
	QcdR7dGvUXyo5+2V2yP2OIK7uenYXzrhI9TodFBbWtWuzPQS79U56mEc4wZMahStJCkbDEXcIGi
	+8lntU6Teuplh0+aG8Y8pPFUStB5za6q5oGbbRRt5+8dhcF/Li5C30CdyAhj9uXkB4R+9uIw+xd
	Qh/zqL8D3cqqmnCieSpS60sd2Kck70Z1jPg2IATr7bZXqCmDLWOgdWoAStkUJ67YSg/oyy4ZXhM
	9RTXwDlezk1uKm9h47VJFPaSgbzDeB64Y7ems4EhKjBT6JEoPufzogk1QZ4dZLSn7/FVSEMzAQs
	wuyxzktCr3qDXvDib3LTXCwEAm5MX0RE45On6dGbeTtFN+5rdL1Khbw8NOwyMOC2hKkSsuC9Smz
	RFod/7CQgC4mXEGCkVZH6GVkgH7BxArKUbSHl248jdqWyWu7Choj/cVb3rgshSqe5Dp6f103VBh
	zBhbyfhoM463eqle7p/3zqFft8+a5wpzzvmtaC6C5YPyr0T68KZb7xXjCTNmSdfs9sm+0j+y2Xm
	bcDmPWBc=
X-Received: by 2002:a05:690e:80c:10b0:67c:1907:922c with SMTP id 956f58d0204a3-67f72438bc9mr1386467d50.44.1796507262984;
        Sat, 05 Dec 2026 13:47:42 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm2653740d50.12.2026.12.05.13.47.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 13:47:42 -0800 (PST)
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
Subject: [PATCH usb-next v3] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Sat,  5 Dec 2026 16:47:38 -0500
Message-ID: <20261205214738.93588-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_134744_489700_DFF18728 
X-CRM114-Status: GOOD (  17.13  )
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

When the caller does not hold ep->lock, acquire it before
ep_del_request() to protect the request removal and status update.
Release the lock and restore the interrupt state before returning.

pxa_ep_dequeue() drops ep->lock after finding the request but
before removing it from the queue. A concurrent completion may
retire and free the request in this window. Keep ep->lock held
across the request lookup and removal.

Since the caller's saved IRQ flags are no longer needed, replace
pflags with a boolean indicating whether the caller holds ep->lock.
Update the completion helpers and their kernel-doc accordingly.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v3:
- Describe the dequeue race in the commit message.
- Replace pflags with bool locked in req_done() and its wrappers.
- Update the corresponding kernel-doc and call sites.

v2: https://lore.kernel.org/r/20261205063000.75015-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 68 +++++++++++++++--------------
 1 file changed, 36 insertions(+), 32 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..219833e68165 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,17 +650,22 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held if @locked is true, otherwise unlocked.
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Acquire the endpoint lock if needed
+ * and temporarily release it around the completion callback.
+ * Return with the original lock state restored.
  */
 static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
-	unsigned long *pflags)
+	bool locked)
 {
 	unsigned long	flags;
 
+	if (!locked)
+		spin_lock_irqsave(&ep->lock, flags);
+
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
 		req->req.status = status;
@@ -672,37 +677,36 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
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
+	if (!locked)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
  * Ends endpoint OUT request (completes usb request).
  */
 static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	inc_ep_stats_reqs(ep, !USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0, locked);
 }
 
 /**
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -710,10 +714,10 @@ static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * control endpoint into idle state
  */
 static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	set_ep0state(ep->dev, OUT_STATUS_STAGE);
-	ep_end_out_req(ep, req, pflags);
+	ep_end_out_req(ep, req, locked);
 	ep0_idle(ep->dev);
 }
 
@@ -721,24 +725,24 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
  * Ends endpoint IN request (completes usb request).
  */
 static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	inc_ep_stats_reqs(ep, USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0, locked);
 }
 
 /**
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -746,10 +750,10 @@ static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * control endpoint into status state
  */
 static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	set_ep0state(ep->dev, IN_STATUS_STAGE);
-	ep_end_in_req(ep, req, pflags);
+	ep_end_in_req(ep, req, locked);
 }
 
 /**
@@ -770,7 +774,7 @@ static void nuke(struct pxa_ep *ep, int status)
 	spin_lock_irqsave(&ep->lock, flags);
 	while (!list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct pxa27x_request, queue);
-		req_done(ep, req, status, &flags);
+		req_done(ep, req, status, true);
 	}
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
@@ -1108,7 +1112,7 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		switch (dev->ep0state) {
 		case WAIT_ACK_SET_CONF_INTERF:
 			if (length == 0) {
-				ep_end_in_req(ep, req, NULL);
+				ep_end_in_req(ep, req, false);
 			} else {
 				ep_err(ep, "got a request of %d bytes while"
 					"in state WAIT_ACK_SET_CONF_INTERF\n",
@@ -1121,12 +1125,12 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		case IN_DATA_STAGE:
 			if (!ep_is_full(ep))
 				if (write_ep0_fifo(ep, req))
-					ep0_end_in_req(ep, req, NULL);
+					ep0_end_in_req(ep, req, false);
 			break;
 		case OUT_DATA_STAGE:
 			if ((length == 0) || !epout_has_pkt(ep))
 				if (read_ep0_fifo(ep, req))
-					ep0_end_out_req(ep, req, NULL);
+					ep0_end_out_req(ep, req, false);
 			break;
 		default:
 			ep_err(ep, "odd state %s to send me a request\n",
@@ -1180,9 +1184,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET, true);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 
@@ -1993,13 +1997,13 @@ static void handle_ep0(struct pxa_udc *udc, int fifo_irq, int opc_irq)
 		if (req && !ep_is_full(ep))
 			completed = write_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_in_req(ep, req, NULL);
+			ep0_end_in_req(ep, req, false);
 		break;
 	case OUT_DATA_STAGE:			/* SET_DESCRIPTOR */
 		if (epout_has_pkt(ep) && req)
 			completed = read_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_out_req(ep, req, NULL);
+			ep0_end_out_req(ep, req, false);
 		break;
 	case STALL:
 		ep_write_UDCCSR(ep, UDCCSR0_FST);
@@ -2074,9 +2078,9 @@ static void handle_ep(struct pxa_ep *ep)
 
 		if (completed) {
 			if (is_in)
-				ep_end_in_req(ep, req, &flags);
+				ep_end_in_req(ep, req, true);
 			else
-				ep_end_out_req(ep, req, &flags);
+				ep_end_out_req(ep, req, true);
 		}
 	} while (completed);
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)



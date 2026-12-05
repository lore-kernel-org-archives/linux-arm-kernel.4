Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0932D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 03:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=joFwr/UA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2VXAnB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=; b=joFwr/UApjmmuY00WxXTRr/0/Y
	2qf1p0uqPGgmmALlmGiUKiCvMVw+eTF/SlQ5UwF/kFMDJIsDvfLOqVQY/FK9dngKJ/HvzDFFoyMwC
	eDUeojdjwMb3dF74Csxd9XHNwhsclSdhKz1Mg9HrNmvGxGyGflLANEtgWyW1qqxtefmrjhN2WqThc
	lR3x9MB+E3UX/0YoAxzYWdAvLrN9SoYt/p8Y+vcz9oDZz3AaikzO5EXnrNHzG48e211rLUkXUHtfT
	Dq+Cc1o8svOVBccDDrfAdKaganYqHhTY4hj5hH/xhsdhxju/oURVSk93YEKajnfEzTMXthc3p14LE
	txmm4h7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgDE-00000001wAJ-3671;
	Sat, 05 Dec 2026 03:13:24 +0000
Received: from mail-yx2-x0a.google.com ([2607:f8b0:4864:41::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgDB-00000001w9y-191N
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 03:13:23 +0000
Received: by mail-yx2-x0a.google.com with SMTP id 00721157ae682-8b3559d2968so3592837b3.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440395; x=1797045195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
        b=y2VXAnB3Kb0B4pWimR4wCFn3V+hm1hp2Xn2rcy7l4JrKu7x/1oXa7j15Rt58HMzAlI
         u9vG3vhUKJG/hQ1rvjs31gbxKXqHs9tpqnGOnH2Dymtuvmj/RM2ZjUiIq82I6tZlhYEP
         dI88KAWIYSvM5iZD70dE/XKueeWfaE2ChN6/IxnK/9NX/xY0ObnegSxP/CbmVNjdKtrr
         VZhSrCMK0JCmI/tPYyGZllmimyvF8Sere5Q/NOnE4/W2bekzcchz4g54O0WkS24n2mei
         hp/dNLCkCtmAOq6WWXGcCTxyraG8ia0UnjGBiEDmmv5NNedwM3Cbb0Qrna/AACBYXpMu
         RA5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440395; x=1797045195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
        b=cqNb/Kl6zY5iPCdetm6qp6VsKHiPsgq8ElVFs/cCNCj/AqsiXtij92Eu2as/wS6m3w
         i2EDlkZFSlvl17QLKZdcsI1GdIYJwgvRfs7oA8cT+iujetSYKNr5LzKRcr8BdY5yT5DH
         CI+c8vIJVluyiQFNblXCoEljtnSgK4oU3BdqdkKtom9BoDDeIkK2Gei6L4cNHZJRmCTY
         jHL0ONlop/Ig/UIlWQQi7/jyDWamrnmoOGrYOV8aHRKYW8Q6iObwscHWH5w21K2W3qR0
         FJr6UEnqq6zCKYSvfSmbtzJgULoehgKiz8EqMamMsBEmPq9N3n71MgZVnuVZWk6qXz61
         hLUg==
X-Forwarded-Encrypted: i=1; AL+hErFn0+WzfXeWULckBefsgJgdFVSjtLWWrtJJZ2kfJuwwDNrNLNBUWipp6S/uw2myY9l8j3pj/3SCmkyN7YtHdW10@lists.infradead.org
X-Gm-Message-State: AB4q+uHVMGBrP4AiGxLL8BOAgrFSlqjI9sIzbVTwfMvrOXjU2323BQT0
	3QxpA82XKjJWSMQBvhAaFG3dfhpfl/JF9mHJJSFf51F0rlrGI77EaDBY
X-Gm-Gg: AZFdTZcdTrYj7/Rj6ARTR6MS8ZzBkmB2DW3DP12c9usE4iUpu40SOele1h3VR8UdMos
	CvgL8duTH4AKWyZq4v8OCyiPBeA7mg15YV18z716NO4K0E94lqyE0zdcw3RnJKDbudtpM54dNhG
	P6yrSHNNlhF89G0IZYrboLfy2Vux2HAOTR+LwJd/OvguqG2cPV6vVfcfU+FvFd4GbW5f3L7YarB
	YHOMEODO+7VMrdUdH41gICq112UaSh5HYgUvpFKYzRobvoTVjdxZZ3ZtJ2fpfjGpHtLbcDLKA+U
	b2NhUF3O4A0rcBJwm9X0gjJsL/1DV57NoQd5xE3bz1090BQHNAnRecIEMrfHAqKeCmU3shnpUDS
	NKHFfNAvp9/kra7BfARfrA4NrlQAmwEYTrZfPLg9azKo6Sqpqz5WyAwhJayHxRALC5VEQs+lWYh
	3QbMnvu09fgPiFQAbfC32SIkTbf8z7Rz6+LYRNofUL5r+8pBtCOtp/sgX7gQO7DZUiRTwIAJqs+
	PIAE9zkPmDgapi+VuuWGVTYNvTuYZupTTzjPofhj+IpHQExf1PmAr8M07ubbs2auxhVidCi8N/X
	t/MHl8Lv3qa0Ygq3jplst33CPZVrAjSEvhEWOTGU00Hnr4aaWLgnO49p4tyV0z/7/d3ROii+q6J
	0DJa5uMxuujj2SLwgEzFxBjBy9fvw
X-Received: by 2002:a05:690c:740a:b0:8b0:acc6:8e5c with SMTP id 00721157ae682-8b659dcd00dmr22577077b3.9.1796440394913;
        Fri, 04 Dec 2026 19:13:14 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10f01sm17833757b3.41.2026.12.04.19.13.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:13:14 -0800 (PST)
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
Subject: [PATCH usb-next] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Fri,  4 Dec 2026 22:13:06 -0500
Message-ID: <20261205031306.25065-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_191321_950018_F1571239 
X-CRM114-Status: GOOD (  11.38  )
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
spinlock_t locks, which become sleeping locks on PREEMPT_RT. Acquiring
such locks with interrupts disabled can result in a sleeping function
being called from an invalid context.

Follow the locking pattern introduced by commit 8d63c83d8eb9
("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
by using spin_unlock() and spin_lock() around the giveback. This
keeps interrupts disabled on non-RT kernels without explicitly
disabling them on PREEMPT_RT.

When pflags is NULL, establish the same interrupt state using
spin_lock_irqsave() and spin_unlock_irqrestore(). Otherwise,
reuse the caller's lock and saved interrupt state.

This preserves the original locking contract of req_done() and
leaves the endpoint queue locking unchanged.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 drivers/usb/gadget/udc/pxa27x_udc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..774e50d00d09 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -672,13 +672,15 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 			&req->req, status,
 			req->req.actual, req->req.length);
 
-	if (pflags)
-		spin_unlock_irqrestore(&ep->lock, *pflags);
-	local_irq_save(flags);
+	if (!pflags)
+		spin_lock_irqsave(&ep->lock, flags);
+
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

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)



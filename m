Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8490606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 07:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m6gJ6Qyp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7wB9JHo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=; b=m6gJ6QypjkgIFR
	vS6yhj+7ZCuPswr2Iz7G8atLq+CmHsUdP+6Y00JTOwF3ePu95tJaMJ0Ze3ilzeM89ux0HWgtIozKt
	VPUhjKkSubji3H3y6NZ/YDa/JXVv8JEWb9ltdCg3k+CNp8qyDyjBAn3sroJPJxkRr7+YGa7yogoM4
	WlIdRjaxYM3XeULBd1KLTrl5PCZ4uRdOfrxE74bLPhvPAdjntinP6OGl5yxgYgDJe/Lg2cceMyhDu
	WNSYEGpCviLDl5wf3Wx1tk6H1WCfOv4p5oXgpCinOE/eLOlkxjqdmYX/E3ucQhjikRGx6+YxRtq35
	7aDafTedLb8BB++5ptDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfucN-00000009zQW-1XSk;
	Tue, 22 Dec 2026 07:49:07 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuak-00000009y9o-2I6a
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 07:47:27 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4efb90d8790so237383f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 23:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925645; x=1798530445; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
        b=j7wB9JHoDtE8bYwkN0A1yYVwX16feInSzHAqc/BDBwgz1MxbrokiPSQEkqYMqQG6Lu
         5WRw716OyxXpRl/nqWI2C7jsvZ1YlYbA/hMwaoVat//oVt7K3lQwlpncnxxhqspZxO/u
         Tnr2yFRFQtpRb7sW4VPCziU//0CaW1m89C/kFOK7luY1mWK87FyGlJ/rrj4k6f/Dvh26
         jYZh8w9A1YFDHYnoNfb/gYHQZwgr4jybffUdeCAYmPpwE/1loiB6ibFNbBwQ6KoGEo2q
         ycFjaa7CfBKweE6LRFPhxB+/sAnxewPa8+HOue+Ffjis0EgVfwUwUrMOJR19yiJgoo4Z
         ySDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925645; x=1798530445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
        b=G89S5vHy2Bt7PVi5vxzmDZzWNtc48t5p9tVA5MtgFkkWATwBMGsDbBv+8w03kg38Ll
         gYNx8aklkfmtnHOF+KycZyrYUDMlPFi+3/N5LJ/GEQjqpcL93NjPwO9V4Cs0qkvng9vp
         AvDT+B9/2zYt+oJqZNFfvzdwlx93dnrYTwui/qcJ9ROm13J9SBYuaI7GigLn7PkcwF2v
         AZCxHcOde4ElV77PIhFCFE5hitfdf6JYcqqW9ec1H4biLu67yrt1XT6/NAN13MO9ETEV
         ciJlePSzpgyUSS0TKXJ2Pus2xEn9gkH7iKqB0qO1T6y7n2nayut99kUut9IKZsC5Nosu
         r49w==
X-Forwarded-Encrypted: i=1; AL+hErHdSYRx4pbXuk9DhzUUUhkUgkoPixf3a38O3PRHlHl/GGCwNfJZPcDMK4d2npszWfhzgL2n6KT8+x4oUaxfy817@lists.infradead.org
X-Gm-Message-State: AB4q+uFyou8Rh32kKeRqlxWdCojGEbxp+4JMNLW3KKZNJ4R7HTXjewY7
	qP2ZBe71Z9ogjmv14a8S4cVhB7vfeQAVXh9VUoFlJnf66zI8/dVA/d0i
X-Gm-Gg: AZFdTZfXyZBwAnTR8mad6bxVUaw0bvur6RZyzCkjmyVzgif/PIq3EuIGQFo5HeKtWu8
	aw67T30iOcuM7x3mhmms/zGFtj5rtSgk+Fbct8CM3P/zJLazaJnd8G3GnCLUUTKNkfldEylmTaW
	Tku5CbBv5TRg+pHok54zblZflJaa0L8wquTHwI6dyiHnTPwCD5MYhj0ISgRdM6g39l7guh9SGr8
	1NZti0KeFWH27MtNvcEMphwGT83LUTIMRGmJH49kg5OsaI/rK5h7DRxVvfEe9oTEDiCyJB1+zho
	5J4VDDar9cmOim6KV3haObhfx2aHwIDjBE3jFf29wSR4nsxddI6bVirBjpR7nkEbpx/s/7ZkSE7
	NADi4nTjJXtF9ne/Ukz8hux5MY396rzrEmJSXaTPQfA4wf23GvlubkK8cljAIgh9dS4Mws0JXZ8
	gFYTgJyst/GMTRN2zYC1jXvfd/cWbjuXzmIp+57/psr/lYivhPDu8pCctmM7uxq4+k2m184J1vA
	DDybbwPZnwG8rdcwGprlvI/OM4fwx184v8hMGaZoIGqUa5KNoNGEh5hLGByJLHTCtBn5XUL4oeG
	Fu3djtgVchsHf2TLW7XUyBStQVD3ATokEmgwddE/7AZj96/WEgIo6E1+opdZMD54Bey5jIoQp+d
	7tfHhOLt5asxQkn/f7zbURwr8eA==
X-Received: by 2002:a05:6000:2997:10b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4effb7a700cmr1342665f8f.4.1797925644742;
        Mon, 21 Dec 2026 23:47:24 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:24 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/raspberrypi: vchiq: Deliver a completion before releasing it
Date: Tue, 22 Dec 2026 11:47:04 +0400
Message-Id: <20261222074705.175565-2-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074705.175565-1-asjizon@gmail.com>
References: <n>
 <20261222074705.175565-1-asjizon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_234726_614897_725964A7 
X-CRM114-Status: GOOD (  18.77  )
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

vchiq_ioc_await_completion() releases the message of a completion and
drops the service reference taken for a CLOSED notification before it
copies the completion record to userspace with vchiq_put_completion().

If that copy fails, the loop breaks without advancing
completion_remove, so the same completion is handled again by the next
VCHIQ_IOC_AWAIT_COMPLETION call, or by vchiq_release() when the file is
closed. The message is then released a second time, and the reference
of a CLOSED notification is dropped a second time, which can free the
service while it is still in use.

Release the message and drop the reference only once the completion
has been copied to userspace, so that a completion that is handled
again still owns both.

This was found by code review with an AI assistant (Claude) while
auditing the VCHIQ character device. It has been build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV): there is no runtime test or
reproducer, as it needs the VideoCore firmware on real hardware.

Fixes: 71bad7f08641 ("staging: add bcm2708 vchiq driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index f1c9c0d4b..ac81014fe 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -539,17 +539,10 @@ static int vchiq_ioc_await_completion(struct vchiq_instance *instance,
 				break;
 			}
 
-			/* Now it has been copied, the message can be released. */
-			vchiq_release_message(instance, service->handle, header);
-
 			/* The completion must point to the msgbuf. */
 			user_completion.header = msgbuf;
 		}
 
-		if ((completion->reason == VCHIQ_SERVICE_CLOSED) &&
-		    !instance->use_close_delivered)
-			vchiq_service_put(service);
-
 		user_completion.cb_userdata = completion->cb_userdata;
 
 		if (vchiq_put_completion(args->buf, &user_completion, ret)) {
@@ -558,6 +551,21 @@ static int vchiq_ioc_await_completion(struct vchiq_instance *instance,
 			break;
 		}
 
+		/*
+		 * The completion has been delivered, so it will not be seen
+		 * again: only now release the message and drop the reference
+		 * that was taken for a CLOSED notification. Doing this before
+		 * the copy above would do it twice if the copy fails, because
+		 * the same completion is then handled again by the next call
+		 * or by vchiq_release().
+		 */
+		if (header)
+			vchiq_release_message(instance, service->handle, header);
+
+		if (completion->reason == VCHIQ_SERVICE_CLOSED &&
+		    !instance->use_close_delivered)
+			vchiq_service_put(service);
+
 		/*
 		 * Ensure that the above copy has completed
 		 * before advancing the remove pointer.
-- 
2.39.5



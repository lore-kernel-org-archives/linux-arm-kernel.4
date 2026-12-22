Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD19606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 07:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B7c8Hb5J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPh8sSQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+h0+ynU3AGdWFX7iZnKIiDwFQqBYeoL45vkchpwQyLE=; b=B7c8Hb5JDaqJGC
	OCKpF/YeIqgpvBCp4PTy5CtRg8Sk5PJJf1qi32BTv7jc/goCcXmFsc+hG/LQmNuqStcSb3+JC9JFV
	Cw7ixU1uk14UQBw0uWzDxkQA3AFpv0F6PVIA2iJ/8gqsEVx3EXjp9ED08uFo8NDfnUVGtzKmCD2dc
	Cu0tytS46VpaM0Yny0likgf9eAGKa7t97G9p0de6XJLubfsu/vrrrQHwmqzJMDcW0FdFSL2biA5gT
	kU6Vo0OmnM0aIa6Doxa9SXJ/a0eDKKvXqT9X3d+3sR9OsEo3Xh1XKcIF4QZVsx52ceMvGClLtVMHu
	QtNXIZ7EMwGkpj6osuiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfucd-00000009zgk-1mBN;
	Tue, 22 Dec 2026 07:49:23 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuas-00000009yGI-3FQc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 07:47:37 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so224754f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 23:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925653; x=1798530453; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+h0+ynU3AGdWFX7iZnKIiDwFQqBYeoL45vkchpwQyLE=;
        b=iPh8sSQRnRKDnsYYEAbD6535q+WIG86g0X8I8g9lCBy4dHaR0Ph7ignPQFbwsFueuC
         j2H5wQMjdMizQYahmzJw4mEKFJH/g0vCyFiEOpknHcP9fKOeOc5yrrZZho6CF89oNja1
         uJc8qiSpWebopIHzrMYhSRcrqHD8cXPUURNrnGchtO8/qe7BzOF70qK4FIWmtoLT7npg
         bWwWDMqA+mrKQDUTuP39+l1P8pT8FWbDzwaso9oCXPigx3p8rxw7/sfn2tU6jBo3YNLm
         0YY9JZpRw7er7kNwXHgiEcT/CYIYJyd3dNIzVulp7I7HV0zxk+pJlWeKakZ/sQZKYEpM
         iNOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925653; x=1798530453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+h0+ynU3AGdWFX7iZnKIiDwFQqBYeoL45vkchpwQyLE=;
        b=CnFL25BN8GQGdE6jtWib2xaO4/hHnPo8VrwgXQSiM3bhFCSodWsxrYUatX87+fDmHS
         wtHLMx5uXHRQBWyjbGuB66Xs1oTzEnWuR7mot9jhOje5Nh+CcS9EVQOJfvFj/xZ2q0nA
         OCs1RuGZ9WIUflyrWprIuyZUs3Kr2SlEaHSSehdQU3kdVbe7GXaB30091SViHuuFTzf3
         ON+MUIAjtFKl1vz82hG8KtbDvwMjz1rmTyMSYnvN8mNd4+hyMSxtxMBTuAx8Jh57Q6aP
         Jo1hL0pPtxSVWY2tMsw33GNY0j2qIdCCjbDXhCpTw05ay8W3L96Xcgptbi2Q7YYYNfM4
         1oHQ==
X-Forwarded-Encrypted: i=1; AL+hErGI8jgsvRaw2yvxlf6kVSmPEZiD4YTjHbcRzilwV1M7uEBZbNuAbDa9ZqinAIYZlTLxuLZzDKKMZgLJkGCnoLEb@lists.infradead.org
X-Gm-Message-State: AB4q+uFC9eEmT2ZzHa9HQyc20jkF972E/0GmxeVLgrS3V2D/P4TOnJVZ
	Mfvj5HfTWvRqy9kEGUwSJtO4HToobFJGLSwVbjNdQ9781wCieuwc1/su
X-Gm-Gg: AZFdTZc9D3zS0cQ7kc1b2mUrPmnhjR8JpbEPTedzol+yxip5N6ZCVXrZROBxf7BsWZ9
	YuAXadxjOPMYhTYQcA1RSve8FHCFd7UCfhKfPxCTkU9X93AT5oUAuKQUU7ZpTUFhrJQWY1F+O9c
	AOyyR0Fw+yYB6eLhodbyFFNfyI8uYDi5Y0WmKwLz3JGbjahty1LsOjZ3GGkpUmJkcklAIw3uJyu
	uBkoNLiGm1dPU7qpj7CEn/HcJ+5M4QsVzoJfNfJl+C8y/yQ2I51/mKgicqSiUkETzWEHuM/OYNU
	2JMCogFD8lT4u6Bp3usSImLFLKnEpfJPFj0wlC3rXJkSrZHAeDMXV+1xLrOFwdm4lhBgIT3Nzc9
	q7W9QbPt/oZt2HnXe3sSJlMqhwWQUuUDnT2YKHXPLN+mo2XRXbeGjS+D5ang2NcHm3fcae4WwWk
	aeLW96Vf4/xo/HT3QupoGsWMWDSNcWZgKavUN5plNWkuBEQd/9OXca6wOyet3/kVuo9qwXfMaac
	F1pTf7BbrcifabzSGwPmdIXLYT3MeBh/kD/JkXqmA/ge5zWqdA5XyOn2Sf1DwCiR+R46s2fNQMc
	GjgDXE30dPQCWZYhm7IIyyd9DAQSHgjzmG7YaX8WCc5xMM5LTCBOCixzPtykTf0NtNBGA9wYm8M
	k6eV7d/gMZVdAhcTCZhzmiHS4
X-Received: by 2002:a05:6000:288c:b0:4ef:efd7:bb7f with SMTP id ffacd0b85a97d-4effbcc14damr1952962f8f.25.1797925652756;
        Mon, 21 Dec 2026 23:47:32 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:32 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] platform/raspberrypi: vchiq: Do not lose a message in DEQUEUE_MESSAGE
Date: Tue, 22 Dec 2026 11:47:05 +0400
Message-Id: <20261222074705.175565-3-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074705.175565-1-asjizon@gmail.com>
References: <n>
 <20261222074705.175565-1-asjizon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_234734_833370_2D1246CD 
X-CRM114-Status: GOOD (  20.83  )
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

vchiq_ioc_dequeue_message() takes the next message off the queue of a
VCHI-style service before it checks that it fits in the buffer given by
userspace. When it does not fit, or when copying it to userspace fails,
the message has already left the queue but is never released, so its
slot is never freed. Each such call leaks a slot, and once enough slots
are held, no more messages can be received from the VideoCore. A buffer
that is too small also triggers WARN(), although its size comes from
userspace.

Check the size while the message is still at the head of the queue and
leave it there when it does not fit, so that it can be read with a
larger buffer, and use dev_dbg() instead of WARN(). Release the message
once it has left the queue, whether or not the copy succeeds.

This was found by code review with an AI assistant (Claude) while
auditing the VCHIQ character device. It has been build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV): there is no runtime test, as it
needs the VideoCore firmware on real hardware.

Fixes: 71bad7f08641 ("staging: add bcm2708 vchiq driver")
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 35 +++++++++++++------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index ac81014fe..7409bfc55 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -255,26 +255,39 @@ static int vchiq_ioc_dequeue_message(struct vchiq_instance *instance,
 
 	header = user_service->msg_queue[user_service->msg_remove &
 		(MSG_QUEUE_SIZE - 1)];
+
+	/*
+	 * Leave a message that does not fit in the queue, so that it can
+	 * be read with a larger buffer. The size comes from userspace, so
+	 * this must not warn.
+	 */
+	if (header && header->size > args->bufsize) {
+		spin_unlock(&service->state->msg_queue_spinlock);
+		dev_dbg(service->state->dev,
+			"arm: header %p: bufsize %x < size %x\n",
+			header, args->bufsize, header->size);
+		ret = -EMSGSIZE;
+		goto out;
+	}
+
 	user_service->msg_remove++;
 	spin_unlock(&service->state->msg_queue_spinlock);
 
 	complete(&user_service->remove_event);
 	if (!header) {
 		ret = -ENOTCONN;
-	} else if (header->size <= args->bufsize) {
+	} else {
 		/* Copy to user space if msgbuf is not NULL */
-		if (!args->buf || (copy_to_user(args->buf, header->data, header->size) == 0)) {
+		if (!args->buf || (copy_to_user(args->buf, header->data, header->size) == 0))
 			ret = header->size;
-			vchiq_release_message(instance, service->handle, header);
-		} else {
+		else
 			ret = -EFAULT;
-		}
-	} else {
-		dev_err(service->state->dev,
-			"arm: header %p: bufsize %x < size %x\n",
-			header, args->bufsize, header->size);
-		WARN(1, "invalid size\n");
-		ret = -EMSGSIZE;
+
+		/*
+		 * The message has left the queue either way: release it,
+		 * or its slot is never freed.
+		 */
+		vchiq_release_message(instance, service->handle, header);
 	}
 	DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
 out:
-- 
2.39.5



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD19606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cJFX/qKi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXSHae6e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=; b=cJFX/qKii+R4JH
	MspczAxDLTcKxZ8utJ6V7YRVD/kteyj1OGbddz89GcbmEDIjBkeczOJI+rwkpRqZKm6M7OF7af2M4
	GxX1BPs5Ky14kEovjeTuJW/SRMBvQcEWYGj71pxsMu7W37qVNMWcIfMdqXxE3MLnW0cDftOPMyXfU
	hDr0+OWXsqeaeQtmW/9PGbXfgqSkVEiPtkDd02V4Ge0swrQ8KWA64emKqWgaCjUkAzslk5dqqWsH8
	7BfRDoQiem1p6q1torBC4LNbWg9ZWa3WSz+o0SpIUolLUzHMVZeC9aKEjODdG/Bc0cCCDN1lQ5J2c
	jSIgzKYpKO/pFgqwVRyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4K-0000000AdkI-2xfY;
	Tue, 22 Dec 2026 12:34:16 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3w-0000000AdKo-1OGA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:54 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso418513f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942831; x=1798547631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=kXSHae6eBplc23K+Cs8xTM2WTSTPeQj4p+lPSv/mhASXd97LxvEAtJdHuUk87A3ERf
         RRm635hjWzCxeKoQloDjANIqdRW4ZVLnJl5wDX39QRZSYba3Kz5NxEv2MiSn/XV3eG7L
         dUe3TeUGBeNuN7M2h4s7sQ/JdsTuLV50QQsDXl4uHqH3Ctab4mhWyr7zYEMluMcTU0Qv
         DyaJNu09zjV80m3ZIRESAIZQ9C+aYkHOAEewzI7BKqiGzHBNTU6oOs79VSN/AwD1VDCI
         9rnyLVvOv0q3F9UUG+kU02ftFd+uiK/3om2B/qTHk1kwCLt5OvQWCba/ogC8CnkudGC+
         UlQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942831; x=1798547631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=1qQPn8czXJTq5ArU0oU+KeonGelZZbZNJJFj+22XniiWdHn7RoijwKgxLobCAtCGTE
         WQGXoniqlbNGHaMWetncM9pVsVISrG2P3cs8p9R/WcP+kRrie19xT2ex1HZUWAMA41an
         BDK5z3TKihoYOJY9pEI4PHosMig1IruykBpKo/W7+PScVU7FnG2hwWb54Lw8ACwPeXL5
         Zn6Dm7Z2PVnia443MK8yyC4i4QaIXiKf5aZeq04lfyxLlm7+Tas8JvZ2f65y9enJRXRC
         ngy2I2YqJnXoxsOsxCXsqCi6gPaNcZ0Ly00cXDkrbuZLQoYjIXSHyHovKMWj7OXb3mV3
         8UFQ==
X-Forwarded-Encrypted: i=1; AL+hErFfqy6sntb+xdz087VN81vzY0LEbQyl3bp0WbEgVK0zF7GucCzrMAyuMIUf/U7wZ1k8KQEloNsyKNLocqB5i508@lists.infradead.org
X-Gm-Message-State: AB4q+uFNF0QRmriuuWs951x3I9bFDQYNzrM3m8eNOwp+OnrSKWvvw/A0
	ID4C6glT8QXeJYOzmHO+AD4mQ0YGPI0y040S1uMylTO4tDd9Go+7Le0N
X-Gm-Gg: AZFdTZc044Td3A4OizMd7EZcvLp6SsNGVe4p2THkMQj5/GcpVio6K6Ibt1oTwEUK51E
	LU1ZkFLm44pDcykm+8BxZdcMKBB66j1T+gynbMzTfq7pP3qlAhVX0oOO9acQr4qUe0dSmpwxJka
	TCYXMEjju6Yu1pv5j5JJBIlTOTlEq0uUBLG5qus/BxXmVpBRuKS55PvemAuPh7Clui70aVh3iRA
	0RNLhFAQdbhai86wNrHdQE7pk9MD+se4MjAzxFrlVN0aBiYUX7m7OIJfz5llMN+u76FdscTky+q
	tMrHmNw3IxVyl4rQx91zJGArJ9fjF6pbnHc/o9Mui0FF8nbjJU1f2giUtIv2GNthzz8DqzBJuXl
	rT/pfXMEHcAV494s+FrXG2xB3b507Ics65NoQTvjVkWWcDXF3iN5Qi64ewMNs6B75uh+6+4bWNG
	Wt76AFNczR/sJLvt/n9o0qKsDKc1yYLD13Ee8pw5fUuvWMNLHJTB0oHsmt6QNkYv3JS8a+Y1QkJ
	ApYiTpemFVT0vHgqMv74aUx0JU3bF+EjYB02eKNBbcChAFGxGQ4lamWiA63HhVct81a8tujWRrm
	XtijfT+f6qEIq1SoEMBFJclmc7dxb4c174MYlZ4EL848r7t+D5DVXoCzxPW0lpbFU4hPvH29GdK
	QKveQWHlpfXc+oZrBVFwT
X-Received: by 2002:a05:6000:2990:20b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4effbcc0e71mr2506529f8f.22.1797942830665;
        Tue, 22 Dec 2026 04:33:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 13:33:40 +0100
Message-Id: <20261222123341.89205-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043353_236100_04D17DB1 
X-CRM114-Status: GOOD (  14.42  )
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5



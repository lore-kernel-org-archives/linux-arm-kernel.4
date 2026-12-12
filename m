Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD35F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nZV7F7wM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJRHl+Ch
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=; b=nZV7F7wMMfU8Zg
	bF7yR40O+WF8U/hR1jj0p22LofVPpM6EBOfKCmmg0LU5Wp6gRQV5GlkVFR+Qw9GcIQEnp9pJ4F94e
	XOanpu7X1cRzNfL8CHMOSpMy2E4hsA9qKAhC7iIZ3BRjbe3kgYgKAiq5TitwOIdqudFkf5BasvFoZ
	6yT5akk+ztVPibmlxwv1g31h+Lm/OR7MyrScAEXvO+szXBDowPjP48o5Iou3HYiTUi7HViui6FLnS
	a6CVVVdZv7JuqM8Af2jBS3fACWt4kOPIUITDoaMQgRBqS1NBiw4euSZVdqV412P30N0Lh023lD17n
	kM6yLys+E7Sf14wtDKfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBW-00000002R4j-1W75;
	Sat, 12 Dec 2026 03:54:10 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBP-00000002R0H-03X7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:54:04 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f47a86637fso8286085ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047642; x=1797652442; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=ZJRHl+ChaMfk8k5nMJ+s2KW5bYAU6RGzC+NeaXgp0lqp1omWzfreMiuHVtZ1P0wV96
         P2RzLJU33lGoQV8URi8cK3vrEKBaormKc8U1xyy+OHALVk1J2iBhikK5Ho9gYO1rv7ra
         Gf3XrRnVtZBOIT1BzKzayTSsnHlu9vzVZvqO5wSSysN70VFNtQIFEM2mym7MWmUhyBEL
         Uf0KTniQ/+5c21NAhUjWsyjypiAjEWOra0dkJlxuJZw/XgkwSy+dk+h1zjnJFtdEC3b4
         H99qF9x1CutErfZgEhOvGvV52C8VnbZvu99U4CjLfWg1VQrwDut/TC9h1Gcp0PtqKbwd
         BpgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047642; x=1797652442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=yK+pk1+ZMT6Z5D+pEe8CQWKhrB1sQPwKMQFeBf2hCsdiF34VqvLoR/kKHhDvNdYjkX
         DdxmB+EJ33aZM+Fx9QuFi0ajD8TcqX3cjgUPcR1ePbjLvS0BOXXJUNPvtillrXznwTiS
         DoxckYzE4J9dMu6L8Kr6s26/k3W/ygx5aQBuCLZDdwJF9C9mowtYqE9M+dBzB+DJEosf
         SyONyS+toq+4NsYz4dnWdTCKhrDX9ql99xddELAx/OEWHU9fipH1F8pd+0F9bRM6o2nb
         y3+cs8BMhszQnrl99sJQ2jj2J4q34FzLMp91kh8OiI/Q3R4ZqFMoe4UQzujubwSqHUB9
         2D1Q==
X-Forwarded-Encrypted: i=1; AL+hErFmMgg/NCOXdJmhTKsE+aH7IYNMmDJQ/cyT4aClfLH1dqgdcRlUNDa38bPoxdjWBs+Yk9s0Kw9G2kHNVtoTzwtI@lists.infradead.org
X-Gm-Message-State: AB4q+uHZOfCWJTisLv8Rkyt4vIJf7XXyvnvbU9T2AN84GFmhYFTyByjw
	p2AlFLNNRMyd+j4WS3afb+O7FabY0KjCqC3DBixjg3VRkbVlp+lq2q3o
X-Gm-Gg: AZFdTZei6216rN9BMjiC0rYsSUReRCUyZzjy8oEhwhNYWQfYQD813or89rZgILQ+LQ5
	rpzCOOSuQxpCti6S+ZDZGo9Bd5ClnLkLHjK06CFJCNtZT84AnOYUBwxgUbHqEwELMWHLIBT+fqQ
	oQQmQcnjwxgLrGvTo9ofQOtB4yM5t2tufpL/AbI4tzw+gP9lHKZSR9X/rWmIlSoYEF0FrzXsace
	4Xg9MBjl7nVOpLC+E8sa2rVdtvxdFyP+S4kcKy7e0RiyMHUCnW/51xl9myuLWyMD0kV0IWdMccF
	ej+UQu/RujCqWPdKHq0Za7SVPqJtL8ahLKWzKMmnlXqNWhJb1ckl/4g6tpvT7/pMqtykU1sVWkA
	TuVbVCkf7IkD0j1xpEuS6yH7cNoo7TQTro089iVg2bK2OaoA4OA/qmE/X0/gURD5DK3g2kRldT8
	5lTqETLeP8k3kQCLhBesDbh6LbDoQxA1T77t0UDpGA6ucMQkk2INOQ3IfuijrwDBFA8keBWk69h
	mrQNh5GUjr30U88HTVVtNovmQhre8Ii5fKW6Ch8CiXrOHL6dMbq3GRkenV//1NYqzngmqewo3E4
	SkUkvTuKEdiOHY+/eqYsKxv1cRVfV7YeMFbXKbAbzpnp+CQv5GdP6b9hZG9ggNl0
X-Received: by 2002:a17:902:e944:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f49f5ab013mr5356015ad.35.1797047642017;
        Fri, 11 Dec 2026 19:54:02 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:01 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] media: exynos-gsc: refuse buffers before a size is set
Date: Sat, 12 Dec 2026 12:53:23 +0900
Message-ID: <20261212035339.4046385-5-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195403_067087_ACEF20CB 
X-CRM114-Status: GOOD (  14.14  )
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_open() sets a default pixel format on both frames but no size,
so the plane payloads stay 0 until VIDIOC_S_FMT. A VIDIOC_REQBUFS
before that gets plane sizes of 0 from gsc_m2m_queue_setup(), which
trips the WARN_ON() for a zero plane size in vb2_core_reqbufs()
(v4l2-compliance does this).

Return -EINVAL from gsc_m2m_queue_setup() while a plane payload is 0,
as it already does when no format is set.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 9ee5500c7f58..28beb38b180c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -238,8 +238,12 @@ static int gsc_m2m_queue_setup(struct vb2_queue *vq,
 		return -EINVAL;
 
 	*num_planes = frame->fmt->num_planes;
-	for (i = 0; i < frame->fmt->num_planes; i++)
+	for (i = 0; i < frame->fmt->num_planes; i++) {
+		/* no S_FMT yet: open() sets a format but no size */
+		if (!frame->payload[i])
+			return -EINVAL;
 		sizes[i] = frame->payload[i];
+	}
 	return 0;
 }
 
-- 
2.47.3



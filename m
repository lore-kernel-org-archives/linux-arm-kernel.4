Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B83606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3kgwpUvv;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Njx7K309
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NsWPSyximA5hPh/1PAK0f/Rhnv9VhKgWU786gZ/lyn0=; b=3kgwpUvvVxiqDY6H5kgPYExcUy
	Xqk1xEJLPh4zSXpJoedNNRfZJtbPbMQE9YW5EyYtIdfXmSJcBuX2K520JHkZk+ezte0mKGt+kCODX
	tEKuxjkTJ+HEdxrCyBqDlQ/MAP7SV/kfJlCrO59R9Kwakw4Z7Uv3sVzSdgsb2HaKxJH4Ruv8zmbPK
	0eit9HGYlhYdPbudfI3KCGAYvejedMx9jcRiidTgRG3OqM2jRQb6cmlxYK6pq+m72P6od44fvJTxo
	aUycpH247nws6sN1bNKMfQPNnXEluG1I1HUgjmQTkoDSt8bJb3WEB0dFnnZ5o2MewX4YeydRrCuoy
	3dcVK/KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiAW-00000002Gpz-3lRV;
	Sun, 29 Nov 2026 16:54:28 +0000
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiAT-00000002Gpa-0JCa
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:54:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795971257; bh=NsWPSyximA5hPh/1PAK0f/Rhnv9VhKgWU786gZ/lyn0=;
	h=From:To:Cc:Subject:Date;
	b=Njx7K309x/Ze6CPzSZh7STciN5F+/izxMJSTtWC+zcG7RfRfKPpQQRqsFeIuK8DSL
	 V5drCyDjiDp+dHhJjUgTZS26z6b9J7imlUQcWgoxuTMvWup5iFJ9P8pIQwBFLu+i9K
	 4kEGJkpWnOpiERtIvqXtoy7VSkc1AhrM1BSTGJF8=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D8E0BE01; Mon, 30 Nov 2026 00:54:14 +0800
X-QQ-mid: xmsmtpt1795971254tao8uylbm
Message-ID: <tencent_3AEB0A8D1E5C4AA6AE465EFAB4B504E4D606@qq.com>
X-QQ-XMAILINFO: NwU6Bou9okj/AYpTlHlXdKxG6opftH1pyT+tTEaMKd28nKOl6JM3EZvXKOYKle
	 Gg7eGHbdCVvbw/8XuOGbMmwpyMoBRMtSKeLcsmrl+4c9ojlEzLtD3Li9RM8/1yCZknhhQkZhi/HL
	 QlHD1vGEieySj5hljkfw2n+2+02yQ9KNcCkTXgCu/N4NjfzFWqe1fU0apNt5fxjbAB8F945PXa2r
	 UeKRW2s26rTiPFF7adslTaHfOmIeyBRMTHmKsbyYMQS1vQYmqKzr3C5DOZJtAYAbicaGQk3gS9SW
	 8qm479JKNOjJcXFiS7Sho3rNX4NxTFmnbAezdm071hY/N7TVz1I5f+aSwZC+U833A+2Yw5tF+IsF
	 Z2T9+xFseyMdhPyMqBU8tS4HDxr2LMUwrDgGDXWbKDmJGLKQiPOhiZACZ6FHC7osVomcInY9jnAa
	 Fc2UBDDEURfOk/G2eU1qgbJ1WsImMwD6rVe3teZEQT7mhxk9+l88xCngqCNI3ZQV5+zvEaFgzdXE
	 BBr7IR1Z0mkK6WrgAfV5UfvHlRMLQiErhKGW1jMTgYiQZ/OZaGmXlU3j2e+WrPx7tQuWkClRsNCS
	 3V+RKdEvgmpB596siO0oXH4Lt7Tlaw4y74GCsLwZ+2908YH4mfXZy8y/ETzh9rJUeK59WKOZgI/z
	 oMaAfQoOkph11S43m9x4IapWOI0XAVStQCesrE+4W3tIXJ3Lo9j/bpJuNnf8PG4ziE0rIDnX0YPu
	 Ax8CK2MOTy0krzQgAkYfTw4eW2/k7QdyLqRLpB3XarSHb3XkBMXJzW3K2GKrYQPV2wd3nWZL/rlH
	 J3ji0xixVm5Pg8K/s7K7PfOM4SxvbvqDs0yXBJYCqe41urGXr4jJJ/g4AL+3OftbsAhpHUHCN507
	 DL4cTNRsEhPQSrJn7tundGa19mhbWndbc/Zl/ooG97VAfAtTZfZUxNCd4pztwvctjvbYmNEkA5Vp
	 v+rWc0h7Fi/oOdVzmt4h9EqyZ9iQyvgPkkoHlj8o1h9b9CLC18FQroL3hpCkR+JkDbPgFBeak/SQ
	 3rGEGVPUaCSCdygHHw9CdID33SVdMCZgxM9Yk98if5L8TEEpdGCrGxlzvufEDf3JKFrlVHZw==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lin Huiyi <xinghui79@qq.com>
To: s.nawrocki@samsung.com
Cc: mchehab@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: exynos4-is: fimc: Fix reading uninitialized plane sizes
Date: Mon, 30 Nov 2026 00:54:08 +0800
X-OQ-MSGID: <20261129165408.772872-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_085425_650996_6FF59929 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fimc_get_sensor_frame_desc() pre-fills the media bus frame descriptor
entries from plane_fmt[].sizeimage before invoking the sensor subdev
operation. The only call site that sets the frame description
(__video_try_or_set_format(), try=true) passes a properly initialized
array, but fimc_pipeline_validate() passes a plain uninitialized stack
array and only wants to query the sensor with get_frame_desc(). The
pre-fill thus reads uninitialized stack memory and passes it to the
sensor driver.

Only fill the descriptor entries when the caller is going to set the
frame description.

Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 .../media/platform/samsung/exynos4-is/fimc-capture.c   | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
index 8d7e7b1905..ecfff86f9c 100644
--- a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
+++ b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
@@ -858,8 +858,14 @@ static int fimc_get_sensor_frame_desc(struct v4l2_subdev *sensor,
 	int i, ret;
 	int pad;
 
-	for (i = 0; i < num_planes; i++)
-		fd.entry[i].length = plane_fmt[i].sizeimage;
+	/*
+	 * Pre-fill the frame descriptor with the caller provided plane
+	 * sizes. Callers which only query the sensor pass an uninitialized
+	 * array here, so only do this when setting the frame description.
+	 */
+	if (try)
+		for (i = 0; i < num_planes; i++)
+			fd.entry[i].length = plane_fmt[i].sizeimage;
 
 	pad = sensor->entity.num_pads - 1;
 	if (try)
-- 
2.56.1



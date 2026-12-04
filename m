Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247C9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yZPFxern;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBvIJiZK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=; b=yZPFxern5gcbq+
	E7kVQLCC/IC6liw87h98XL9Fwkop4PrjJj/xEUgqGKYAixO7DHnEE3YJ6W9KHczti3yNpmXYNzNyW
	k+fl9SQECpBXKDPr8VJ3THjEuFflAXW1uKUisLT508iPfSybX4R3phRhsOdT1oq+cXxlZUdzc4xCv
	UrnG6GDDS9tf1mfmK/ULscaJ6Ev+QG4cTMexjwz60mXdqDKt5k8+xWIxYGrQrWPAqVhBLz5oTnXf9
	SP/LT5uC329KQ0unPCRAdLzFdiqZbAopidVt0O1b5oG/E5CtoiDyS2/JtI88S7ulpElEGfxtxnXRo
	fb7mwpk4wgdZSy906zwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOiO-0000000H8hT-0T1n;
	Fri, 04 Dec 2026 08:32:24 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOhi-0000000H8Rj-45B7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:31:57 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5477985e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373101; x=1796977901; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
        b=mBvIJiZKZrvsCXoSLGUx8KeHQnPPuQXGO20wx08e2GPQBpFpcmSmUZ47mCNeD9G9Xg
         TdmKpVbxQDIyG7YZ4NwjCTBowwJ/TFz9+/x+/wiYdpGZxiLD5EQ7mpR+WhhGTBlGmu+2
         i44LLDLPRV+JvAh1tBZGhzQxT7jITl/tIRYHGdn/6kId4T6Mkw7yWQ+O4pDZqup8HXvI
         XxV3QFG0Ib3Wo4vLhsaejpJasJXTVlSlPifARqQd3TmbNyC199CaTB8OCz7wctYMRkki
         vjR/7bvb3tzsKOguw1GfTz0MPhj3kUbbn3HxfvE5t3zqN3tT51OuWUOtIvCXrgod3CzX
         B0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373101; x=1796977901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
        b=HKVrriJWwDB23qR0ruhvh+hk+q6V5PHtzPvHv7dXpvl7Js8yGu5+uZTD7sM4xvESQz
         mR0DGExuXa8jVdhV6aF3QCHNZQPfYmF47rP8yrDi2rSPdNyCz8N/78FqaQz/+kyBporp
         Jv9aGJyYlb97Ty5uv3BaQ7tSCtQeXjOUuHYQXu3zWXN+9tWZ1IB7FlO3aLsYkZlneo3j
         tnbFMBoBSRGFN7u4JAMVhzOh7h8zKvl6wus70k7pHGLkA96BFjtprcCpROatgKGngXU8
         4RARzojkBv6LqfA/5FmvMPGKd4Kb1DETiQG1FskymX3knXAEOVTIpZr41SR3HZXg4v8X
         KjnA==
X-Forwarded-Encrypted: i=1; AL+hErHqU6yBXn6LdvG86O627OD0FaUgCKQmdmHEXKgaGj9rQR4E7uc7dIuOv73L1GpydpN7mFAC2veCXe+4HW23HVUl@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ju28hZwF0+dlzHew9AxrKZefQzL5ZBVZEofhAqvgz6YvrRIZD
	J0ZrPoFZzM5doPNgqbCjg+o7PHjVC9lV/dKCsimMsutu6N1I810GJ4g=
X-Gm-Gg: AZFdTZd4UqdGMpNSE3WjAmTqA3eJVt36xHkq7DG/H3EhJpgn9jdlbklI9q3+uPR1eoY
	HSe/osAyy5tm3doUmpzmelPDOBScWxNs/9PqjW2SvRblXU/a3h8/NsIEcV491nELIbNL4yMY0u+
	jwt64uSOEcc0iXDpcOplPDl1MwCd3RHTczvGLiQEw9lHU+ZY+t1FstKZAAr3hkPzfM9XRGKIEPU
	ZaNhn8rVcvunJCjeqt1WeQ4okriCvDCYLwfkCcESpFLx2r3s973uwKKIzBoMM4zIqmOae/3FcEC
	71VAklD59mF9Jw/YF6Wsa9BTQJ4sfW+P4aiRaN7qwq+wvAzCKe+7epwChM2jUYH7dFpGtZtmaN+
	x022hhBrYtNd21CZEkJA/f7DsHQF8ZuXcTAKcpfLqNq2+y3i1H+N0lg91r9MqpBYJzaE8F1um1y
	KN/+o+A5gq4IfK3Zk3+peISOhZsdISPGdGs8N0x8wDgzoHlohdGWk9d7OrJwly2b+EZ3LxfqmrC
	tyjqN1KIBQeYkdRATLWK+GKVPxbxZdq8/MJH5CU2Lv+7CznlF6RuBAAooJzDvyB5gXrCbYdlN2G
	2NIeYtdvQN0Shab0uKthenN7FRKGHvmkqbr2jXltUGPLtdwsdxwT1+j7p3fXO3qRG6EUCKtZLVe
	pv2wck6Oe6cGFaxuE
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr22392825e9.32.1796373100770;
        Fri, 04 Dec 2026 00:31:40 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:40 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Fri,  4 Dec 2026 09:31:21 +0100
Message-ID: <20261204083123.30740-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003145_442922_A917A028 
X-CRM114-Status: GOOD (  17.93  )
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up when the device is unbound while the 100ms autosuspend
window is still open, which is what an rmmod right after a decode does.
device_release_driver() calls pm_runtime_put_sync() before .remove(),
and rpm_idle() adds RPM_AUTO on its own, so that put only arms the
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
whenever the device is still active at unbind.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: moved pm_runtime_disable() below iommu_domain_free() to fit the
 teardown split, wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 262ff6a407986..8a0967f6f6895 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1903,12 +1903,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 
 	rkvdec_v4l2_unregister(rkvdec);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0



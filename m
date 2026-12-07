Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E128606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wr6WSfWK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRPHOvVc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=; b=wr6WSfWKOgf8AYOn9sDyuCeY99
	g40MGtweTRx1GiPHgOu5rnDuNQF04K6s9s1NcYPPCRl57W75zvyhi/L8MvZERklgqgcspXRPVaKkN
	vpCKGQyCqR3766V3kpODqbL87rHps9TS5TGE9euW0RSbsRGnfP2EX4jWXUJd7UFPDagIDeNUl2suE
	Xh7anAglA2nHWF9ZgHiYfIwOdwbm1urT6DXF2H+GZhS5M3c/zh12s3DeghcjtTRZD+ktSmYhb9lzB
	rBAkdh6PzaOVQk7jAetPCpvQKaiCVUjGWL1UyTNEr0FnMoZfC4vbLpSuFusYLd6ij7orO2VjZp7bh
	y4yjjXlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacMu-00000006epd-2WgU;
	Mon, 07 Dec 2026 17:19:16 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacMq-00000006eoP-44aZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:19:14 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1641776b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663951; x=1797268751; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
        b=FRPHOvVcI9ziKO1mYdSXovvNTihn3XzgXQdkeWYY+q7VbCb0KtpdYw8MQWb9Myit7x
         iTKff25x95+VQAwnR936cOR5Bkd2ZRYLnZUVtTFoykOXvTRiSDVLSyrwM1xhpWpmaMpv
         QEaKFBC3i8RGvNSvEopvwyF+jdhwa4HuNxFPtjTkCmyehLfSaKrj+3Vly0YBtLIPulEZ
         ZAO8AXvZo/Unz5DUf6V/6ks7e+LZR09OuXt0OUBu2iIzNjS0fC+bf7hjqRHLQ15Du8Wd
         NFhsyijxycMrCaNF59k1JG+7qnTpOwPnm6OLBsN9SA6bZMSp/6wDV+FY+us2FmG+Zi5J
         Hq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663951; x=1797268751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
        b=fR1n0rG2Yp/N5+HxeR88dfpZ2uwUezBvDRxsrQokkqtN8N54UGFqsQEp7az/g2pK/w
         p49PZNFw40phOVeNltY+jMgRgzttURjr9pcv4+urwBd+t+DolK05hzoWi9IDs0E/JQsD
         kAgNYEzywC6vxXd/MKAYrm1KJiyM44R3o8GLanty5oCJPDzD3U3CfoVB+rjXD/gawFm+
         hjd1nZv6mR/LdLLyav3KR4cKiwTYyiEPBjNxECPw5urSH6xdeTGfGS1HlYR7rmRYCXyJ
         XHFKuHhnyFVNYPUAg5m3x+YIdGr7Ls2TMW5MlhMuXLsLS9xoH1wwiajcVVY+gOiM3VZz
         Q3yA==
X-Forwarded-Encrypted: i=1; AL+hErFQoJsOHp/q0etDqLsXL8N6qBBVxmtPMJV1NgPLQEwNBcQtOgmJtbwf5Twkkcn1yStzLH9wILAPrtxPSGUs7Yae@lists.infradead.org
X-Gm-Message-State: APuU4Z+PeGJqRnVQd6lOC4guo15TMdhi+Uml2j01yc+61eSAiFGXTBlX
	pqw0lW1Q/i+sQXcFyVPqTTsR6cRlW6gidi9PozShTHmfMEphqCUgtiDX
X-Gm-Gg: AZFdTZfNUN0amE30Vl5fSBjVOXSm4S5wS2wBGH8SJ2y/+6eIHNVzPdQ/OVQ/gBa8y1W
	nLaUdsZ0maV0pemfCScBUgbRKAuZ5cphDQ0a4NzCQ4wdqq2Lx5Y/lbUPmUSI+Ker1t53jWOz39i
	kQgh5jFuUz3zpNJRh31pmR2jJQieuo14+cZ3uaEEkf7wOtaLhi5Z1ijzipF6ObbZ2AtZSrSfSg3
	7DgRA+M7XhdJ55RmZM+6srdO7JQAQtWFXonwYDILyIHD7YYNSB5QvULjPEOQUYhVo6EGqyiDnln
	Mt0NNYBTFbHRRbYFoLCkmNISmRvvHevmEvL+IrcTL7yXvo21Au7Go2wL7BqF26ETfPAzIBTfLJR
	sDc7AHxulGULVkArzO8S5fHdndcitUsVTRKXcK/Fr8l67qlq/4Xez0u7YqSGkf0Fm/xh+5vCzLX
	SeqYT4lrKhjZVG9/1KKgIeeDd+LxYeispSO38ctwrcm1nPzVa0xBxVtnpWZpd6ygrfxKZJ1YvQb
	Yezl80lclEQ6rvdVrpiM3k0aqo1jlwGwEbuL3i/gquc5XHJj1Nvz4Fad7us7aHWGXXzyzswYY3Y
	ZZzFaITGXV/N2IZbArsxyJ3WLGZ3xddUlMNF2f8aFDAI93gUdmY9eZapa0aWiH3M1woUgbkdDTx
	bZ3vBile0g8TRvn8bM6Xk4DMUwWEE/rMa+3GGN7BuSqvsMUdzLJiPe1Yerpfep2Vf
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr8909182b3a.48.1796663951207;
        Mon, 07 Dec 2026 09:19:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e03a36398esm3382231b3a.40.2026.12.07.09.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:10 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: linux-pm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/rockchip: cdn-dp: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:18:25 +0800
Message-Id: <20261207171826.59058-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_091913_015983_196F6516 
X-CRM114-Status: GOOD (  12.02  )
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/gpu/drm/rockchip/cdn-dp-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/cdn-dp-core.c b/drivers/gpu/drm/rockchip/cdn-dp-core.c
index 335177aacdef8..6fbd2fca16533 100644
--- a/drivers/gpu/drm/rockchip/cdn-dp-core.c
+++ b/drivers/gpu/drm/rockchip/cdn-dp-core.c
@@ -107,7 +107,7 @@ static int cdn_dp_clk_enable(struct cdn_dp_device *dp)
 		goto err_core_clk;
 	}
 
-	ret = pm_runtime_get_sync(dp->dev);
+	ret = pm_runtime_resume_and_get(dp->dev);
 	if (ret < 0) {
 		DRM_DEV_ERROR(dp->dev, "cannot get pm runtime %d\n", ret);
 		goto err_pm_runtime_get;
-- 
2.34.1



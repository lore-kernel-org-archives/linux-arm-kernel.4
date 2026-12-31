Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C17606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 12:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D3NZoBUx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/Nr44Id
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=; b=D3NZoBUxe7bGxgcsR9Gnrt/Ps7
	HVPCRbiKk+wKNN3JJT6BUWikJqe89sW/5Uc2uTsFBC0mvlRyhRqG/ex5EDo3avWJ/be3NN5+5iS8U
	IJCnQ+Em0b6gDQyMDt/WHCSpSerhv+wAUzZleWu3JbYIqoxASe9eJUYAooyLovo7SEPC0acsKE8bq
	V53Aymy6W6gAB8uuaE7YCQLSX3xgdpRo9rwLqTZBoBfQnT1wYkBW8cX34xHwzzJzQuf9qQtRkZ6PY
	9v+atQKsFVoswTMmoFrH688NL3Wi3t4RZBQq1jumYuet0RvVkpUXFRGinlFkdx4Rk39pLPcPXAkMd
	Cxo4shKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFGr-000000005cg-1pAc;
	Thu, 31 Dec 2026 12:28:41 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFGo-000000005cL-2fXN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 12:28:39 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f7a7d28898so53257635ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 04:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798720117; x=1799324917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
        b=N/Nr44IdgIywBfWqQftm57+pXRVgH3DzqBXtAzslQ3GlpwWt5S4IT3B/TxFuWmorEf
         jOyHUlQ67YFwPeVC0YTvmC6ZvwsvIMdbiJVJHw1L/o6NPmJaKVpgA2zN/Pt7mkrNLIwe
         B+Uu+kwfvMG8TWg64MFhZeK2KTgQdPlDq7W34Q/xpyfz0RvwgzYLoBjHsjsq0BpIl0Av
         BVL91VrL/96XoRb/NW8QnT7qfVR7mHCfmKsmuNkm/0HWQILTlR6LXN5XNLoBkyWV+XZR
         jpb8W3Q3Gc3659Uw2mWjsbJAECHXY5kclxZDkIkTjeqdSQBxoz8bK9QmlwwZUa34vE0e
         ex/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720117; x=1799324917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
        b=jdH5YDAGxKQzn1lQxESyTMMsNQrmW3JGop16kdNxQGH1BBOhYbJmXfKTD5l3QegXBU
         YbFdyZCUjkADQguBJFbcSsKePLa6AIkpc2KlduNHPdZFwBAQo7KliprQCqe8Rx8LDrPj
         GH2m2YpUlt9xkXEyOUseutV7wdscyTuhpS6LuOv4li7OquDPuQ7gI4u+gPNR4Av7s78U
         hjcIIFaq9cIdl+YUdNqCjDkQsdjeknkf96WEywsFXQaNAlUgAzmrSfRnzWLa433xLZV1
         /AcuFYXZcXtX7Gj/QOpjpjudahRs/QEzbyAjel8q/rIws1U+h1fC/eX7pIks1yfz+t0j
         qEwQ==
X-Forwarded-Encrypted: i=1; AL+hErGwrSvGvZrlfBtybNKCs7I6dOvS67hI0MBJZvE+77x1/pocdlTsbcYBKaB4Q1lXqfbkfjdipD07w+AmlXdj0e3B@lists.infradead.org
X-Gm-Message-State: AB4q+uHhOACwbyXe/aOx2lOaP3Ih3ptprPC5JxR5H+2i+u6/TzUy+cvw
	bz5KgQQygYRv0cHJzjB6+OflJtqxlGKjs+Tbid9vq21vHf2YRBc8qcfK
X-Gm-Gg: AZFdTZcAAa44DkwSmtKZ7Ge1ruo/8rlHZVISCjJOobSDOksymdYkj8FrSfAikP1KPjk
	dLP52s8xc9btq2r9KVH7OHv3WuwBbrRBCsn0Lh1Ua/nWBOPHA2ipz+JnWmHstvCPP1mONgHsywa
	uS1Hju1mv+SpSfkR6K7b252eBTuYGfoBSMD3oKd0Ba2Jisqz634VEaTkUgvZHlQa07b6KbzoPrF
	bU5S/7ThuZqHVw6/ctqNBlR0iYwP8dciMTndXtcvqRsTrjPI46eLM6gYqq+7ABoRwEJ633UDtKT
	lZM0fVVghPUokGU1mdo+cZz8AfCwrUHrfwxjREs6QhYZK5wyGUqFXyR6MabZkHftsl+3nh+5LCu
	ZhNHs8+vYRQvFKGxXt0qOsRtyQ0DkxW/pnMu+BydyS4gVxaIKqVroGg0dgR3aYuZrrFrg7tSyA5
	he/tlctqg1AqABPKBO3Kuy/H29mhi7z4BH6JiFg/2+r/l6OT7dlhlMCdnY3x03Kij3C6j6Fnkqt
	WhJir6UtTjWY5RIwJkDwajoEjiEBxjuBYU/Eoppz4U05OeaPxAtVJN/LudXceLx3TpBoVUc4IXs
	dYABtO9oOV//IY+PXv5IF3d4ejQT0FyAkhK4xod9wy8Re0DTY09hhLT6Odyg9AcZQgpKg6UMApA
	PwqKL5R5sO5tsYfYLMyW7u59nnQ==
X-Received: by 2002:a17:902:ef52:b0:2f7:7005:cfd9 with SMTP id d9443c01a7336-2f772128cabmr232013575ad.33.1798720117490;
        Thu, 31 Dec 2026 04:28:37 -0800 (PST)
Received: from mika-pc.. (n49-191-103-189.mrk1.qld.optusnet.com.au. [49.191.103.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm200633305ad.43.2026.12.31.04.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:28:36 -0800 (PST)
From: Michael Vowles <michaelvowles571@gmail.com>
To: boris.brezillon@collabora.com,
	robh@kernel.org,
	steven.price@arm.com,
	adrian.larumbe@collabora.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	peter.griffin@linaro.org,
	andre.draszik@linaro.org,
	tudor.ambarus@linaro.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Michael Vowles <michaelvowles571@gmail.com>
Subject: [PATCH] drm/panfrost: Add support for Mali-G78
Date: Thu, 31 Dec 2026 22:28:12 +1000
Message-ID: <20261231122812.32826-1-michaelvowles571@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_042838_686361_1D669F2A 
X-CRM114-Status: GOOD (  16.71  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mali-G78 is a Valhall v9 GPU that uses the Job Manager, like the already
supported G57 and G68. It is found in the Google Tensor (gs101) SoC, among
others.

GPU_ID reads 0x9202 on this hardware. The table entry uses 0x9002, as
panfrost_model_cmp() masks out the minor architecture version and the
architecture revision before comparing IDs.

Take the list of hardware issues from Arm's GPL kbase driver, where the G78
is called tBEx. All revisions need the TTRX_2968_TTRX_3162 workaround, and
r0p0 also has TTRX_3485. Unlike G57, G78 is not affected by TTRX_3076. The
features tracked by panfrost are the same as for G57.

panfrost has no workaround for TTRX_3485 yet, so on r0p0 the flag only
records the issue. The r0p1 GPU used for testing is not affected by it.

Tested on a Google Pixel 6a (G78 r0p1, 20 cores) running a 7.0.6 kernel
with out-of-tree gs101 platform support, using the same model, feature and
issue definitions. OpenGL ES rendering works in an offscreen test and in a
Wayland desktop session. On the drm-misc-next tree, this patch was only
compiled.

This patch and its description were prepared with an AI coding assistant
(Claude), which compared the issue lists, wrote the table entries and ran
the tests on the phone.

Signed-off-by: Michael Vowles <michaelvowles571@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_features.h |  2 ++
 drivers/gpu/drm/panfrost/panfrost_gpu.c      |  3 +++
 drivers/gpu/drm/panfrost/panfrost_issues.h   | 10 ++++++++++
 3 files changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/panfrost/panfrost_features.h b/drivers/gpu/drm/panfrost/panfrost_features.h
index 34c6584..faf7c10 100644
--- a/drivers/gpu/drm/panfrost/panfrost_features.h
+++ b/drivers/gpu/drm/panfrost/panfrost_features.h
@@ -123,6 +123,8 @@ enum panfrost_hw_feature {
 
 #define hw_features_g68 hw_features_g57
 
+#define hw_features_g78 hw_features_g57
+
 static inline bool panfrost_has_hw_feature(struct panfrost_device *pfdev,
 					   enum panfrost_hw_feature feat)
 {
diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.c b/drivers/gpu/drm/panfrost/panfrost_gpu.c
index 6081b27..2c54f86 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gpu.c
+++ b/drivers/gpu/drm/panfrost/panfrost_gpu.c
@@ -245,6 +245,9 @@ static const struct panfrost_model gpu_models[] = {
 
 	GPU_MODEL(g68, 0x9004,
 		  GPU_REV(g68, 1, 0), GPU_REV(g68, 1, 1)),
+
+	GPU_MODEL(g78, 0x9002,
+		  GPU_REV(g78, 0, 0), GPU_REV(g78, 0, 1), GPU_REV(g78, 1, 0)),
 	{0},
 };
 
diff --git a/drivers/gpu/drm/panfrost/panfrost_issues.h b/drivers/gpu/drm/panfrost/panfrost_issues.h
index dd39946..117a250 100644
--- a/drivers/gpu/drm/panfrost/panfrost_issues.h
+++ b/drivers/gpu/drm/panfrost/panfrost_issues.h
@@ -273,6 +273,16 @@ enum panfrost_hw_issue {
 
 #define hw_issues_g68_r1p1 0
 
+#define hw_issues_g78 (\
+	BIT_ULL(HW_ISSUE_TTRX_2968_TTRX_3162))
+
+#define hw_issues_g78_r0p0 (\
+	BIT_ULL(HW_ISSUE_TTRX_3485))
+
+#define hw_issues_g78_r0p1 0
+
+#define hw_issues_g78_r1p0 0
+
 static inline bool panfrost_has_hw_issue(const struct panfrost_device *pfdev,
 					 enum panfrost_hw_issue issue)
 {
--
2.43.0

base-commit: f29e86608869f1f784b3572221dfd01fff8a64e8


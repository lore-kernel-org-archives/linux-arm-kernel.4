Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E29606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MSdyMhht;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsZVKPjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=; b=MSdyMhht3bkLvijhPb7ggsAXkb
	7X5XmMTKuxwvdXU1vqqrHU3DUsTMLrBO+AAcsnq74eXikMupt/vN2loBzOBnrO1nSt/pG1vGHYt42
	Z1Xd77WHGR1PV1IOwf9oix6sZ1kE6vbJWnRSpuW9bUIbrEu5Zh/RuTRyHbu8xF6UdgEbPcO+/DHwt
	0JVedretIPT/sHlS/P8fZVHox+CvBRZ41VgBRVLM0PZSWdRIRDw4/3Q0jwuTgveOxkrBp7kc4t5HE
	UQ3Xcn3XuvFVenquiFZu4pWvs3x4nP1Iey/19bMNISH3iyPRQW+qnxpe1anjMdZAE/6iGK8uoesQR
	fjR42lJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRVP-0000000ASdy-1sRA;
	Tue, 15 Dec 2026 12:19:43 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRVM-0000000ASdL-2zcj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:19:41 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f01f296937so5190905ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797337179; x=1797941979; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=;
        b=zsZVKPjH3Qcomy0/wYD7iRmd9So5wQw0+SUuouArGqzy8KT+HE9JxpKzCOrgSmyYwK
         Xm22MS5OSuuv+sqYzVXAqP+IO7P+rj/2y1WPjEZXHvbep9dg2Y2x5P3XxaOV9zz5PWfD
         +XaWa1PrdqUaUnZDhYFpX7McnVOhJcbyQ1gfZxRd/+hrc8FfqdU2Lk7pwmwens2zG1O/
         nHFhpt1A3TTlsJzYJCn/3NUh2SQkH4d0ahzgCl4tC28AZIpSmifHxEZqcMUIo6j3wQZY
         TLz76ug96bs4te1jRpCn6jTDVdxyYqU2HAJRY1h6OnX/Af03STDu8NTOgdL4ntXSUqpz
         NaBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337179; x=1797941979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=;
        b=KB48FKTwcrxBw6WZucVouOpG/OYKP1Vcs7WgI1qucIU/CwszPyRUXv6OtuqpCuzQ14
         LFHGYPoodvriv4eos+AAKsHfges7BDOQ+2h5uQ244H/8m3tZ86ChFMoyh/1RnE73MyQL
         qFSnushfvpLYIYTz14C1DTFGAx/T2MJDWmJ8uPDwPGNe6xVoMJdTWfgMt02SW+xiGkOE
         lgbblvrVPPzwQiMIXEH4rfkaefm9Ps89Vh4bHN55W8vndhvM7rnU0ZRkrxK3mZMjVmQ7
         Vj04YuM3MIAkEiKLbl+v/u40emUEC8r4YDWovzh3ujSYAhca2VG5pdvwmm97OOh5X3gf
         8VQw==
X-Forwarded-Encrypted: i=1; AL+hErFlaDYC8xLq6rwIYz2U0ufV6enyd5IaKH+3ouPwlNrqLYJkqY/MKD6Lmduj0bgkSFjPHW8OOTCwb4cM6AoNfzNT@lists.infradead.org
X-Gm-Message-State: AB4q+uHEn9f+zLB8lkH05dU0lqFTBNKsu0eNNVb9u7GKGwdQJv/S3HJt
	iH6ygsc2jtIoWcXw6HQ4OjFdWFtSVAawKBX+n732AztSeyy/6+mSBzi4
X-Gm-Gg: AZFdTZe3N8Rx/MAw0hOYg0qlMH8SYQlAvaT1FNmKoYpuc8NpNHiAASpH9H0a1TBmflP
	OEyJ1Zgb7mDgyYlshWjynEE5Qit06doDgbd94XRwO4V5qEVpk/UcmoBil4TvrQTg9JUytT4iZF+
	ORHmw3ItQW4dSby3aFsuHpqr3hzKO1uEpOF1MhbjYRVP4xmPxDjT0NxvKJ92yHO9ThVNgXMTcTS
	9mms8/9nOD3Cn8IaQZ7JQPDioE6q1t0CqcUmoCwHAOuY9MwR9LVw6og04q/lHtTu0ncfg9PpH0Z
	0JdyKj6jx6Zh+jdjIEXRbFab9j7b/nmK96PKenLCAUpKpML/Or6CdE+WLWNVNOtLWEf5p8sLDxh
	Zghyhv3HpxhdbKigbNaCLkkUnyKqOjC/IhKUe7MRV/O7PeuUiKRxZQTEjD8oS1hO9a2h99AOL/o
	mSa72uT3L5yPwZkncqpEZG+GafDv4YU491RRdMPgy5bf1DefpMUoXbbKc88XW3Tz4Nz0bGj/nQG
	7vTp8qfviYeUfK5BC6QnI4Qg0jIr8aWJBtsKa1eNOt2w8jjD+iXOQTqjZewr8q0pIlmvmHJweVm
	moJ6U0qKfi3Rey8sH+vStRuvDoQTaBWbBU5whVYzIGM4yw==
X-Received: by 2002:a17:902:cf09:b0:2ef:e13d:8f33 with SMTP id d9443c01a7336-2f504802e2cmr18746245ad.30.1797337179119;
        Tue, 15 Dec 2026 04:19:39 -0800 (PST)
Received: from nixos ([103.176.18.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm17884935ad.39.2026.12.15.04.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:19:38 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de,
	andyshrk@163.com,
	dri-devel@lists.freedesktop.org
Cc: chaoyi.chen@rock-chips.com,
	damon.ding@rock-chips.com,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	mripard@kernel.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH] drm/rockchip: rgb: switch to devm_drm_panel_bridge_add_typed()
Date: Tue, 15 Dec 2026 18:19:17 +0600
Message-ID: <20261215121917.1097704-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_041940_754097_EC5D2A2B 
X-CRM114-Status: UNSURE (   9.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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

drm_panel_bridge_add_typed() and drm_panel_bridge_remove() are
being phased out in favor of the bridge embedded in drm_panel
(according to Documentation/gpu/todo.rst). Use the devm-managed variant,
which also lets us drop the manual removal in
rockchip_rgb_fini().

Compile-tested only.

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_rgb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 319a24f46a..2c6ae70253 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -143,8 +143,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
 
 	if (panel) {
-		bridge = drm_panel_bridge_add_typed(panel,
-						    DRM_MODE_CONNECTOR_LVDS);
+		bridge = devm_drm_panel_bridge_add_typed(dev, panel,
+							 DRM_MODE_CONNECTOR_LVDS);
 		drm_panel_put(panel);
 		if (IS_ERR(bridge))
 			return ERR_CAST(bridge);
@@ -179,7 +179,6 @@ EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
 }
-- 
2.54.0



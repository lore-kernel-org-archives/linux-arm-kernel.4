Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4C0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cm0Z+QGb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VmszBZhH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=; b=cm0Z+QGbaoABKpYP0kSNNTifVn
	1lgb7UKJ+muTFLIDF/l4w5+rmHrViAklgpv9llMcLY1B5G2Rs86A0lX390A85VxaQmSYBDe+EoAU9
	WdkOmEWLwvAZP1iJPDNRT/5NpM9LYdAUQ3fwU62d0OXuufB2mBMCpL/XtYeuQG2/ViacC0z2rPg61
	QJdMluk2obfLoWFkrjzUdkZT3f14Nci5x3sXdqLspuse4myrNhQl8UOBQUK3DF6bIpeAAF7MJqq3N
	RXLO6onexSgaEwA9hF4EPUq5BwcR2Le8IJMvWgoiPQgTb+il+kniue5YDZFcLsGm0/yIxtfE4Mn0v
	9zk+z3TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMn1-00000000VXG-3jMI;
	Thu, 31 Dec 2026 20:30:23 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMmz-00000000VWP-3X5Y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:30:23 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15354098eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749021; x=1799353821; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
        b=VmszBZhHVKZGXAtGFE9JSrqkAKV6SCq+TwS09S+3xQEwbRySnB4b0R2SDp8EYMDv8V
         mRPT7DRVZZD3bZMPD/zllSWP19jzGKbN4aqj8rRsXtl9ypBekMASisE18ExQtPTkXmw0
         jRnz4Yg+Lum2c5TQVQq+Y4MhQRXjdtMn2r8GEyj13NqsWTyRFRyvbwrU1eFiv/5ywYto
         gBiNQk17xpYlggDRDyODLtTCciZGisVPKbewL8Atuj3Qmx7CMG0WhmkBO5hOmOqpyxY+
         d5MNmRNbNsr0rzMOqxxxtYbHdFLWR8+xq/aSHcoQZDfkqxQWi7QR/wa3EJWO+VfC6Y+O
         lRNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749021; x=1799353821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
        b=FNwTRl2LwfS77+D2lGfVkrWfunfEREq6aOrY3aXNIe9fO1J9ZnMkh9uqVFHTZntcl5
         3FIJwVjbmIE5kWbhQYYAQibOsfjxTmQuEPzxIv9Giol4okzBLBp+8Ldr/ruofwmk8XrE
         nndRckpPyaLQE7iZ+DlKKsmVk6hn/ulb4ivmvrGH3JnjtgBiM5OMXDSguy/+NHx4Q2z3
         2vK0i7/t5vc/NHbqskcCboc3pwEa6yXvDpbidkK+oYIE119ynhpU3KQZB7f84YRrbUvN
         8uaLsZoOeLrW3Q3y6zj+epLYuYzKMpe0OYUfXoimh9HF67kZ3Ne3RxghMvuMnaalNnjL
         q0jg==
X-Forwarded-Encrypted: i=1; AL+hErGaaf6wAePndRPRBIH/AJlw7fGwChHGfU16YfC7GUI4VkYr34tpGcNblNpvo/flMHXUhFaL5O31s2Uf5B+FsblG@lists.infradead.org
X-Gm-Message-State: AB4q+uEDJ+p8m+EapDicDLt2TJ4pVNoGKec/O3aElenc0xEsUIgduXvQ
	HnBZ/Olm0ofBuP3SjrIorPGrlvtGXAXjUFA0EF/YxnxAjSNSegISL0sU
X-Gm-Gg: AZFdTZfZC3lGb2red2fy1lMeQbqmISsGkR6Z5SlpzhvB9xGFhv5ShYezLarpsfIWDIw
	VkG8p4SMf6ZyCyBtFszTkg5KLiXAI8WYSUvDDKNtK0O8rHqQQ6FPq111Au5L4CBJ55anUgSWIwM
	UwhLKmrr0VvbjIEanzMzXZqSoypqxvJAfYsLytAdbiEnDLbbCvq6Jywr6FrvOLlHshaerggvJzl
	12JEUN7FL9cmCZInAMSJE2VQtZBmtE4x9kjLW46+50XfphE2UvR7XM7kpJ1N8HP4Px47h8ueON5
	1CS5hmam9+HjA89yZmw2OkbZ/ksLYyRN3LEiWcJe909yfj8lDFXsyxlxUbIBxOujkwU3tL//rRV
	J98iopdy08R3pcVEQCk2fonXQCnErjcGSkRyDvPzz1totChKWCHsjblpVt7I424wTEyMFDfTLeY
	zxSXrT7GrXNoNBVYUSNE+O8TbItjrEaymV3l/q5uf9D437jN/I/UnznZ3gfeNTsPbogYDxt6pfX
	BJI9RPTGDBeP3CQBuMyJOZ6s/i9v2TZ9B6lfX7TidNkAACHsBE0FdUr1PZYVaLKsopL8JFdGPs2
	1wbTfe6u7ySmSvK0acTl6utFTU1ewGBMZQQ=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr45630242eec.26.1798749020792;
        Thu, 31 Dec 2026 12:30:20 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm95710841eec.0.2026.12.31.12.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marek Vasut <marex@denx.de>,
	Stefan Agner <stefan@agner.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/lcdif: free the IRQ before dropping the DRM device
Date: Fri,  1 Jan 2027 04:30:13 +0800
Message-ID: <20261231203013.3227143-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_123021_884634_0E38758D 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lcdif_load() registers its interrupt with devm_request_irq() on the DRM
device, but lcdif_unload() only clears drm->dev_private and lcdif_remove()
drops the last DRM device reference with drm_dev_put().  The IRQ handler
therefore remains registered until devres teardown and can run with a
freed drm_device after remove returns.

Release the IRQ explicitly in lcdif_unload() before clearing dev_private.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76..4457dbc 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -222,6 +222,8 @@ static void lcdif_unload(struct drm_device *drm)
 
 	drm_kms_helper_poll_fini(drm);
 
+	devm_free_irq(drm->dev, lcdif->irq, drm);
+
 	pm_runtime_put_sync(drm->dev);
 	pm_runtime_disable(drm->dev);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89069606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jx0f99O/;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=gj3nc1vB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=; b=Jx0f99O/DUShHhCk8cAIvkBqf/
	BZLoLC4OJ0QLVbSp4Sihl35fSVDOZfkXJoYnjxI+qKChpR0JQXLgDJKoEuHYuN5QX1ny9Y7TIUZoR
	eLArN9ATcJRAdx6F5F9tLU9U5+noL1Q0s1Anr+ocsMmiPtAzyD9Tq5KWqhKFR7Y3FPfrlEyRR3eHI
	ACt/nXnlMLYJtRbiL/LpL8QESV1NW7V6EkrSx5UEInlw16GHj2/jdaZvokMyd6X39EjL78iI1bKgE
	8pfrvNcyeCB6VpC0+nJ6EX3YbcM/DiqdLQo9hlJ3RD7bimASRbs9fHiKI0bUUGF7mMkfYyF/hb8h9
	2XDSkpTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxfB-00000000OEA-1yNA;
	Fri, 11 Dec 2026 10:15:41 +0000
Received: from mail-pi2-x0a.google.com ([2607:f8b0:4864:3a::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxf9-00000000ODp-0ppm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:15:40 +0000
Received: by mail-pi2-x0a.google.com with SMTP id 41be03b00d2f7-cdd88425f5dso15878a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1796984138; x=1797588938; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
        b=gj3nc1vBIiyTMAYLMx3l2r3p/SLnHnrja2f/r/4jYWVluD5Sy6ONNyVL5Hs9j5lMEP
         kwUJvudM+bXc0oslz8k63zaoo29z5VBteScBjiytKFGLMJY0I7eHPl01RD7wa2x8ok0C
         Uc8S1X+sDEkQqFjtet9jM/p97RTenk//BzDpOrv1GDJtGMdx8Eyme0+Yvn/3L7zGGqfJ
         +y3eO2ccsExxPk5wtRRLM+/6m7w4CKrD5jb09vg6gnnuMKx1/T+RbWF4sJ86p3KW3xIW
         KoBJV5yKQm+msAUqSlvhqsL4M4x0y6T9R+RiEQelaaG0YWF/Smf8SURGpzZ+Jf195bON
         GRdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984138; x=1797588938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
        b=RUi86TM1/ggwen/LglioQBnpV7+qAE3OjiaX2s4cBd0Q5i0Kkk8eqfm4llsckcZkvg
         T5023FImWpV1jVNwr7lrr+yzTqGngO1f/kop0L1raSwmAaCr5H4UDdSJ6gF+dbat+dBD
         AhWY/IIddcu4j5tfQZUKy7L53urFbKgKUAk0dDrLxncYJByqQ3qRynzju1RwbOqmhWKg
         BDDPyccGDf40PZo60JovsGabCMRgUndciW+UQ6X7fyTu9vpRZ2m9WTw7VVDHI1VUilTY
         MckZ91b3D9oZeDAixhAUSBMUzCmlSDzE3PFV8rawUnPJPLH5bubACe1Dg1Xxma2H6WDL
         Synw==
X-Forwarded-Encrypted: i=1; AL+hErEtTlh5GHlSdB9iuCbLz8MVxbaXm9qHqFTOHSLjRA0l6DKwtfoq5VWRs/AbquLzDBXUekQpoCGrYJ0JhuwTc8c5@lists.infradead.org
X-Gm-Message-State: AB4q+uFMzyNd5o8+MWf/GdrqDsIjZbtfXiClXRbcCo58qSaFNF141ipB
	pdxj8kIpmCTOH1e9FpEGnh9EnUHtbU0OPDb4ZZvrnkFanMuZZulgQjWQn1kN+ALdah8=
X-Gm-Gg: AZFdTZd3Xfov3BoF/G+E/XWLKZ4hKeCby5+4rvR+CU3Ln6svNr/2Dmq22jYD4rYU4gL
	QC9GGb6yh8broSVc125ZGy1mewKsZJD94lkks3S+jweNdkL/KyYb/DZN/SEHA5tL5URIVB7ShQt
	Mlw/UN+ZEH2tuhqN6m0cOKQlLKkhgkB6bnY9dfkfGz4Qu7xGiIyyoWFtNWMZK/8guKXmyY3qKPh
	l/4gGwYl4UvE0oE7ovMLlcrZuI9w1oFYJ+/CRsCcj6E2/4/DiQ9YMflojW2q+bkeqWNiP9XAd24
	B5y/PZc84rDTFUZ+uSW8ITKVdzEO/3YacI6YKOq4ad7xDLGX/0fWKV9e8TNuK53LhU+V/uDvHeW
	A1GqrHS53zYjUocoKn7L12MKAnCISJ89Teer1CMOg/EkA4qFm0J49scxX3TjzXPh4kxk2OSqMIW
	YVsHz9ZzE6Be+UNZEoO2Mcuu62R3eR2CiRdSoSpMwiEtXG8CveUoeob9B76Em2GiBH+12aDzxck
	dUv3bIKASAhbrbDoDwNOFB1X5oBtxOIG9s3/rXp38+wrdm3rabWNvWBGYY/4MNRj3EY0zwFTzp2
	cGANnrF1PyflcIvIXE4NtdAFVb/TXKbnE/lRKDiuqVHTraS4X7xmo/BLOviohTmKsIECe3o=
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr745153a91.29.1796984137964;
        Fri, 11 Dec 2026 02:15:37 -0800 (PST)
Received: from fedora.taild9c4b8.ts.net ([49.36.103.94])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3010858a91.1.2026.12.11.02.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:15:37 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
To: Marek Vasut <marex@denx.de>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Mufeed Ali <mufeeda@mechasystems.com>,
	Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH] drm/lcdif: remove generic graphics drivers during probe
Date: Fri, 11 Dec 2026 15:44:53 +0530
Message-ID: <20261211101453.146516-1-advaitd@mechasystems.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_021539_245918_BAC4347F 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A generic driver such as efifb binds early in boot to a framebuffer
left by the bootloader. imx-lcdif later takes over and reprograms the
display controller, but never removes the firmware framebuffer driver,
so it stays bound for the lifetime of the system.

Use aperture helpers to remove all generic graphics drivers before
loading imx-lcdif, as done for mxsfb.

Co-developed-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index e2173c4d6fc2..c4215edd4663 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -5,6 +5,7 @@
  * This code is based on drivers/gpu/drm/mxsfb/mxsfb*
  */
 
+#include <linux/aperture.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -267,6 +268,13 @@ static int lcdif_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	ret = aperture_remove_all_conflicting_devices(lcdif_driver.name);
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret,
+			      "can't kick out existing framebuffers\n");
+		goto err_unload;
+	}
+
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto err_unload;
-- 
2.56.1



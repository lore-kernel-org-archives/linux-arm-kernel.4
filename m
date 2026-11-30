Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB0E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oXL+UiFZ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pZTiI3eT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=; b=oXL+UiFZkq1jriA+O6i0C+43Ji
	Ga3TGUlIJK3UBuzi248T2dpwROFEBpblHkR/VCEQFU8MFDXZnmyGzuLFPqo61rxYTN6rSdpjkuGk+
	MVEAjAYMKt5WY+HBPZl6EfUnB0aB9rgmk4DinSZWrlFer3m4VPmWAxyIIoPPxKPt0otCuadJSpkiy
	AUhIui+etqXcoEpuREPFbUg+VcTPnFiF6WL9zHaEThAWlXuetx7xsTpjVuHPIxpMwR+OIqKE1j6H3
	MK7MwKYVdKyCFAoA+XhZXCGSXWFdTahH4x8HxJuCQViwB880M2LEUYF6MTbpAj7puiqniJbsXBDDN
	1Rcoa8Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8re-00000005rjk-3dEb;
	Mon, 30 Nov 2026 21:24:46 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8ra-00000005riP-2jFM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:24:45 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so65024945e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796073881; x=1796678681; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
        b=pZTiI3eTdiJLL6f1y+Uk/l51OJXXjbkGkORp44mB4OVkBSiTtHljTMWAIndbVrv+Sx
         ivppQF4WdevdLwcUpERdqyCmylJfUTDh+136ep8gc7r3BURQBStMQ2Xswl7x6hP89R1V
         S8od2Ha2M6wiPUvriHo3wn+e5LXfzLByfwcTVal/1nVV6nNjoKn2wllkvO2Zfp3ZMuK8
         I/ZU/f7KQ3TMh61PupbDDJytHmIMBCPITbVYzKvBtB4T4EgMWGPT5wcviX7gGzmuEerX
         2pjlWqZxxg7DFki6m7+ZiH2F8qVYagxZxUBgBSfnXo4WTyKVy+8oe7955mifisWP0bQd
         L6zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073881; x=1796678681;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
        b=2lRJ5T2im8VsVayix8XCjjL7VXoIRwuzuK9wq1GRuE0HDvkijZpzLUpFyAn4t7dKMq
         Xz9ajdg4ojLhuOhI2aK21BRvJxeh0TypODvDjLqqcf3laIHaFYfYdVEDZ7pUm3SC2MfD
         4qQb97qTRbh38uFjKsGqgQSm7BSttg/9l5PM53AJ0PTwPTpwiBiYWhVosyf6daoxtOiL
         nUpwaEy8uaeU+L7gG4zy28rihkSjOk++z8zQda6ZG5ytPYUktFOuDLdQVXO/cTQLs2v0
         v9I+fFxloTBlI44HzusbOiJyWhhE/5ujk/uLMfjsGWK2dAWxTJiN3S/+m/k5qIz2/Ryk
         Wh1Q==
X-Forwarded-Encrypted: i=1; AL+hErGYGoqAW4WaYCjwbGSMXtVPhZfNWOUB0QzxzPi/ieC8IdC3JYaGroBdnOKQXROjZ2z2R3mM1fUBDnY+gGCuoYGo@lists.infradead.org
X-Gm-Message-State: APuU4Z/EAJ8Z1nH3aj1zv28iIcTOyew448w3AGGJeuOzfrR5w+6YEG90
	Tu/njXB1oRs5eHWav+cpLIvFNEFknf1k+MB8WNUl3JnVQ5zlPqe6wQzMQHlOiy4E2LM=
X-Gm-Gg: AZFdTZekX3BTimPdz+De4tOdH5haDkqaFAcqOjZV71pmA48Urm7ZXu3fFe70XKPvbsJ
	CcPp22hafThlVW6Z7ZhMhvmaDQDppsTtEBRVYlC8ORZOvY4SplVWqtRl9Yaa8jDaVBGSqzy2JND
	Smfolx1Fppu9IqSMjUMWBWCgaeEMU5pCWJf+kMmpWciTiibNY/gY6ZrIVjFNowQU3qlo/WHJ7Il
	CYny+Z87D0YnBgaRa8oWTYtw0KFJXu7cnoafDylK1RU6HeaiId3I0QU+1GMH1vJxPyIImV4MksB
	jDfHjOP440cgPY7n6DEAi1U1AuLTKi0FcVCEjLOOttNjhVzYDjOT4nimKyfiUEOjk/VXFLA3Tc1
	B0uZUA0bjmCr7Uk5OP6yZO8cKVLV2UnbRf3Qv1W9KDOOcNAIyt9nXzVuaBNzvEeYBRJj6liRcDs
	CdxwOtlrkiz96scYdwVX0tif1QabGLSwoJ5Ig8FiHaej/qfj2fyhyz0NZcXbcJ4KksXzYakIIqP
	bi9lpTnZ2mcOgsd0UQgT5Z5o24OcP0ArDDIV/2X5++ZifNnMBdpEFL68vIzVUr3A+GHNSchx4Lj
	kydFqHclMgGj2GLi9LAX6u53CFCoxCIRhSg=
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr682828235e9.27.1796073880586;
        Mon, 30 Nov 2026 13:24:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb853c9170sm1014672625e9.14.2026.11.30.13.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:24:39 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] drm/sun4i: Don't include <linux/mod_devicetable.h>
Date: Mon, 30 Nov 2026 22:24:29 +0100
Message-ID: <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=/pnBtdiB8FjuUMn++zYHkwbuNCsbAxiUuUbzcRZUc8Q=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDemNaXQ4TdYtdVNdr3K09+m8NgpCBflQpvOZG x4sxvh6dzSJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw3pjQAKCRCPgPtYfRL+ TqSTB/9V9ryOHV7F25uN/OMXDVH7W3VvK8fJmkmbpuEDDE6Rsv7Ti2pm6+bSeRFZGwgF5Clt1VS v6plNRAjwhuMzEpibbH4PIzRo+jpgJ5WsXimg8dIkWaJGUyPE2HSHb9BQ9ywOBLWmuct78Qx6tg I4AB/MtxHhFnGbELoBGV3vVyCTurIn6Df2X7NO1RwKfZCxeDHsFlMYqCHDoBwdz0tRdgA7kfSlj T489LQ608V6FStf80nEGxKgk54KrTaV90jHakafLYXjLp84Duc8lWMvoMa1pR5NGt3b+ZKqUf1K +S+vAHabrmLb3wMs64fsqMtrzqshIqAvtzzQR1P86RQVvyGQ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_132442_706846_AD107AA8 
X-CRM114-Status: GOOD (  13.34  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<linux/mod_devicetable.h> provides many *_device_id structs, the sun4i
drm driver only uses struct of_device_id. (See

	git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" drivers/gpu/drm/sun4i/

.)

So only include <linux/device-id/of.h> which is enough to provide
struct of_device_id and doesn't introduce all the other structs and thus
reduces the build dependencies.

With the goal to remove <linux/mod_devicetable.h> this brings us one
step further.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/gpu/drm/sun4i/sun4i_frontend.h | 2 +-
 drivers/gpu/drm/sun4i/sun4i_tcon.h     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.h b/drivers/gpu/drm/sun4i/sun4i_frontend.h
index 61c24088772c..760590f67862 100644
--- a/drivers/gpu/drm/sun4i/sun4i_frontend.h
+++ b/drivers/gpu/drm/sun4i/sun4i_frontend.h
@@ -8,7 +8,7 @@
 #define _SUN4I_FRONTEND_H_
 
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 
 #define SUN4I_FRONTEND_EN_REG			0x000
 #define SUN4I_FRONTEND_EN_EN				BIT(0)
diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.h b/drivers/gpu/drm/sun4i/sun4i_tcon.h
index fa23aa23fe4a..ee2c9927a941 100644
--- a/drivers/gpu/drm/sun4i/sun4i_tcon.h
+++ b/drivers/gpu/drm/sun4i/sun4i_tcon.h
@@ -14,7 +14,7 @@
 
 #include <linux/kernel.h>
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 #include <linux/reset.h>
 
 #define SUN4I_TCON_GCTL_REG			0x0

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.47.3



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC816606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 05:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jrml1/Ht;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jODjqXBz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qbKV/owhR49oDI3092+p5exjLdHl0fVaGPi64F9M32Y=; b=jrml1/HtQh/CmPf8LO89pPOCCQ
	/lW0KrNx+aVZUfXu4JAadF9tFq+qhpOK7ylVUKd7U2wI04OCuXgIIlQP3k94GFi0tmGf/7xDpEM9g
	mavDAdmFFmpzrOgCF3VC0l2qrGwA4XxTB2Fjge55Cu498qQrlmhpX6ZxW4LBTPbYGWpcGJYZQoj8d
	78caI0xXNntfbkUGXVReSXU8iPE/wli0taUNHLzo/1MXHvirZ74XuqwYI3p/uzIlq8805nXwzSCib
	s++eOLvCNrwF4+6ppQ+7v5CgS9tC/c+PdxnXPKBWUDmIEyEhJMTCnsMpyBBpCEmTP3rKiLHjg+GCv
	rKAmJ9Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccUe-00000003zoJ-25VC;
	Sun, 13 Dec 2026 05:51:32 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccUb-00000003znv-2wFY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 05:51:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=qb
	KV/owhR49oDI3092+p5exjLdHl0fVaGPi64F9M32Y=; b=jODjqXBzmTgZ2Yurdv
	KbwBN56PMCLgqZAtafY1fx95xlpxNE9nc+tKG46FOfYXLEe7JBu807MQ/HSyfx4k
	LnyfW8QQYvIKFOMAklWSGR0YPy56aItGtRCtFf+jlzQX5QrrRB7uavihFap3my1O
	rSvbHebwa47RKzUartmrvkxKU=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3dxVIMh5r25emOQ--.5642S2;
	Sun, 13 Dec 2026 13:51:06 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: laurent.pinchart@ideasonboard.com,
	Frank.Li@nxp.com,
	martink@posteo.de,
	rmfrfs@gmail.com,
	kernel@puri.sm,
	bod@kernel.org,
	mchehab@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] media: imx7-media-csi: Fix video device leak on registration failure
Date: Sun, 13 Dec 2026 13:51:04 +0800
Message-Id: <20261213055104.940957-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3dxVIMh5r25emOQ--.5642S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF4DCrWfuFyDWrWDAFW5KFg_yoWkurgEkr
	4F9F17Xr18Grsakr1jyr4fZrySyFyDurW7JFsIqFn3C348uFZrXw4DZr12grsIg3429Fyq
	gry5KF43Gr9IkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUU8pntUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7goBoGseMkqdwAAA3V
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_215130_189459_BBC644FC 
X-CRM114-Status: UNSURE (   7.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If video_register_device() fails, the release callback is not called
and the video device allocated in imx7_csi_video_init() is leaked.

Call video_device_release() only if video_register_device() fails.
If media_create_pad_link() fails, imx7_csi_video_register() already
calls video_unregister_device().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: 05f634040c0d ("media: staging/imx7: add imx7 CSI subdev driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/media/platform/nxp/imx7-media-csi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/imx7-media-csi.c b/drivers/media/platform/nxp/imx7-media-csi.c
index c6eb4cd5b0b5..3e084f2ffff3 100644
--- a/drivers/media/platform/nxp/imx7-media-csi.c
+++ b/drivers/media/platform/nxp/imx7-media-csi.c
@@ -1615,6 +1615,7 @@ static int imx7_csi_video_register(struct imx7_csi *csi)
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		dev_err(csi->dev, "Failed to register video device\n");
+		video_device_release(vdev);
 		return ret;
 	}
 
-- 
2.25.1



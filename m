Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97744606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCOb/kPd;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OPjcTdql
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PSXN86/AUhHMYiYVhP2EsLU3Bi3wT2eXYtqHbyr6IiQ=; b=QCOb/kPdT2UcKl
	gGbqc3ZdFnNTEqE6YWVza+tWS778avCKdhoIW5aRBVJO+Rn8m9ro767EmmFb830ks0qRO51Az77q4
	bi/hu4GswMAL98diz6oZGjAmrMbt2QHc+yFytanSZ217x3dgS5QzG34m0APJmZANpO3jyad2Va6b2
	eVXBp4cNnyS8HMP1oQ1hO5jDN+Ss3Vjvbhr3EOU8pw4/5D8/3IIUR6b1fdqdMcWrQ83tqrHIgDT2p
	juOJwIF0oRR3d0GrSY/2TbpdJEmsMTH1ORwXbelNFcL38uSrC7nMFgA7VtRizudw8SiuJngVTlLbw
	7KwmC3IFe5S7g/W2VW2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKs5-0000000CipH-0oOW;
	Wed, 09 Dec 2026 16:50:25 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKrz-0000000Cils-3sIq;
	Wed, 09 Dec 2026 16:50:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835017;
	bh=rhWkKKVVR8uiQNFzrCanmduhaylYoU1Ty/yWOYP/br0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=OPjcTdqlAsgTMUT6knWYHrvwuXoAZQIer42lpQa6hc/UYOwe08CITaR+jkkhBgje2
	 ONk07fsFoE1Yma0P+wVEoob89AiWc0uKkZPB1wpMxnWuDoeDWua3tP7d7eyBdFE7LA
	 YvgqZr70/xIBMbUUpvYqdL98nchRgJMOfBOE6QMLi2CeRtcamF/ux7NF75Xx8GR50k
	 /BB4iGNhs8dQHGF+uzs88YJvUGXbExIiJb754PAVRjaB1JOhbKsjgddO8UAfONxLip
	 Ptlx7X7HxjAIG1U1nsQo02wD9+mxyGLJGIl011nALREqEa5e0xqfLnV/RFB3DDgPvb
	 YuAdouFJVS4jA==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3AC8717E0183;
	Wed, 09 Dec 2026 17:50:16 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:12 -0500
Subject: [PATCH v7 1/6] media: v4l2: Add callback for show_fdinfo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v4l2-add-fdinfo-v7-1-ae4a290985b7@collabora.com>
References: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
In-Reply-To: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085020_117738_FB0F6B45 
X-CRM114-Status: GOOD (  14.35  )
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

Allow v4l2 drivers to add information in the fdinfo file matching the
opened /dev/videoX file. The core prints the standard "v4l2-driver:"
key with the driver name and then calls the driver's optional
show_fdinfo callback, added to struct v4l2_file_operations, to let
drivers append their own key:value pairs.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-dev.c | 26 ++++++++++++++++++++++++++
 include/media/v4l2-dev.h           |  6 ++++++
 2 files changed, 32 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index fd267fb74905..d19c080881a4 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -481,6 +481,31 @@ static int v4l2_release(struct inode *inode, struct file *filp)
 	return ret;
 }
 
+/* Override for the show_fdinfo function */
+static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
+{
+	struct video_device *vdev = video_devdata(filp);
+	struct device *parent;
+
+	/*
+	 * Hold videodev_lock until the driver callback returns, so that
+	 * video_unregister_device() cannot complete, and the driver cannot
+	 * release its resources, while they are being accessed.
+	 */
+	mutex_lock(&videodev_lock);
+	if (!video_is_registered(vdev))
+		goto unlock;
+
+	parent = vdev->dev.parent;
+	seq_printf(m, "v4l2-driver:\t%s\n",
+		   parent ? dev_driver_string(parent) : vdev->v4l2_dev->name);
+
+	if (vdev->fops->show_fdinfo)
+		vdev->fops->show_fdinfo(m, filp);
+unlock:
+	mutex_unlock(&videodev_lock);
+}
+
 static const struct file_operations v4l2_fops = {
 	.owner = THIS_MODULE,
 	.read = v4l2_read,
@@ -494,6 +519,7 @@ static const struct file_operations v4l2_fops = {
 #endif
 	.release = v4l2_release,
 	.poll = v4l2_poll,
+	.show_fdinfo = v4l2_show_fdinfo,
 };
 
 /**
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index 2e0f6d2e6a78..51c283a8335e 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -191,6 +191,11 @@ int v4l2_prio_check(struct v4l2_prio_state *global, enum v4l2_priority local);
  * @mmap: operations needed to implement the mmap() syscall
  * @open: operations needed to implement the open() syscall
  * @release: operations needed to implement the release() syscall
+ * @show_fdinfo: optional callback, called by procfs when userspace reads
+ *	/proc/<pid>/fdinfo/<fd>. It is only called while the video device is
+ *	registered, with the global videodev_lock held, so it must not take
+ *	any lock held by the driver around video_register_device() or
+ *	video_unregister_device(), and should return quickly.
  *
  * .. note::
  *
@@ -212,6 +217,7 @@ struct v4l2_file_operations {
 	int (*mmap) (struct file *, struct vm_area_struct *);
 	int (*open) (struct file *);
 	int (*release) (struct file *);
+	void (*show_fdinfo)(struct seq_file *, struct file *);
 };
 
 /*

-- 
2.56.1



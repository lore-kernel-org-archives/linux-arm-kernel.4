Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365E2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPgOOrSI;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ltd2NSe8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0dDK+ZqdM41yZagnnma/Dvkduz+RxiCeHfqgol8nZF4=; b=yPgOOrSIm7cgB/
	bv8NC2v726NnWVIDFM0niQedE32a3Ewex6Wg+x2RlYvSAnT6QFwGMWeMsx6ESm0q9J4YVo9BjKJ7n
	n//zBdNzNdxpoW0lteiRpHkZ9A0q22attJ0GS0vXtbVrACkdN54AaaTqXoQUQ9VLs78yBtPjer9+b
	ShlcLdFIFMrwNs4AkKOj/hLX/lU3IT7UX4MaMAQsu5jfXthybZSeKKQdGzn/yndEPuq8dNHg8ZqsB
	JzfMas8SXt4JMsZWYGkB13H3p3kZlEcR/K7G31/6id4AMTJOZ4VeZhIxvyyiXUumS98ZX9JlHhvKL
	HOrH0n4ZbeV5sENvPktw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaamv-00000006EsS-2npb;
	Mon, 07 Dec 2026 15:38:01 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaamt-00000006EqP-0GHQ;
	Mon, 07 Dec 2026 15:38:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657877;
	bh=0rfUVq+J4HlJMO96NCj6AfSNG5Ir7d0cPNPUz04njtg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ltd2NSe8QCw4QyB9L8a+XfZYrb9dsQMeUKYfFCG9sQGCFu5IOIVL6iFwPA1NQWlhN
	 u30CxtqIvjIDko/oc53bu4TDESTCFiDX7sLgLjBHXkaiz6Ynj2Htlnl7V1xdTzgaqv
	 14B+dKNN1Gj9OvIwYVCGnDGtx4md0wbxtZkqFM3saDx+j2U8zKWdeJSJDTdllIkC9S
	 5zFmwvzZK4e+XFqgVLBOjJbxPEAtLyKMP4OOnsy1tUqP1OwbljdsoyYyaAnm3/u28a
	 tkDlmulLSLW783gu0mfthlgrO+sLfcyXZq0ZLXS6A2ZDA+CZZbol+Q6q9C6NrbUtdU
	 UqOWQO4RPUkdw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C8C2217E0967;
	Mon, 07 Dec 2026 16:37:55 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Mon, 07 Dec 2026 10:37:47 -0500
Subject: [PATCH v5 1/6] media: v4l2: Add callback for show_fdinfo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-v4l2-add-fdinfo-v5-1-635dab3d0e5b@collabora.com>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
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
X-CRM114-CacheID: sfid-20261207_073759_276485_871E4053 
X-CRM114-Status: GOOD (  12.06  )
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
 drivers/media/v4l2-core/v4l2-dev.c | 10 ++++++++++
 include/media/v4l2-dev.h           |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index fd267fb74905..35ccc1fb1c29 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -481,6 +481,15 @@ static int v4l2_release(struct inode *inode, struct file *filp)
 	return ret;
 }
 
+/* Override for the show_fdinfo function */
+static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
+{
+	struct video_device *vdev = video_devdata(filp);
+
+	if (video_is_registered(vdev) && vdev->fops->show_fdinfo)
+		vdev->fops->show_fdinfo(m, filp);
+}
+
 static const struct file_operations v4l2_fops = {
 	.owner = THIS_MODULE,
 	.read = v4l2_read,
@@ -494,6 +503,7 @@ static const struct file_operations v4l2_fops = {
 #endif
 	.release = v4l2_release,
 	.poll = v4l2_poll,
+	.show_fdinfo = v4l2_show_fdinfo,
 };
 
 /**
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index 2e0f6d2e6a78..258b3e7a76e7 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -191,6 +191,7 @@ int v4l2_prio_check(struct v4l2_prio_state *global, enum v4l2_priority local);
  * @mmap: operations needed to implement the mmap() syscall
  * @open: operations needed to implement the open() syscall
  * @release: operations needed to implement the release() syscall
+ * @show_fdinfo: operations needed to implement the show_fdinfo() syscall
  *
  * .. note::
  *
@@ -212,6 +213,7 @@ struct v4l2_file_operations {
 	int (*mmap) (struct file *, struct vm_area_struct *);
 	int (*open) (struct file *);
 	int (*release) (struct file *);
+	void (*show_fdinfo)(struct seq_file *, struct file *);
 };
 
 /*

-- 
2.56.1



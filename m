Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31EC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4MtXaDko;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SYBI8alG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wTOzWR35tVB3xjXuZPP/9rpV+TwQwygdJhYyRbV0s2Q=; b=4MtXaDkow6lKsr
	kFP7WlylcQINN5P9Ax6U//Qbl0EbOqcS0yJF/mf8hNPT7ti5GqkEH8C/XxMB/bKEfUpREzI2fOFUL
	pr6+TL3mNTGTMDEL1tzJJVa9iS3/erJNc++bPczuWJEUUCFi/RZAOaBP3IwgWmZe9FuxYIde4ZDLk
	BEgK1CJw7VZBRuI3OjwTuR4LSUyGcUZbVBlISnjW1LLBOgaG6be7O4KliTKLaOeRO83+nOhUhdwuI
	n2q/wwZ6Xz2WNr98Ty1CAD/W613eJPibDkPUnAvEvADp9wLJ/UmUf3SGfqN/klWhNczZNiCB7IpfV
	ZCPKYbKLOZeqYHM8tYaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Rp-0000000AMJU-1eAA;
	Tue, 08 Dec 2026 21:10:05 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Qw-0000000ALzA-15uL;
	Tue, 08 Dec 2026 21:09:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764147;
	bh=Q1DlVxRUp34+cJL/Yh2PlWbQcaY12W1PIwqM0o7Rp1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SYBI8alGdWnEnbep54CZDHvDnXbP3unZmHkIxZjYObBwckNCTW2kNB/nzEfG+KiTw
	 yizfLpRwIj7aIVlqLCIHCvbAHobrAkvPPsZjB2C/G8uzVy0PztsFWQ/htYVMk7w4Cb
	 9qQUkP4EsfJHASljjhgSvH55eDZO4yxoYEIvJ+MeYhpjIKn8vZJrE8rJBzpnvnfvZq
	 QFmOQRj9q+0ZX7AAB+/gfslYD0PL2m+aeA8OfmNWTH1/8U6/oQfnDBIyJhJenRlJj2
	 MmVpaYb3IQ+U8VsAxU/QVbGY8/q4Kzu5SZEijKstV3yZO6ht4DoiKMtn2YOou4H5EW
	 DfjXViDBGYxnw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D1AB017E12B9;
	Tue, 08 Dec 2026 22:09:05 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:38 -0500
Subject: [PATCH v5 6/8] media: Add stream on/off traces and run them in the
 ioctl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-ftrace-v5-6-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
In-Reply-To: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_130911_854746_A19FEFD9 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Automatically trace stream on/off events for all v4l2 drivers.

The queue type is also logged so that userspace can identify the possible
multiple stream on/off events per stream.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-ioctl.c | 22 ++++++++++++++++++++--
 include/trace/events/v4l2.h          | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 17ba1ae70735..371f252ee9ea 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1964,13 +1964,31 @@ static int v4l_try_fmt(const struct v4l2_ioctl_ops *ops, struct file *file,
 static int v4l_streamon(const struct v4l2_ioctl_ops *ops, struct file *file,
 			void *arg)
 {
-	return ops->vidioc_streamon(file, NULL, *(unsigned int *)arg);
+	struct v4l2_fh *fh = file_to_v4l2_fh(file);
+	unsigned int type = *(unsigned int *)arg;
+	int err;
+
+	err = ops->vidioc_streamon(file, NULL, type);
+
+	if (!err)
+		trace_v4l2_streamon(fh->client_id, type);
+
+	return err;
 }
 
 static int v4l_streamoff(const struct v4l2_ioctl_ops *ops, struct file *file,
 			 void *arg)
 {
-	return ops->vidioc_streamoff(file, NULL, *(unsigned int *)arg);
+	struct v4l2_fh *fh = file_to_v4l2_fh(file);
+	unsigned int type = *(unsigned int *)arg;
+	int err;
+
+	err = ops->vidioc_streamoff(file, NULL, type);
+
+	if (!err)
+		trace_v4l2_streamoff(fh->client_id, type);
+
+	return err;
 }
 
 static int v4l_g_tuner(const struct v4l2_ioctl_ops *ops, struct file *file,
diff --git a/include/trace/events/v4l2.h b/include/trace/events/v4l2.h
index 248bc09bfc99..2c95cffc7a18 100644
--- a/include/trace/events/v4l2.h
+++ b/include/trace/events/v4l2.h
@@ -262,6 +262,41 @@ DEFINE_EVENT(vb2_v4l2_event_class, vb2_v4l2_qbuf,
 	TP_ARGS(q, vb)
 );
 
+/* Events for stream on/off.
+ *
+ * These events will be fired every time userspace starts or stops a stream.
+ * client_id is the unique identifier of the struct v4l2_fh of the video device.
+ * type is the &enum v4l2_buf_type of the queue being started or stopped.
+ *
+ * Note that this event can be fired multiple times for a given client_id.
+ * E.g.: mem2mem drivers expect stream on/off on both output and capture queues.
+ */
+DECLARE_EVENT_CLASS(v4l2_stream_class,
+	TP_PROTO(u64 client_id, u32 type),
+	TP_ARGS(client_id, type),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+			 __field(u32, type)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+		       __entry->type = type;
+	),
+
+	TP_printk("client_id = %llu, type = %s",
+		  __entry->client_id, show_type(__entry->type))
+);
+
+DEFINE_EVENT(v4l2_stream_class, v4l2_streamon,
+	TP_PROTO(u64 client_id, u32 type),
+	TP_ARGS(client_id, type)
+);
+
+DEFINE_EVENT(v4l2_stream_class, v4l2_streamoff,
+	TP_PROTO(u64 client_id, u32 type),
+	TP_ARGS(client_id, type)
+);
+
 #endif /* if !defined(_TRACE_V4L2_H) || defined(TRACE_HEADER_MULTI_READ) */
 
 /* This part must be outside protection */

-- 
2.56.1



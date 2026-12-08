Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEC7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kNyLAPeB;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=AX7Fyx3w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aI7j+uCST0t7P6YDKNfegwW72PWQ5qSuf8jLvgWcqIk=; b=kNyLAPeBdtlB9Z
	5Hu0LNsuVzcXbXaFmMxW5SdTNbfHskjb/hHv2wU7Mwo/0xWt7fBOTA8m9HkYeHB+W1DN9Ka78cQ47
	mXIPmBz2qG2CRPIvnS1vjDAMMjPP7Mi2aj5m67XCfawPK2chjFiPIs0uIu6qtDIEJ7qurZbzLNIhj
	PBV5PuZUn4OZ5xnNjtVUEK5Ou/xD/p0dInxKyCHZgQBl0UPRD4pan6gdI5AOQ8Un9eVNnzOwTuq21
	l1WECkxBevUCQvN8V0JDRNoA6uOq3KvaMCN5+T6D/qreyfHBn+oFo2UQ0VhGkPzMNiukP5Xj9RLH8
	mbse0Mpc5ez2K4P4po4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Rp-0000000AMJo-2ByW;
	Tue, 08 Dec 2026 21:10:05 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Qx-0000000ALzs-3jfZ;
	Tue, 08 Dec 2026 21:09:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764150;
	bh=XhKVjMTtzGoNhurpOuz51z2CsTwGzKeHBdGBBjAOV0I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AX7Fyx3wmIqdBoV+78ziGzLopqoQLj4Ji61Pq2lVnOPPtTn45H7tAHI7P1+6F5AC6
	 JgtcvuoUySomW3VZ1fuMpnhaMhHiC/fD3fCwVKH+NoJCgPhWy+vlefvdpzahiTcUYZ
	 2eX5xp+NRrWpwipivkxIIygEGp+qpPhooUBUO614uR+/gIoUBxqB4+SKrIp9GDWg2H
	 d57y8vaUefH8M30GskqyR/JRlj9se4CkEh+1BEbL06Qy9ag3H7XfFSgnf6Hcg8htgG
	 4rR+V3l6S5cRkrO3eh8FS2JcfMEMqJzVYLVdJIkmycZXfiylx93s57oJp/rSyjPnOs
	 8uDBge9gloGGQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 14EAA17E0CF4;
	Tue, 08 Dec 2026 22:09:07 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:39 -0500
Subject: [PATCH v5 7/8] media: Add HW run/done trace events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-ftrace-v5-7-4ae586a6635a@collabora.com>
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
X-CRM114-CacheID: sfid-20261208_130912_149519_7956CD93 
X-CRM114-Status: GOOD (  12.05  )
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

The events can be fired by drivers when the hardware is run and when it
is done.
That can be used by userspace tracers to see HW performance and usage.

The hw_done event allows setting the number of clock cycles the HW needed
to do the work, to help tools evaluate performances.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-trace.c |  3 +++
 include/trace/events/v4l2.h          | 48 ++++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-trace.c b/drivers/media/v4l2-core/v4l2-trace.c
index af9464403f95..5b24b043295d 100644
--- a/drivers/media/v4l2-core/v4l2-trace.c
+++ b/drivers/media/v4l2-core/v4l2-trace.c
@@ -12,6 +12,9 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_queue);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_dqbuf);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_qbuf);
 
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_hw_run);
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_hw_done);
+
 /* Export AV1 controls */
 EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_sequence);
 EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_frame);
diff --git a/include/trace/events/v4l2.h b/include/trace/events/v4l2.h
index 2c95cffc7a18..d76ddd522fc1 100644
--- a/include/trace/events/v4l2.h
+++ b/include/trace/events/v4l2.h
@@ -297,6 +297,54 @@ DEFINE_EVENT(v4l2_stream_class, v4l2_streamoff,
 	TP_ARGS(client_id, type)
 );
 
+/* Events for hardware run/done.
+ *
+ * These events will be fired respectively when the hardware is run (v4l2_hw_run) and done
+ * (v4l2_hw_done).
+ * As for other events, client_id is used to identify the struct v4l2_fh of the video device.
+ *
+ * The v4l2_hw_done event also includes the number of hardware cycles taken by the hardware to
+ * process the command, or 0 if the driver cannot provide it.
+ */
+DECLARE_EVENT_CLASS(v4l2_client_class,
+	TP_PROTO(u64 client_id),
+	TP_ARGS(client_id),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+	),
+
+	TP_printk("client_id = %llu", __entry->client_id)
+);
+
+DEFINE_EVENT(v4l2_client_class, v4l2_hw_run,
+	TP_PROTO(u64 client_id),
+	TP_ARGS(client_id)
+);
+
+DECLARE_EVENT_CLASS(v4l2_hw_done_class,
+	TP_PROTO(u64 client_id, u32 hw_cycles),
+	TP_ARGS(client_id, hw_cycles),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+			 __field(u32, hw_cycles)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+		       __entry->hw_cycles = hw_cycles;
+	),
+
+	TP_printk("client_id = %llu, hw_cycles = %u",
+		  __entry->client_id, __entry->hw_cycles)
+);
+
+DEFINE_EVENT(v4l2_hw_done_class, v4l2_hw_done,
+	TP_PROTO(u64 client_id, u32 hw_cycles),
+	TP_ARGS(client_id, hw_cycles)
+);
+
 #endif /* if !defined(_TRACE_V4L2_H) || defined(TRACE_HEADER_MULTI_READ) */
 
 /* This part must be outside protection */

-- 
2.56.1



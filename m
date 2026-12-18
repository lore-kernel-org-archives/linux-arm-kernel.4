Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06645606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 22:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ti21L9ks;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO2eLA57
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=; b=ti21L9ksbcHwN8QCbvibBs8rfU
	t+pHESJx3b+f8Dm4VKn8MfTyWgUeSqxpm5kdno5AwIAVI3TjfDfJjG7Vgw7vEYpnd4IRge46TwN9l
	lNWROKLrdtKs2ZkpG3Z090Ycuduz2GDhW8sg83i6kACYOpLxIUJ6DH9XYGbVAN5/S8P6yENaqYbsT
	XZ26MhCRDVOXEm6Df3Vwf47aVJeZRV9VhvCr1ygRX7bviNs8/CGKYXUotA53Y8pb+AeW8e8Bz4cJW
	lBoZve9NIl9iLdDSIdj+2+I3jAC3alXlh3ZNn0s6/+Nw14V5DFgKJ4j2u8sGndK78ZvobU4/sxfel
	HtHgGeNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegq9-00000003kqg-39wy;
	Fri, 18 Dec 2026 22:54:17 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegq5-00000003kpS-2WbX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 22:54:15 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so12777535e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634451; x=1798239251; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
        b=mO2eLA57+uSZSGwJO7eecFUh2geJLf6ECCrmkrqb0QG8qXLWrXnHpS6DXVRLkrzy9F
         L/5Vz9OVwGQFrEZfrPNh4+irxtnS96O7+bvODnsGTbYbexubyei9ZPs32urtD5vh5sqd
         kJlxj8bYG/ygYiinUsDZ+Pm60DGU9rLNh83qQidpLvJP/NMWBMqQeJiuVaYQ3paj6Jfw
         Lvv+hOEJG5V4LUEfVC2oSaa2kMO5gXEdIM8DnEausTA2+ikvXZ0HAXhnoZY2SXA+n6yj
         D6j0M5Sdd7Uoue25h6WbJES8nzBGjllFCeEpNiXWTLQ8bNpbHHiqMv4uWr7TZAzS6RXC
         XjAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634451; x=1798239251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
        b=Uut1T1GL8cPQ9IuaJd9TUXmNE7mxkE1G+k6yIumgN/z+itUspU+5uJCoYvPpoBD9Qo
         vYt6r+vVwu/l4chkYKOqhU/VJSMqcMAUNGcDhdy+hyBSbX901y02EQumBdNwZHFTkqE0
         sqe2G644+Qk842lioEW1LKg/2+ww6NtH/t3jMjq7JoKvr585kKe6zqpEJqimVCq+/8nW
         TsOir20XLE+l9P+1qNcspKKtSweXpjdh80155APhC5MJUMlNsBEvWBSO9uGtIPPLWm7s
         OH5u+ugxY1z1L4PGZv0EgjPLEN4ynmBRep7yXTVQ7MKROuAfuf7M4ZumMq1zilC2BMCA
         60sg==
X-Forwarded-Encrypted: i=1; AL+hErFTprViqgHF75n0czvToyXH3HKvDktjX3OT56ENYLCNN1C6Rjdpr9oIQA57zVPryRzYo5PshcvNOo1cXi2aiFQr@lists.infradead.org
X-Gm-Message-State: AB4q+uGXv2t6vZ6J5PtENysdk6ykmT41AOqnZ1BOe3zlEoF6A9QKiN+O
	Gz8BQI3ch4Tt0FBOpYOLgwzfwXql7Z9mw+XZET1PefKSoRZM+cFQH9c1MsO8sqb0
X-Gm-Gg: AZFdTZfWkjxvA3VME3UO192lE33/dKRvQ/jwZHzyzkzq7nYi23BPvxIIPgfj/ZMGeZA
	Kh9VbK6gOghZHjCmqiFmw9ufzRxRxQF6cTtx5ZpjoNwlnNeUvxHe2MZwOVAC/Nn0II56PtKvEun
	mbSX4i/6BV/QXoelDzEcauMFvZfKcRbbgZBxOdPb7E5ZLmDTRhPfqRCn1QjicA15lvvpAX+oKVe
	zq5yJUeivkHHJAdnNNqHwp5UI8oC5pMQvq0K76gPDfS7re0sS5lqbNzAWhKs/c7kq3/sSIKg3AQ
	k1kTdrghlezYr9/MqkShSmL8WXleag8j0jg+cgrWjyI5YahGwS1CsrXQZfj8b3q70cFJh6zCL6q
	bvpHIa5/dNtPAduKWpdl0uQKPJR0A7cqMKxjiQeA9XiyeelxAUesQA2krfKGuRK1YWX/Gwpmm7r
	2JQeI4f0Lda9yLmtqFonOLjlhA3QGTQJ8H78S/mtfcMWMDzI1nLgdU3aZiBs1aRAy98hA7mmbmg
	Q0xr4Lc3dmfPg0JtKeeen4jP6RjO8sChhL/iZIMRoZkNzrvqn32ka818sTwSX5xl8LAmhmpQ4W8
	YYN8BmACe9P2bB9U/lC/eQ8alaBxDM7B/ciPfHBVdxEp1ee6Qr4OFlWspDVrDCOUqZbg
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bda5f4fe9amr71467095e9.17.1797634450854;
        Fri, 18 Dec 2026 14:54:10 -0800 (PST)
Received: from A-WG-LC.cubic.kz (cubic.kz. [92.38.30.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm21356291f8f.41.2026.12.18.14.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:54:10 -0800 (PST)
From: ALEXANDR USTINOV <alexandr.v.ustinov@gmail.com>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: set dummy buffer UV address for single-plane formats
Date: Sat, 19 Dec 2026 03:52:37 +0500
Message-ID: <20261218225356.592164-1-alexandr.v.ustinov@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_145413_661192_423A4A20 
X-CRM114-Status: GOOD (  14.84  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkcif_stream_init_buffers() derives the addresses of the additional
planes of the dummy buffer by looping over pix->num_planes. For
single-plane formats (NV12, NV16, NV21, NV61: num_planes == 1, but
cplanes == 2) the loop body never runs, so
dummy.buffer.buff_addr[RKCIF_PLANE_UV] is not written.
rkcif_stream_prepare_buffer() handles this case for regular buffers by
deriving the extra planes from fmt->cplanes; the dummy buffer does not.

struct rkcif_stream lives as long as the device, so the stale value is
whatever an earlier session left there. After a session with a
multi-planar format (e.g. NV12M) it is the UV address of that session's
dummy buffer, which was freed in rkcif_stream_return_all_buffers().
When a later single-plane session runs out of buffers and queues the
dummy buffer, the hardware writes the chroma plane of the frame into
that freed memory. Before any multi-planar session the value is 0 and
chroma goes to DMA address 0.

Seen on RK3188 (DVP, out-of-tree SoC support on top of this driver,
mainline stream code unchanged): one NV12M session followed by an NV16
1920x1080 capture with v4l2-ctl overwrote ~1.2 MiB of page cache with
chroma data (a contiguous physical range inside CMA), resulting in
segfaults of unrelated binaries and a crash of PID 1. Reproduced three
times out of three; with this patch the same sequence is clean.

Compute the plane count like rkcif_stream_prepare_buffer() does and
clear the dummy addresses before deriving them.

Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
Cc: stable@vger.kernel.org
Signed-off-by: ALEXANDR USTINOV <alexandr.v.ustinov@gmail.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -105,6 +105,17 @@
 static int rkcif_stream_init_buffers(struct rkcif_stream *stream)
 {
 	struct v4l2_pix_format_mplane *pix = &stream->pix;
+	const struct rkcif_output_fmt *fmt;
+	unsigned int planes;
+
+	/*
+	 * Single-plane formats still use separate Y and UV planes in hardware:
+	 * derive the UV address as rkcif_stream_prepare_buffer() does.
+	 */
+	fmt = rkcif_stream_find_output_fmt(stream, true, pix->pixelformat);
+	planes = pix->num_planes == 1 ? fmt->cplanes : pix->num_planes;
+	memset(stream->dummy.buffer.buff_addr, 0,
+	       sizeof(stream->dummy.buffer.buff_addr));
 
 	stream->dummy.size = pix->num_planes * pix->plane_fmt[0].sizeimage;
 	stream->dummy.vaddr =
@@ -114,7 +125,7 @@
 	if (!stream->dummy.vaddr)
 		return -ENOMEM;
 
-	for (unsigned int i = 1; i < pix->num_planes; i++)
+	for (unsigned int i = 1; i < planes; i++)
 		stream->dummy.buffer.buff_addr[i] =
 			stream->dummy.buffer.buff_addr[i - 1] +
 			pix->plane_fmt[i - 1].bytesperline * pix->height;


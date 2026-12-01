Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0A9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KeeitcZg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOde8m4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xRjsEoiD7+9Auz1KauA99BUcSmXEgTAkL8hypcCL3sQ=; b=KeeitcZg03ZCtTqqd21+notqTI
	uVLN8oWnClSjmZccISEgJjl4PANsLMJc5IwoeZBw0KusXC5uYujqrN67tIlztpHl6leBC+7W8Yu1v
	V+rX0K/mRcQmKDf1124jwQ9nFqfWJCB8mHzEkOpwp2Xk40jBJNiKyZ7RLpD7knPEPzrksD/eJtxXi
	O+ITgAsyYwPO09vvNDdBc6fOOcPpPZVYWwKY9yW3HfkbY/sUMK3IcSjC28nXDxBy59abXjJrWAbxD
	a2MEYTWR5ZTNmn5ixpUXnyxYqZ1gAjzvhF3fhOTRnwejIT899GDplO4wt8WQf5/70HlrLf7mYUeSH
	ur/fmiRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWZV-00000009Zn3-1g5i;
	Tue, 01 Dec 2026 22:43:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWZU-00000009ZmX-1HaL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:43:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE88840621;
	Tue,  1 Dec 2026 22:43:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796165015;
	b=nVjivED/QFyAtamnsYEnN3zDSijsuNJrTxXaLG19MGh1dzGYaQ7x0yBT12lc1NASfVc3
	 jO5pd6djtNXnBh+b1UM8jiFCGdlkI1pkZHz7A7AAb8+en1tmpg/8LFyO9a+HP4lxZ/8b4
	 sI1J5oENJVCb1Zhh5TOmbBY67HOub3roW14uj6S9csE9VnAD3MEhkj/hqX0lNe0O9RYq0
	 UlFvVDBj2YIz3dtecSGQSUx2jrdMuwA2SpnqpzCHVz4beg7pzpa0G99CdUxlhcTOYtwkE
	 BXcxKxedT0kk4w6pfk7JwbxV/cS2Dt8EzAafxmPbpFlfacXTpI+0IM3PQzb6ptb9fCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796165015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xRjsEoiD7+9Auz1KauA99BUcSmXEgTAkL8hypcCL3sQ=;
	b=NjtC0ZRCgWd6QKEZMWzZ59obkJfxg8Jp/R5d+BE4KQn5BKKPZ3KHRCvhgckByOC+c0eQ
	 nEgIpKOothCKG8X/LtBZiMdDqmvbhJe3L8Gv0FYhpHiMaw+2JkiDfncqta8zE7o3Mvlpu
	 RM4CmbybNzYPXEALCK0TLlbfMWGgglY33m/OPsV71hdGMd81ZQBp/AH9Lxh9wBxPi6rv1
	 pDZpOAzRP371mDpDjc5oQyPo1RRi74WQEdnMKBVuw7wdQND1MnbY4Ownwg4tLM5g7dqZt
	 RwCMBMcp8hEmY6HZJDn8AMq1zCbEJSDaqS3bebCt/q1LOYOrOsOWa6aMp2bLvXNM7xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E775A1F00898;
	Tue,  1 Dec 2026 22:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796165015;
	bh=xRjsEoiD7+9Auz1KauA99BUcSmXEgTAkL8hypcCL3sQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QOde8m4SQ6F+auSFqoIRiLLSGiu1os4tAXvbst14TTndaUH5loORiAyhXCATlaPnh
	 3/lm0M+SB5DN7hV7r24s3rhardilzXq+/syc0jsJ6o+tmnS3f5i3L5VCzfOZehIxCh
	 O+Qy+wXKYVr5784c+A/YbOGcxJFp5lOUkGqvVEibYe+t2SUWChcu8bsELNJx9/b/JA
	 ieBYRu2FyRHX890UdkTqCVzJWzJJvtYe+FU+tXyrnrF1i59BAlXNE1f5/Sv5WhMGYZ
	 +CwblHp497+GQJojjD8PQtMNUEqJntJ5V9h0/B/3h8Len2m65IfmvAscqMqwmAKMGH
	 aQmENR4feM91A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C2634F128;
	Tue,  1 Dec 2026 22:43:34 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 16:43:34 -0600
Subject: [PATCH] media: samsung: exynos4-is: Drop extra of_node_put() on
 endpoint
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-kbug-l561-exynos4-is-v1-1-3d65e3367109@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJZND2sC/yXMTQ6CMBBA4auQWTsJLdiAVzEs+jPiACmmAwZDu
 DtVl9/ivR2EEpPArdgh0ZuF55ihLgX4p409IYds0KU2SpcKR7f2OF2NQto+cZYaWdDYprUutN6
 FCnL6SvTg7be9d3/L6gbyy/cFx3ECtTiKjHgAAAA=
X-Change-ID: 20261201-kbug-l561-exynos4-is-6a89abd9cbd3
To: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Jonathan Bakker <xc-racer2@live.ca>, 
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796165014; l=3586;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=agvl0Uu7R1ZkGVlX+IPXIcuJybJTrrOcfkiQvcris7A=;
 b=/UspAH7dpAamrRiRFtSE7m6DuqTGnkAvZXlzyoTeE+nHDvz4cSaGZR1/z4W9L1XNQS7gnnz9h
 SEF+BEeoeOQAGt5Tzhth9t9o+sF8IeCMVU5PO9EmiIpIxvUDewomVRj
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: zzjas98@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

fimc_md_parse_port_node() iterates over the endpoint nodes of a port
with for_each_child_of_node_scoped() and passes each one to
fimc_md_parse_one_endpoint(). The reference on the endpoint belongs to
the iterator: it is dropped by of_get_next_child() when the loop
advances, or by the scoped cleanup when the loop exits early.

fimc_md_parse_one_endpoint() also calls of_node_put() on the endpoint
on every return path, so probe drops one reference more than it took
for each parsed endpoint. With CONFIG_OF_DYNAMIC this can release an
endpoint node that is still attached to the tree, which
of_node_release() reports as a bad of_node_put(), and leaves the
node's refcount at zero while it is still in use.

The helper started doing this when it was split out of
fimc_md_parse_port_node(), which until then took its own reference on
the endpoint with of_get_next_child(), and kept the matching puts.

Drop the of_node_put() calls from fimc_md_parse_one_endpoint() and let
the iterator manage the reference.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 18174117ba18 ("media: exynos4-is: Add support for multiple sensors on one port")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
An alternative fix would be to take an extra reference with of_node_get() in
the caller and keep the helper's puts. Removing the puts was chosen because
the helper never acquires ep and the scoped iterator already owns it.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/samsung/exynos4-is/media-dev.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/samsung/exynos4-is/media-dev.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/media-dev.c b/drivers/media/platform/samsung/exynos4-is/media-dev.c
index 2e08c4435859..5a1d945580b8 100644
--- a/drivers/media/platform/samsung/exynos4-is/media-dev.c
+++ b/drivers/media/platform/samsung/exynos4-is/media-dev.c
@@ -405,15 +405,11 @@ static int fimc_md_parse_one_endpoint(struct fimc_md *fmd,
 	int ret;
 
 	ret = v4l2_fwnode_endpoint_parse(of_fwnode_handle(ep), &endpoint);
-	if (ret) {
-		of_node_put(ep);
+	if (ret)
 		return ret;
-	}
 
-	if (WARN_ON(endpoint.base.port == 0) || index >= FIMC_MAX_SENSORS) {
-		of_node_put(ep);
+	if (WARN_ON(endpoint.base.port == 0) || index >= FIMC_MAX_SENSORS)
 		return -EINVAL;
-	}
 
 	pd->mux_id = (endpoint.base.port - 1) & 0x1;
 
@@ -421,7 +417,6 @@ static int fimc_md_parse_one_endpoint(struct fimc_md *fmd,
 	if (rem == NULL) {
 		v4l2_info(&fmd->v4l2_dev, "Remote device at %pOF not found\n",
 							ep);
-		of_node_put(ep);
 		return 0;
 	}
 
@@ -458,17 +453,13 @@ static int fimc_md_parse_one_endpoint(struct fimc_md *fmd,
 		pd->fimc_bus_type = pd->sensor_bus_type;
 	of_node_put(np);
 
-	if (WARN_ON(index >= ARRAY_SIZE(fmd->sensor))) {
-		of_node_put(ep);
+	if (WARN_ON(index >= ARRAY_SIZE(fmd->sensor)))
 		return -EINVAL;
-	}
 
 	asd = v4l2_async_nf_add_fwnode_remote(&fmd->subdev_notifier,
 					      of_fwnode_handle(ep),
 					      struct v4l2_async_connection);
 
-	of_node_put(ep);
-
 	if (IS_ERR(asd))
 		return PTR_ERR(asd);
 

---
base-commit: b4e3c4b6a36fd76f57bf3e48638f68ddecc54ba4
change-id: 20261201-kbug-l561-exynos4-is-6a89abd9cbd3

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>




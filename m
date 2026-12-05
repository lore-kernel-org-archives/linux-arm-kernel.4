Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB74606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 09:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s6nplIPM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdx+AtLx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c2aAMoksjoxcgo5DrcxIkmkfbteAp+DdXXcShx9ZuqE=; b=s6nplIPM1g8HzQiIz6fV/n1Wk8
	hvL5GKe9AD9KzdYhVOylhuuQAxd5e1ymuNYTPF+3mhZM5xNDUsUq63O/gA/r8c9SwLe2saMsN+yFq
	Xj7XRJ8Urq4hZJdrNx+A52Pcelj0rAWNXhAwPrvmr1nbr6FOqTeD0tKnDcgaDHZmqHP8U3fdOrdhh
	0oQJgo7uHepWXm8KggZ0OKeVwb+hhf6wA0iNx72xNyW4Htqq+Yzumpi5vd6mWn2hSmnrfRliwNu48
	m/29MOOXuTxIZYKDGnLVvElVuBif4jKvhxMGqqv7Bzn5WhRl4MRzo6ZbZqcjK0/ud3VxfMNr1Rbx7
	xfUdaazA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmMJ-00000002FIs-1Zgc;
	Sat, 05 Dec 2026 09:47:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmMH-00000002FHk-1kfC;
	Sat, 05 Dec 2026 09:47:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9AB4460620;
	Sat,  5 Dec 2026 09:47:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796464028;
	b=HIxvf3xOh0LoIWCDLY/lZZA99hvz3BemU07FNTttmdZpZla4dd289DnpYQt8z5rVT2ox
	 IeD60TKLOPPWHOPCQOGdtEHm0b6J8XmNVv4ggUdV8pVkxBF9mFJ9/rnEBwiRDY/SF9Nix
	 YR/HYQ0s2cw6Rg/mPxOXWXpcyHrLSw2tDFZgROcWMDnIcPL4bHHRR5YZx4yBKC1pTVlaP
	 KvUTbX/WhNuiBGXYWrYqqJPr1mi/Y4uul/aYgXIt503qZuMQAwsCe0sVQekS6a5gsJwIq
	 pXiYoEx4ow63k3in9FdKlhO5P/jebMWPZmaYZWBl1tdzgKg0PoqtWWAMCyDUBXuKJVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464028;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=c2aAMoksjoxcgo5DrcxIkmkfbteAp+DdXXcShx9ZuqE=;
	b=SUdwXeWWyCrJtXW2w3yLjNih6C95Bv/EUgK8OK0a9OPLjisJFpBjJqEGuo4CP+gtrD3X
	 yCN6KPbQ4AgbgJ95NqHqqdNqBtPaDnJScn76+5QxJcGcM6h2WGiAaplS/LtlEmVR04Dy4
	 70kU+zjgZ9aPmUTTm0QS2iCAGIMEiXF11mS3BwcG5f/EB5wXDSzAN8/IVtZXKMQ/w0MBw
	 A7iR10Zd7K9laqGrUqp6gw6kjOcFGphAn2jALWPTEkHD56fSWUsSeM5szFqzw44icFThe
	 oSvTTiaLq7+BiHbPr8uMcKgfKamLeuuIIt8Gi3G5tkj0+3NyEVuxH+qqI1ekMPfl3tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC4141F0092B;
	Sat,  5 Dec 2026 09:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796464028;
	bh=c2aAMoksjoxcgo5DrcxIkmkfbteAp+DdXXcShx9ZuqE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bdx+AtLxjIbvL/uTEhP2Qo+9+geaSmyYuuoIirMnR012lLtkIoYJQBKKgzbJ140dp
	 nGfbqYPphdevRjmJxQ00kprghlig5YURgb724l27rikpCyXP5GirX2vtFlkeWS+Avt
	 NWFPYJDHSxl86ksJn8RVGc8cBpWTCSb3LlN4q3JmVlhnT1Ky+BApG5+ElvbCeMGLtx
	 AzBvrHERQU00MIvt/xomdXSZQDTO4UYcB9Wx9j6bXb9Jhx526pho5T9P5q1veAjMzq
	 I+soP11oFGUTJawSaV0rgw6+aUqeMTDwJUN+ps2+J3ucAyZbxExj4/VnfrhZtd4doC
	 /v35Zmk+gFrKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AE0C50280;
	Sat,  5 Dec 2026 09:47:07 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] media: verisilicon: Fix the VPU981 line stride and
 minimum size
Date: Sat, 05 Dec 2026 09:47:05 +0000
Message-Id: <20261205-av1-ref-stride-v2-0-e8bd05192673@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NQQ6CMBREr0L+2pq22IquvIdhUegHvhFq2ko0p
 He3wM7ly8y8WSCgJwxwLRbwOFMgN2WQhwLawUw9MrKZQXKphSg5M7NgHjsWoieL7KJLZbg8K20
 V5NErZ/TZhPd65/BuHtjG1bI2BgrR+e/2OIu1t8slP/3LM3GmbKW7RltdqerWj4aex9aNUKeUf
 nGVt/6+AAAA
X-Change-ID: 20261130-av1-ref-stride-9635a02756d5
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796464026; l=1537;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=oghl50SpBHXI9efgYfgkz6cZSCEEHfVd4ZmIO8CydRs=;
 b=yxzMi+112YXFSi+1YDyHNrdsCEc1+RILhLZ2irgb+LJD/s0rRCYaBpyAvzEr62S+2GSDAIXo8
 HUAwsme/DsRDW+xdcLHmcY6qi3Xld/hHXJgqNKdtXAA9shV2D0FJziX
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two cases where the format did not describe what the RK3588 AV1 decoder
writes: the 10-bit line stride, and frames narrower than 49 pixels.

Tested on an Orange Pi 5 (RK3588S), 7.3-based tree, under KASAN, against
libdav1d: 10-bit NV15_4L4 CAPTURE is bit-exact at widths 18, 36, 100,
200 and 328, with buffers of the reported sizeimage, and so is 10-bit
P010 through the post-processor at widths 200 and 328. No
AV1-TEST-VECTORS regression, av1-1-b10-23-film_grain-50 included.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

---
Changes in v2:
- 1/2: stable note: before 7d5e38c070e2, change the size check in
  rockchip_vpu981_av1_dec_prepare_run() to ref_fmt instead of dropping
  the hunk. Reported by Sashiko.
- Link to v1: https://patch.msgid.link/20261204-av1-ref-stride-v1-0-5d86fb6d6858@gmail.com

---
Arun Iyengar (2):
      media: verisilicon: Match the VPU981 line stride
      media: verisilicon: av1: Lower the VPU981 minimum size to 16x16

 drivers/media/platform/verisilicon/hantro.h          |  2 ++
 drivers/media/platform/verisilicon/hantro_av1.c      |  8 ++++----
 drivers/media/platform/verisilicon/hantro_v4l2.c     | 10 ++++++----
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 10 ++++++----
 4 files changed, 18 insertions(+), 12 deletions(-)
---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261130-av1-ref-stride-9635a02756d5

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>




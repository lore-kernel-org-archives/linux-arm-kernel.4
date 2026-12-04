Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EEB606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xcqzsWm8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMBW5CAi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dAWytczgXbr6kbROkkJDsHEyYjYVyxOE0IwtpMNFpS4=; b=xcqzsWm8Cmq/zBGCzfmXCp6hD9
	HxlIzFy158wBl5HonphIbrJ2TYrQ+Kgk48T81NkYZBu4p38UI4QZVdY/m+uYvKSoTJg9qMJ8wqkwy
	tfrkz3W4PNNFaeL6+ShLkgW/8yNwmB0rQiBvvMpAoJmeP9v0U4PPygKx95bY5erlX/f+GT6QFwgCy
	XA8XlmQQnEe/yeZu0nrqAbijBoOqo8PKbp5ltgQ3eUmuIBT0t/iPnKlr0Ex38xJzUakIrQC5FeHzv
	okXyS+t1/FYdIRjX+DARREODQAJJTxPi3yCAswqzIXDm1myCmTbrMOsx67UIeOZa4y6OasW+PtGW5
	oDswx58w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMsY-0000000GoOg-0PSY;
	Fri, 04 Dec 2026 06:34:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMsW-0000000GoNu-1XOI;
	Fri, 04 Dec 2026 06:34:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7868B61B1C;
	Fri,  4 Dec 2026 06:34:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366083;
	b=CFXl6o4dqB6OIgnp3sv/hChTjoM+gWKSIbcmBc+RSHDIt/VZ13GDCrEHcpYH0Aa/Z6AL
	 D9uU63/JUoYoHA7VMel+4DbbVJ1QFLKulAV2S8g5iagohBAOHuJzM75vM83CB1oXwyTuz
	 DW6sB1N3dQ+fnquWMJgugSHsEsuwONfA8l5uv9Dw1ygQoidIgtv8scQRjqyvd2Xulw/J8
	 Dq7dT14MVmtrOOnQFBxSHmb1ohZR/pq/ryw5AtfLIXfHNer/VK2dtpqW3KE2k38EtXCRn
	 PJ0kgThGuyOYv4CKBGW4rY6imImRwEb9IgomnQ5jG0E/TWuJZONNNFIe6zesgkxku3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366083;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dAWytczgXbr6kbROkkJDsHEyYjYVyxOE0IwtpMNFpS4=;
	b=0LBFG6gZah3nZA3kJgbHNhhIh4UgYREmAbHqXSFmJqSByqL1SjgbkKCzTERMoj6wkfnR
	 wjn3b50ae/HGxBI9z0+2g9wdBqICGwgIJWawGtx2C4CWICwCBN3ORnnsBylRBcgwxZ6Be
	 aq06jksDMLk7VhWgKruUq6Wxk1j/AEfUOOL+SjhPyWkQiIL9kIZvIgdaj2KIEn/7pRKKH
	 3zrbiALrqCuHGMbyIOh9S8O/tgORyN9siaML7fa+UrSZlnRw6TIMT008Juosuq4j1YQbF
	 yzOEwQKwRK9dqCJJRiFTxFLHOi+vWX4ji0k+pGE38Y7fBOY9b3YZjyaSMTD5yetkk3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 919C81F00934;
	Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366083;
	bh=dAWytczgXbr6kbROkkJDsHEyYjYVyxOE0IwtpMNFpS4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lMBW5CAimT9x/GmAuO9Ln9jnEBZPSkpP+epcrCGmkN8FIcllvQZsuIIk+FeSi70mB
	 GceKyajAzOHIcP7KTaKlLotikBSMHvNB5HdSJj8yyuMYQ90w81bflz2qzE4A2JqE+Q
	 U3cWz/K97tgDwqD0QzqYjGfyyZhe1W52RUMCpKlj94bm1rlI4wDdHVXJrIZWULDvEx
	 IVQyS/XBJqcRfLJPTCgLTmrBrdpTReMb1wtn6SKOci0PJDqGOstdwau5s2v8y4fZ2x
	 DE6NGxNEiVDtBwlZ0+jYwDMKih9XQ9kiDdw3eMkFzicDYxAjtJOGNcNRfNH3Dr5KXt
	 5n+/Xx0fa0ifg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5A884D95D;
	Fri,  4 Dec 2026 06:34:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v5 0/2] media: verisilicon: Fix VDPU2 decoder error
 handling
Date: Fri, 04 Dec 2026 06:34:40 +0000
Message-Id: <20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XP3wrCIBiH4VsJjzP8n+uo+4gOdH5uRm2hS4rYv
 eeKYGyHP/ieV3yjBDFAQofNG0XIIYW+K0NuN6huTdcADq5sxAhTlFKJs7s/GIYYIyQYsFZa7wn
 hFTccFXSP4MPzGzydfzs97AXqYapMF21IQx9f3xczne7+8WoZzxQT7LU3gnCrDDfH5mbCdVf3N
 zTFM5txRlacFa69AC8lKAew5HzO6YrzwsmeWwnSOqfEkos5VysuCjeVlJbW2pbfzfk4jh+KcKZ
 rewEAAA==
X-Change-ID: 20261115-vdpu2-errreset-8688700393a3
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366081; l=2722;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=ySxUAI06D9i3oxjen5abxXYH3B7pTR3PG3T8PbxMAGk=;
 b=kj/18xQ4Ue0N/aqq54Cn8s4hBUCO52buaqQwmU2wsQna1F51ONbBY+6aQxN/jBbbizAxZ+b11
 dQGr7UvVjLBCbBnUCxoXZSgSo7JGVgm8N8TiE4qX4uYvqziGLrPYqKt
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VDPU2 decoder reports failed decodes as done, and after an error
its interrupt handler can finish a job while the decoder may still be
active.

Tested on Orange Pi 5 (RK3588S), v7.3-based KASAN kernel:
an MPEG-2 request with an all-zero payload raised the buffer empty
interrupt (status 0x41); the decoder was reset and the request failed
in 2-5 ms, with no IOMMU fault, interrupt storm or timeout. Decoder
timeouts over that run: 0, against 10 unpatched. 88 MPEG streams
decode identically to the unpatched kernel; MPEG-1 decoded three
times without a hang.
5 bus errors, 5 timeouts and 3 buffer empty interrupts, injected by a
test-only patch, each reset the decoder once and ended the job; the
next decode was bit-exact. 1097 resets in error-stream stress, no
watchdog; VP8 61/61 and H.264 conformance unchanged.
Build-tested on media next. Buffer empty was only triggered with
MPEG-2. RK3399 and RK3568 untested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v5:
- Patch 2: also reset and fail the job on buffer empty, dropping the
  keep-job branch (v2) and the DEC_E read (v3): on buffer empty the core
  does not reset itself and stays enabled waiting for stream a stateless
  job cannot supply, so keeping the job leaves a running decoder that can
  only end in a timeout (on RK3588 it read IOVA 0 into an IOMMU fault)
- Rebased on media next
- Link to v4: https://patch.msgid.link/20261126-vdpu2-errreset-v4-0-a955b1c8b119@gmail.com

Changes in v4:
- Patch 2: soft-reset the decoder after a bus, stream or ASO error
  or a timeout, before finishing the job (Nicolas)
- Rebased on media next
- Link to v3: https://patch.msgid.link/20261121-vdpu2-errreset-v3-0-073b5e5bdd64@gmail.com

Changes in v3:
- Patch 2: read DEC_E before clearing the status, as G2 does (Sashiko)
- Link to v2: https://patch.msgid.link/20261120-vdpu2-errreset-v2-0-8f4ef55e6dee@gmail.com

Changes in v2:
- Patch 2: no reset after an error; handle the interrupt like the G2
  handler instead (Nicolas)
- Link to v1: https://patch.msgid.link/20261119-vdpu2-errreset-v1-0-f8fa403b6a3a@gmail.com

---
Arun Iyengar (2):
      media: verisilicon: Don't report VDPU2 decoder errors as success
      media: verisilicon: Reset the VDPU2 decoder after an error

 .../media/platform/verisilicon/rockchip_vpu_hw.c   | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)
---
base-commit: d99d0a5a82f54a169b45b81a5da8a0985008a205
change-id: 20261115-vdpu2-errreset-8688700393a3

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06EF606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 12:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZ/VK5GM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/FsnxKj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p9LH+3W0fXxAN2Y+2b0H6cznb0dMGmYx3yFn/6BhM6U=; b=oZ/VK5GMwv5RlFYmrGBl3ij8+r
	NlIWGQXhu+G+pPu5/v4wl8fmTkacMXPdv0Bz46AYTfilr6ka2ptW84VPpeDIgABJW5kpfPOnHz8/P
	e8VLzEupNwPY4GIgbA09XqzUAXu26PWiHkKTQCzSJpo+rQjPJYYn+PYynU1Mi80jg/tXbMxi4o98E
	xmdXOECSWYraZiQxJmkm6prxOtGzMjJs/+kDUrVtAhfsgrVDfKEpCkWmTgWPc45lWC1WtqbEk/MOS
	AhQt1HBi9qIElQmzk6igrfX3qOg7wte5Lzwed6COo/MxyvIE/Nq3b4GKEeydGrSQjstwepB0lxPZO
	unt/bhiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZojD-00000002PB2-3NL0;
	Sat, 05 Dec 2026 12:18:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoit-00000002P2I-3RNF;
	Sat, 05 Dec 2026 12:18:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 929AD45CF2;
	Sat,  5 Dec 2026 12:18:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796473119;
	b=Yo0dw9/Q+yN07qICzdcfqk0h72y6h/mYH1gu3k5eGudyW+NpsgrbsK3FOWnTnzmGT00h
	 A8YXBjCatRa3f3e5xPKri7Zt90lRLBNe4Axrh5BJ6NUSGKUvYLv85e7r+oFDaiJiB/YxG
	 67AwTHHhyJnlcTqwyIWDiFl8eSlVR4y4zkNUNcnvQZKaK7I7iV2S0hOCLU47xqroMOY/6
	 Dnkp2fYWFw2BEwlApfB4QGJ5s0ImXBOCPiAKy8DgtcPC7Qjp0+jL2AM1qcP6Fq0rHsrx0
	 hflyPHKz+0HPyBDtKltt1qqoylv8yI6+GH42tkph0Rvz00oDLSUdQ9EVMl19gmYhiIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796473119;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p9LH+3W0fXxAN2Y+2b0H6cznb0dMGmYx3yFn/6BhM6U=;
	b=UJsGpqwmwTHtkkgjCh9bFLm9JDwtaE3cqKZjU4klhKvbmRuF7xYk6FBRLSvYrUgUV4cf
	 NKvMF3BwHtEN9sAYEUJJhX0S9sEkVooKYPjTHmw8tTbMqnq4dcWeRpNF2acNVM6VeXhko
	 By20JGZHFFu68/UmUYygJGC1p9s3z/uW7NfUZ3jZ6Mb8an5s/AQJqWeWK34rnicth8Uhy
	 2x8c+Jz6CuGtyUchWFka/w2/H/zzbQPBym26w65qpcxaaqEI6/CySLaadmCgWaBYh6g9Q
	 duoiVtJytFaUh8WRmN3p90kgPM/jGNKlawLzKbQ/S2LrWZh/4j3w+RuXDC+qzPqpCaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2DBF1F00A15;
	Sat,  5 Dec 2026 12:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473119;
	bh=p9LH+3W0fXxAN2Y+2b0H6cznb0dMGmYx3yFn/6BhM6U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=O/FsnxKjO30lf9xkZ9DGgmmFQHT5Zf50Rl2IwswdiTALdvNrMzb7FvixQMbCc0TRN
	 zIuxJkkY2xkxfcwneJNa3aFiE4QDZ6ySxfsNsDcT2nL6RD8P+03vNbhTEk+edR+6gY
	 /CNcrbDHJNHF8z7Bh76qzFdyK3eDVTzYsSO7NPSwRuopn38eAJGfH2TTlmeRyNW7Ry
	 dDPyxobj8kunsWP9eiBQpHXGtSJLeWm/sRgYSpGhUjsInQ9veqt+WTzcED8LgvvHty
	 Hvd+GUCGitK60B12RKbwA6LyYb/BjFRhBJ12K3xaBHHUcS526iB8w2X+5WzHv0oAKC
	 zr6JJAYsCdJ3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06F3550304;
	Sat,  5 Dec 2026 12:18:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 12:18:38 +0000
Subject: [PATCH] media: verisilicon: av1: Set the monochrome flag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-av1-mono-flag-v1-1-ed0773444996@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1wUhHqVYqLiU50ik1KoiKId
 2+qy7f4/4AkUSVBWxwQZdOkwWdQWUA/sR8FdcgGU5mG6FEhb4Sf4AO6mUccGlez4achK5CbbxS
 n+/V7dbfTat/SL/8JnOcPIrsDJnEAAAA=
X-Change-ID: 20261130-av1-mono-flag-d6f4a2a921be
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796473117; l=1823;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=wj/7MSvRbzYkJrdWXXBqtN55zELqMyGMhpXbxaybvD0=;
 b=L5pZRfq7gjkPdTr1vTwF/N2jIlTTzQQh/DOEDgh6goxEMFQhVavnOK5UNdEtO2oF/Q1/5wyDZ
 gbYNVOY3fE+AmE3OTBn0e/Cr4pKgFCB5berRb/cffAQ3NwebuRVCRm0
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The decoder's monochrome flag is always cleared, so a 4:0:0 stream is
parsed as 4:2:0 and decodes to garbage. Set it from the sequence header.

Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S) with fluster av1-1-b8-24-monochrome
and av1-1-b10-24-monochrome: luma is bit-exact (was wrong). The chroma
planes of NV12/P010 are not written; a GREY format follows separately.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.
---
 drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..6c8c3f7de2dc 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1259,7 +1259,8 @@ static void rockchip_vpu981_av1_dec_set_parameters(struct hantro_ctx *ctx)
 		hantro_reg_write(vpu, &av1_force_interger_mv,
 				 !!(ctrls->frame->flags & V4L2_AV1_FRAME_FLAG_FORCE_INTEGER_MV));
 
-	hantro_reg_write(vpu, &av1_blackwhite_e, 0);
+	hantro_reg_write(vpu, &av1_blackwhite_e,
+			 !!(ctrls->sequence->flags & V4L2_AV1_SEQUENCE_FLAG_MONO_CHROME));
 	hantro_reg_write(vpu, &av1_delta_q_res_log, ctrls->frame->quantization.delta_q_res);
 	hantro_reg_write(vpu, &av1_delta_q_present,
 			 !!(ctrls->frame->quantization.flags

---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261130-av1-mono-flag-d6f4a2a921be

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5103E606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gh5RLxai;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEppotOw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Qu2nKTnGvv9p3wRHNg7XTDrH6/kzqiNboBg3aRI6HZU=; b=Gh5RLxaibXp9z6vnBLgdm3RkNM
	5h0Rq/VW1OCYdvT91QLgBvdUQmDEfLYEstUuD5oxZUIW5v8vJWd7rC5JUB3VHaJIxq2CcdZuFazuu
	jgSlrSMrdPg79za8oxzz8foAjGw93GRDAvFhRz87+LEAH8mE89v02kqqVcb1+rMK1FjBtf5mrupOg
	RHduobPyR79vhCk7FXqlcXbDFnfxi4+3+2RQmiN8K8B/LBN1Sd/UTMi1KpcVJ7OPHwVrBt5VHEzKQ
	DNNYppL72SOz1iVdOiDrlWp3osYBSseplFenCpLsu+U3UBSJs4sxgTdnpiR35ZRkk/bWZhco1Xtvs
	GctJUGMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwUS-0000000DEN0-02ki;
	Thu, 03 Dec 2026 02:24:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwUQ-0000000DEMr-35yE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:24:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A3FF6191C;
	Thu,  3 Dec 2026 02:24:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264645;
	b=iiLIQOeiEAvmn6Fnp7gAZpHM/IS6Uy/Qe4uEBQGHV56Hfn/ZaxLlqv7JMpypZTquw4Qf
	 B8SJrtqlDwu6cyKrj0TekOST499tFcabzNukUzdbbc0UtzKY15i6iFCY5a/SmYjJ0HeDb
	 kWrVmTH52UeKLL2PtKwo+79vKr12Tlxl0Mt2W3ty9Dp9qpJ6eE4/2x9rQJvqhrK5954XU
	 KSX6gtxKkek6WIlmpZ2SVReBIF0eOuCQLpRf8ik1F8bvR8pPPji4KoUNmwE4GgmB7FdXB
	 2jboI7NZxhU54Al1UXUBmp6ubMLZ0IkIny27i2V4U2gqGyCuQUy5YX7U7ZjiVOaWWsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qu2nKTnGvv9p3wRHNg7XTDrH6/kzqiNboBg3aRI6HZU=;
	b=FJ+lF2dIYRoqzRNGvtuA2SS3mQNg8KBJpUPCsKCeUqXPQs6ukQdrI12bx7O5zRmf6Z6V
	 NB1LpEiDo8TVijek1jECd1L/cB4ourAOziRKnz5SryS5tU2MwU3BBHD0tIAvaleUdddfE
	 M7abKCo4dgaTvwFBWWUtiKGcrByoh1FLQIvLlwQDnkJz/WiEPpo+x4tOXmJItXjXvlGD6
	 hXqSEWZRyUZyYnb9MTaZ5WokBp5H6OX6X0AMtgnYHVP0Fv0AdvM47KJVcxw9V5O9DJ+LO
	 EELHWQARDUuUa0lBHHAT5vMYfnpUrQEso6NGZ2Wajaqdrqd7oDHWANarXOf0oljQFEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6247E1F00893;
	Thu,  3 Dec 2026 02:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264645;
	bh=Qu2nKTnGvv9p3wRHNg7XTDrH6/kzqiNboBg3aRI6HZU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZEppotOwviFXxf5pQMUDneupVRv6x1WVSVqaO0Nz04cLH8+r3Sn2w5fTa4Q1o25D/
	 ysBwewyDumpRGlGt3y+nc6ay11Z1w24WgqtSe5Q2i/hUMZ5qZNOrV4fE9/nvGj6MZL
	 FlKY+1KLVKcAkf/fEBKalS1Mygptq7Umefzl/HIGm2yYhd5u3VieW0gKMKyA1yDcSW
	 HUjE8h3nENF8Q5Fq3W30+4YPkfFqkIQeOrZ3EJG6wHHDdOwA/pt+CG8z/c8Zodl4eg
	 GNU+fe4xbjMMQTTB5GNffM+uC5ZO6dG38H/aMq4lzMEfKTZtNuFWq6uC/itp2ln6X5
	 M10UTbEF2ohtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E64064F74B;
	Thu,  3 Dec 2026 02:24:04 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 02 Dec 2026 20:24:05 -0600
Subject: [PATCH] media: stm32: csi: add missing SBGGR 10/12/14 bit formats
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-kbug-l1928-v1-1-29f5428e8cd4@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAMTSEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnVSarptjaGlkoWtgnJhkmmyckmSZaKoE1FBQlJqWWQE2LDoWwi8
 uTcpKTS4BmaBUWwsA6j92/G4AAAA=
X-Change-ID: 20261202-kbug-l1928-03ab5c3db9a5
To: Alain Volmat <alain.volmat@foss.st.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-media@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264644; l=2710;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=P1Xo8amyXvmHRiegqmynjOugmLG8g4EBTots5RM/NbQ=;
 b=hdf8CjyrPlrCAkF8WImDyjAkcSgnbg6B1Vb7SyXaIFfQJYzZ0XOZmXodouwmvQubeRCSvYxIL
 x0lQ5jOCXzPBBzmAzEa8CHdOSIH5NvsWh1c388ugHViJZcc3NJ87tRq
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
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
Reply-To: weidongw@illinois.edu
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weidong Wang <weidongw@illinois.edu>

The stm32_csi_formats[] table lists SRGGB10_1X10, SRGGB12_1X12 and
SRGGB14_1X14 twice each, as both the first and the last entry of the
10, 12 and 14 bit Bayer groups, while the SBGGR variants are absent.
The 8 bit group correctly starts with SBGGR8_1X8.

As a result the SBGGR 10, 12 and 14 bit media bus codes are not
enumerated, and stm32_csi_set_pad_format() replaces them with the
default format since they are not found in the table, so a sensor
producing such formats cannot be used with the CSI.

Replace the first SRGGB entry of each group with the SBGGR one.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: dcb0f4c16be5 ("media: stm32: csi: addition of the STM32 CSI driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/st/stm32/stm32-csi.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/st/stm32/stm32-csi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index e71142634a17..e7e8b9f22a33 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -228,17 +228,17 @@ static const struct stm32_csi_fmts stm32_csi_formats[] = {
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG8_1X8, RAW8, BPP8, 8),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB8_1X8, RAW8, BPP8, 8),
 	/* 10 bit */
-	FMT_MBUS_DT_DTFMT_BPP(SRGGB10_1X10, RAW10, BPP10, 10),
+	FMT_MBUS_DT_DTFMT_BPP(SBGGR10_1X10, RAW10, BPP10, 10),
 	FMT_MBUS_DT_DTFMT_BPP(SGBRG10_1X10, RAW10, BPP10, 10),
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG10_1X10, RAW10, BPP10, 10),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB10_1X10, RAW10, BPP10, 10),
 	/* 12 bit */
-	FMT_MBUS_DT_DTFMT_BPP(SRGGB12_1X12, RAW12, BPP12, 12),
+	FMT_MBUS_DT_DTFMT_BPP(SBGGR12_1X12, RAW12, BPP12, 12),
 	FMT_MBUS_DT_DTFMT_BPP(SGBRG12_1X12, RAW12, BPP12, 12),
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG12_1X12, RAW12, BPP12, 12),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB12_1X12, RAW12, BPP12, 12),
 	/* 14 bit */
-	FMT_MBUS_DT_DTFMT_BPP(SRGGB14_1X14, RAW14, BPP14, 14),
+	FMT_MBUS_DT_DTFMT_BPP(SBGGR14_1X14, RAW14, BPP14, 14),
 	FMT_MBUS_DT_DTFMT_BPP(SGBRG14_1X14, RAW14, BPP14, 14),
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG14_1X14, RAW14, BPP14, 14),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB14_1X14, RAW14, BPP14, 14),

---
base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
change-id: 20261202-kbug-l1928-03ab5c3db9a5

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>




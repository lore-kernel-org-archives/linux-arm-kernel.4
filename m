Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE70606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m6znA8hu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFtbIN1o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CaT8noKv7i0f3SWR1fNvgi0M/qk/7gHvZuKwaC97iyw=; b=m6znA8huUUy7usFy7R9KDneimo
	1NY/437Zx+Ktm7RM4NVl+wKuXYqAXlCcHylbLfEdog+hMZ3ZELwL6u/7t+2+/Esc7thexCFr192sS
	nPSCzyhFZjhkJAy1gNKBgfcdqm+KuWPJTBHZ4E7jBQ/Sy8KPWqUEFjetseoko2wk33bc9lNgatU17
	8sQKubt6Z0qhtpSOfZgPH1N748IwC6fQeNBtVcoMmVWkz0yo2DpZ8CIYAgDzFe41afatkUqIojnql
	wBDTi7WswUPGigBqndREKSkSmgCUVX3+5cwcYTMsxzS1xBjFWjxqqbESE0nwoGJ3kmOC1uONzV2ir
	0ZhBr9Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQFB-0000000HNUr-3plw;
	Sat, 26 Dec 2026 11:47:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQFA-0000000HNUZ-0EKO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:47:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B24142B21;
	Sat, 26 Dec 2026 11:47:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285643;
	b=ShkUJrB0dTQlBM4hKZxFyUIKOkxIWQTkYSM/VbAU1susBumDmIip2NKt0nudZVxuq/fA
	 8UOuWrZIwIMDRY5YpPGGipcrczkYl0WdrB3/bjpn2ZmvbSm1JGtgIsQNV7gnus2kXjhDH
	 f9W9rkUU+t5KOW8Qwq+LoXDLdXh/nrZwgir7GUrn0dxmrHqTz21MLDNqqDxJo5Sid7u8a
	 CbhepfhDIY4S3kwjTr7Hi058KRm1Wbc1Cc8XrC90AYNUM+n4UMKeCZktOev3uNd0mi8xg
	 PcSl0NUqEbf6FrIFDc/0UrIqqn0mxxttx0NM3zr34WI6FF0GJxsGvOrHaO03BcIlNWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285643;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CaT8noKv7i0f3SWR1fNvgi0M/qk/7gHvZuKwaC97iyw=;
	b=aBrW+N1hETlOgURo4CLjYTrNlwyUo8Edm1Af/v//rn1A3zqgO42ts6u9AUfgsvWl6JEN
	 WZcA9fOF4i10D1LJGocAPOLulGW88LhaZWC+VaUrWz2iolfHPZUkLWjkP1UpdpneZ+Hgu
	 0tmB0ilAnxCXZi9+yHlLICMy401/IQX0Mp/EB3zdbGS+esk4+hCcGVXewO755JQMQ1uhz
	 0sz6CtByV+OZpsCmgpA5JmDss5JhipjN/TWXzqh60AqWfMqBN5AZqKHvmgf7j72Vd1TmI
	 bIBVtxrFjN4sxEtZYIKPo/Tm9ce03TL2M8J1OwTD19VI2Mh5eJIzK7xPYdTLBZ2jdTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D63011F000D9;
	Sat, 26 Dec 2026 11:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285643;
	bh=CaT8noKv7i0f3SWR1fNvgi0M/qk/7gHvZuKwaC97iyw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mFtbIN1o0UHbA2Sc+pDheWeCzeFqqNq58bEQTmXif5rgoHlg9DINizhpHvC2eXqAH
	 zoX/XBk58mzX+G+UiKoiccnIQz3VsYsY00LMM7E3czWmhxsoCT109KrGeI905fqABx
	 bvQTf8BuxIY9ByiiiHdpOhPEuV9wtdAksm33wUVDG0DudBql+qSI9l2pSheDulmXeL
	 flPQ+jeiCG02m3eN+aCz2FQUisFy+1QuN41C3CYpP/xKIEqDpxRIuiyRBdS2YAAIdo
	 u+Ugxux0b+hqBfdfWX46QX7Y1v0INl03CoKsI5yn+tyRG2rCY+mBYovP8BYx2ikJ8C
	 ATBP/Y/PhpUQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 347D757BF9;
	Sat, 26 Dec 2026 11:47:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] clk: samsung: Fix pll_1460x signed KDIV handling and
 save Exynos7 AUD_PLL_CON1
Date: Sat, 26 Dec 2026 11:47:19 +0000
Message-Id: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6CMBQFt0Lut03aS20JWzF89HHBKi9bMCSEv
 VvFz0nmzNkhUQyUoC52iPQOKUxjBnEpwN3N2BELPjMgRyUQFXP9kyUzpHXs2Nz3Qiq+MVVa67G
 SwqCDPJ0jtWH7ZW/NyWm1D3LLt/U3Ir3W/LecGliTiLlpGMJSF9yhdZq0bisj8/HVK29KbbisM
 rWkvZeWUEJzHB82IHetxAAAAA==
X-Change-ID: 20261226-clk-samsung-pll1460x-63bbd2841a2c
To: peter.griffin@linaro.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 krzk@kernel.org, s.nawrocki@samsung.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com
Cc: linux-clk@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285640; l=2340;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=0MiMXT29GLKphRKM4fyTtJW8Fr26UMxAVMROzGB14/M=;
 b=SmK2cIiKKVLY2tzS6Q1TRGpSM2QTn0h/YBn+hhxSh1UOLu3ZKlvihrXhiqNShm+M59LLoCcRn
 yMKz0D/M8T0BlOv0utCPZY1eddaHJCeaFmCndMZsMRJ060Hz+y2WrUh
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Exynos7420 AUD_PLL uses the pll_1460x fractional PLL type, whose
16-bit K divider in CON1 is a signed two's-complement value. Mainline
samsung_pll46xx_recalc_rate() treats KDIV as unsigned, misreporting the
boot-configured Galaxy S6 (SM-G9209) audio PLL by +6 MHz. The companion
mpk_change() and set_rate() helpers also miss the 10-bit pll_1460x MDIV
mask, pll_4650c KDIV mask, and unmasked negative KDIV writes, and
Exynos7 omits AUD_PLL_CON1 from topc_clk_regs[].

Patch 1 fixes signed KDIV handling for pll_1460x (keeping pll_4600,
pll_4650 and pll_4650c unsigned), adds pdiv == 0 and signed m <= 0
guards (preventing divide-by-zero and u32 wraparound when mdiv == 0 and
kdiv < 0), fixes pll_1460x MDIV and masked KDIV comparisons in
samsung_pll46xx_mpk_change(), and masks KDIV with kdiv_mask (using
PLL4650C_KDIV_MASK for pll_4650c and PLL46XX_KDIV_MASK otherwise) when
clearing and writing CON1 in samsung_pll46xx_set_rate().

Patch 2 saves and restores Exynos7 AUD_PLL_CON1 (0x0144) immediately
before AUD_PLL_CON0 in topc_clk_regs[] so samsung_clk_restore() writes
the fractional KDIV value before AUD_PLL_CON0 re-enables the PLL.

Hardware testing note:
On a Samsung Galaxy S6 (SM-G9209, Exynos7420), AUD_PLL_CON0 reads
0xa0210122 and AUD_PLL_CON1 reads 0xffffc49c (M=33, P=1, S=2,
K=-15204). With the s16 KDIV cast in recalc_rate(), reported
fout_aud_pll changed from 202,608,032 Hz to 196,608,032 Hz
(dout_aud_cdclk 101,304,016 -> 98,304,016 Hz, sclk_i2s1 12,663,002 ->
12,288,002 Hz). The pdiv/m guards, mpk_change(), set_rate(),
suspend/resume of AUD_PLL_CON1, and these exact v7.4-rc7 patches have
been compile-tested only.

Both patches apply cleanly to v7.4-rc7
(0c2bc7e77f8a46125d6da37a048612fe7dd4be24) independently of the Exynos7
PERIC/PERIS/MCT/AUD series.

---
Jiang Tianyou (2):
      clk: samsung: pll: Sign-extend KDIV for pll_1460x and mask updates
      clk: samsung: exynos7: Save AUD_PLL_CON1 across suspend

 drivers/clk/samsung/clk-exynos7.c |  2 ++
 drivers/clk/samsung/clk-pll.c     | 54 ++++++++++++++++++++++++++++-----------
 2 files changed, 41 insertions(+), 15 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-clk-samsung-pll1460x-63bbd2841a2c

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>




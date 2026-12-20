Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BB9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UtCuEGPf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq8KxIGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i/+0RLnkFNvOdTONHrPIfGuLvmHDQP3t5/Y0gbHJFyc=; b=UtCuEGPf7/fq1TMQ/7g4fgPFEQ
	D2EoHARwHWLCZPTf0GcTaZH+mjrcYBd1C6Wt9gocC0Z5iDrd7ZvWNsEa+6l2Uv/rWl4Ss1qbiTcRp
	k7ZqZN3cp+RRhYuWEwvGcdxbF2IKwV8utKfKYTd8e3za51Rk+TFU0s+9znQcprya3OL2DdS+BFBHi
	nzqdrxjW0hwU4ZOvMrMJECbHkqaL5YwDD4zC124S93+OFX87fX9Y/3SEx04XBcgc2FtIfqHlruI/W
	ns0Qe1pWid9H+UvWtbLfOpo3ybp6BnC1F+nGAgFEwyjQ9f2fXV/+ZrNcLv5LaAyJUqigTYXC2sq7W
	tyetDH6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr2-00000005sy1-3sFR;
	Sun, 20 Dec 2026 09:05:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr1-00000005sxH-2M4Q
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:05:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47E4D413C8;
	Sun, 20 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757519;
	b=XNMddDMnaM2nApcX1iaV+X4wpSoRyQeUT3dmQN1uN5q/3CPCf1Hl80+HKjccna/mlbDA
	 MlXVvllJ8QE5OD1u6cSXvicmchoWGYSg52/lYeBb0HD1Y5OlEbEGBuOXSC3+AJ16yLwXH
	 A6ggg6sh0ZmQ1qswl5KbMw2rrdn90er4Uu/XrIK9feXkZ6HM5nImKZG+evYFRwExYrkew
	 Mf9FIbzcWBjLiUFm/4vWWLg7JIHj3fAWcIhIUuT6Rq0evOzDta4Bb2oF8X63DGMIZQ0R+
	 1FycAU0vY4hV1aFD5m6sn1Joe08RF3srZCB62sqU2uqo7CxDKXBUk5H2kK6vFpxDkZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757519;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i/+0RLnkFNvOdTONHrPIfGuLvmHDQP3t5/Y0gbHJFyc=;
	b=gyng8+1E7IErqUu5OJWtXr3rLjVL1mDcwK9wc/gu89iHvURRINhfIYEkPev6mxpPlmUE
	 V1mRJRGQvpWYYW8Q6ArjzmpAFDU7BvpNMFvnkekQn/sxDxbNZWwnJIojjyx9byNioITgL
	 YNum8jsZOaRzJwtpnmEkS0p2yOSqZUifWPDGzNMvefZd3RJ58k+JoNZQMu4HeAFh8ch2x
	 cJrfOAWrPn6MSKVeJI8ABjgVkHDNmDi3Q+nZNNCGRssepltYBuM45VZxoEOFWzJ8zH4QI
	 iXgGsUcRSBmbq2iOMfAzBQ5j1B1w5T9wkCX4Dx300ENKx/6z416kcpNvlcJaUoeuC7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D5ED1F000DB;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757519;
	bh=i/+0RLnkFNvOdTONHrPIfGuLvmHDQP3t5/Y0gbHJFyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Lq8KxIGrJpuv2Om7Rel03m4CjUxHJKZZt/Rwrd7BOxAwSZzLRuKA7H5cCgu3a7QR8
	 cFMMHcxh02Lm2h7oF8GHlabGD8SAKfLpi9FZPheDLlThVbwZ3wNGcloiuzxMnBV25d
	 J0nc8OUs7NwCmuwSoEgExaReeDVINnPoNTtONfX/H9HT4onfwf8tI5a5jc0LzWCL+X
	 R0OLbFTEnJEWlz3cdSygJAqTFuN4EZEQutzQgSCvp76fwXh+jgDJ/5MHV36dIOz+bi
	 dTOJkwc2yxamkof3Rf66dvJFsZiZsfMqeAuqA8g4f3qPD0KDceco8kq1QdOHnYh7ez
	 orUu4X0Km4APg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A4DF55BF7;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:18 +0000
Subject: [PATCH 2/3] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-2-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=1109;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=XWQ4icKm3O5g0U2shQOwkVxr/HQtkCLoLngD0tiiqXE=;
 b=gBmmJvo3lK7gnxArHNt6pyyb/OVpHNh752xBOg/Ee9nFKHdXt2C1+JXpCUG102D4Kv/HZPxrd
 HT+IfdipmsSDpZ/0UCwbugoi/qpvnjNqpD5zlDmKygRR8qpkP0GFLBL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
clocks and the audio SRAM controller. LPASS needs the SRAM clock
alongside the existing audio DMA clock for reset. Keep all previously
published IDs unchanged.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..4ebc899 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -125,7 +125,8 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
-#define PERIS_NR_CLK			6
+#define PCLK_MCT			6
+#define PERIS_NR_CLK			7
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -200,5 +201,8 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
-#define AUD_NR_CLK			6
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
+#define AUD_NR_CLK			9
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.56.1




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5BF606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BmxYymjj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmvvTQtA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=; b=BmxYymjjK05KybCoPNTEc7gVJs
	Cr4Gq27Tfw2/LXoYCECQTn6iQrdNMG2wp/1DJl+wi0vSSF5bR98rwys38FJmAjXHxQUr4ZB7XlbOG
	iSOYkINW73qg9tutAW+b4siWgGrctMNhrKwlORt5398lUZgrytfRlmgui7lWQEsBvg+dXqZAX2T4M
	z/4Tp2sBvqrro90qhE2d1sDLiVgKpDCH5xPP0w7q7QB+1luNFy2Up6XLJY/YiQ7EbSosIWYrly9LH
	BFVp8HlVgsDmgWGzfVHyYwlfcP9aCmuCfCxKuhQaU/tumKijm4IHDSf5QP8IaF3hL9urVfb3VHmxn
	DFWmPYsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfL-000000075ll-14NT;
	Tue, 01 Dec 2026 08:56:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfH-000000075k9-1y8f;
	Tue, 01 Dec 2026 08:56:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CF1640655;
	Tue,  1 Dec 2026 08:56:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796115403;
	b=Sw+3r3BFuZBmRfEy6y8Cqx36HE5HIhohGGYFSgIXSAgud4GdvKFRilWNU+Eby5Q8q6Rl
	 GLQFfMIY04chDfz7L8ha3twTr3HxcK2HsIi1u2vuFC8O3IbvYEZC8ZlozbiZcw6xXJV9x
	 /z2URZt1Sl9xThMk/TrjkoGif0BUafWn5Sou5b7V4rBElxdPaj/Jx44LhrztWqR41nCtD
	 XZEaFFPyvDRFW/qt12k6/fW6XeAu+JSL5MKkXvGO0RJGJs54ekJs8Ip4qyYd14r0FQ527
	 PoOG8YAkcWTq/d52GpRGHd7tJQHJD7cyAXdpzxXqM1pNRmF2C1DlWjGNI1W05kFt5Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115403;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=0rzz3DDrEc1wNmgmObOF0H9+LtInQOgo0Ld09zwVPKE+L/WfGa02HJXhJDtUTIkNu6ef
	 p82CGUUIKM8E0z+06Lr2IGgumBZFPc6LALh2Ffl8f0QMdDUiJEPAoJGaFq3qTJTJBgxVi
	 mRLLYhYTzFJ/ApdaUOm96oiqOhSg684X+LsOM7gAcqmQP5MpDwXm9mbLjaY6E5YbL/iUC
	 TSQsye436JHuk24c4KtyhTOp8VJjIOtD69lYAuyC1zQ/h3+n3p15+ocFYOhmDJQgYlrqs
	 wbKXpSE/UAB+dYLrW1NvHYeIh+LiAOSr0jharlFupYpruW4SUOLzDHTlAdpQ1HtDkqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D79121F0089B;
	Tue,  1 Dec 2026 08:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115403;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CmvvTQtAyy/zG0g4CJ24SC+5LJoTODtPuQ75LLyhrFi6Yfl+mpJxGNSuhUKM0feDA
	 5siDsxGWDnAT1xVAUK8Clsu87stGkknVEW9OGmUAEY39rXRhJxsyoNGbk4eUf4w4Oj
	 hsAtD/Fh+Bmp3heBXMxiWc4vkncXFbbkHHnOjmZ5yOb4ZE2Kg0s+BFPFH/loXuZ4LU
	 Rj5fSdQskHTX5Mzlhvv0V+11SolV8n7HjQBvsdWqhhj+OUYDJQeV5ms+/cZ3m4m0X+
	 EkrpztgVh87GcEhV1hpGC0Acbx1xM/CqOJsR5zwRWefxc4aCPzPjmbmfax4B+Fj4nX
	 SCwAuEeLDGN6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6297E4EC86;
	Tue,  1 Dec 2026 08:56:41 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 16:56:15 +0800
Subject: [PATCH RFC RFT v3 02/13] clk: meson: clk-regmap: Widen the divider
 flags to 16 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson_refactor_n-v3-2-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
In-Reply-To: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115398; l=717;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=p2fkHRsE0Mt3fdhEGoZf9FmF28YReulbanGT4yW9yo8=;
 b=sH1HCBqCItf7g5k08CkCD3rJKurphAssHIwBrGHEM0SduFROoBW037peZvH5a294+KmopoeYg
 86Y7VmEnOtQCmxdEy+lKrM6ztwRTjx5x1CJ+WTI8MXkYenu5cTigQUY
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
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
Reply-To: jian.hu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jian Hu <jian.hu@amlogic.com>

The common clock framework gained CLK_DIVIDER_INVALID_ZERO (BIT(9)),
so the divider flags no longer fit in the u8 field of struct
clk_regmap_div_data.

Widen the divider flags to u16.

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/clk-regmap.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/meson/clk-regmap.h b/drivers/clk/meson/clk-regmap.h
index 8e5c39b023e1..ee2a4b3408f0 100644
--- a/drivers/clk/meson/clk-regmap.h
+++ b/drivers/clk/meson/clk-regmap.h
@@ -75,7 +75,7 @@ struct clk_regmap_div_data {
 	unsigned int	offset;
 	u8		shift;
 	u8		width;
-	u8		flags;
+	u16		flags;
 	const struct clk_div_table	*table;
 };
 

-- 
2.47.1




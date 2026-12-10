Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7D060A2623
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WopBRI8v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjWDcW5B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=; b=WopBRI8vpHgatwviVFy2c8FLLd
	PNZJPfjP5jIP7f8QFbYcsFxv5dbpRrjWeJASnq2P18LIZPZbIcMY7Xyufk8rh0LnwStZTEHTZ1nWB
	A8fLquRfz0Zyg1XMB/+yA87b3VyxEsV9GoMeW2oDDCvFOh9evcLtQ4FWfbuzmh0TINZ/WjaVlPQmr
	CVxVecp/HS3PdA9/ECVRVe/CLKjqPVDi9aUDYEC3aZQVMkr/SPCmSZ4E8qwHlpof6NaK9dKI9rVNz
	XF+d4xbcB3q7JF+wgafHBlXijEcy2CLVF8cOzWO6wosF4MHGb2DSa/f8EG0+k2f6M1t3LjMQ0RGJC
	4Cur32iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcID-0000000EkAU-0hPs;
	Thu, 10 Dec 2026 11:26:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcI2-0000000Ejpo-1qyX;
	Thu, 10 Dec 2026 11:26:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15675626FF;
	Thu, 10 Dec 2026 11:26:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901980;
	b=loSvgKEQUPQ0cD8fdnfDtM+TQTwLft3MEPnJB7AgAGTdI05W4xsHFfKvTOOuuWJPTYNc
	 BDqgEFhdnffsSVugPCWjB+m+GTGiKLV1SU4SMdQ/l/iwv8vfZGwWp3tEd2qazxXxIJLZW
	 LBiyNi6yp4nMkDjSpytyP4q2R/pxZ8twiX+3Tr4C+u5/mY1U0htBdZFskeFtDGACrW+u7
	 pQaYD5N8X3bTVPUcFMBF+J2A6MdbRYDFaLtpQ/3B1seNUfVrWMBJbbEmyT4AoyeK2KCef
	 L3gpPpQdcFVi9w5rT8a34Iw1B7fzchv6LXc3kCkra2j0cuaHnfsdNFlJKquhmClrgmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=09t0yfR5KhJ5ePuhVKdDf60LHPuzTndIJCe2F109MMvSjf0ks+188SU9BbBZnPEJJ54v
	 o9f507AxPYuHJdDK55HTOiZGKzWG4xNeI9ExkuujUwN8Elv4D7nLYM0Q+IfXfu0ZpZM4x
	 gYm8CxHYKiKa1Fv8LlFjzR25Wzvia0r2AYSh1N/fD/+TJIP9kWswcktdQwqXOC54f5+cm
	 xBBQCZYc0XdE+lwW08d8Dwseje1S43+F5fnHlnGbjjPr6bhiCIRIUq8+h3OvPsESoJ7i4
	 L3/2Eg8iZN2U2DJ8ACfm8UsNY8E94j4abhkPSxNhR87NDfvzNCyCo+3tG7tkCRN0rLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B5161F00A06;
	Thu, 10 Dec 2026 11:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901980;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bjWDcW5BcGLZQ/VlM3Xx6d3TnsXz2hCyTgixmenLRspWpxkeSfNJXWnGNyAiOuWk2
	 HtwALziSWrYe95cxw8AZ3E8TvnwuwoZgAMaQth9LXe3DrjK5eHWjG68jRORpBb8JvW
	 RRnpaDUalRJN3BsfkBochUYVl+mPvymGmcN9vxUxeMQQbpqTUMZPqucAwsfZLDU0HO
	 cdvjDnTadx6+7f8cv5ACZHSngxruMpQdLkHkefewqKIu6f+KbpEU/rI2CdV44yZjXo
	 s6eVQzYv6LqT0L4z/wZ6xGgp+72SJ1BrECjyA07MFucR2h/Mg4B8GPzKk9UeaN0PYn
	 HiIhsK//jxlBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A607D51F7B;
	Thu, 10 Dec 2026 11:26:15 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:38 +0800
Subject: [PATCH RFT v4 03/14] clk: meson: clk-regmap: Widen the divider
 flags to 16 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-meson_refactor_n-v4-3-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
In-Reply-To: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=717;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=p2fkHRsE0Mt3fdhEGoZf9FmF28YReulbanGT4yW9yo8=;
 b=Cab0STQ4+fywmbkY6ac4OZWq9V1fIeVUd1muTZcA5YylWd2lENkYaCXffcWEA/HqnOeuNXXbT
 D+GGI9bjuriCLNivceu4Bm7+PD4K+pLaG5JgvxbjaOXIeqdrAMja0pf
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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




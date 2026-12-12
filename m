Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A030606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 01:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bmb9G5ns;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=Z4j2AQUr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SjZSTpN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WHFlq4e/CB2yayLX7C/wHrhizBMT8s4vWEODQtEwXEs=; b=Bmb9G5nsH6RH4G
	QeB3FJgmWDVZbALr0B12H0u7Nd/ZBlenkZp9ebG9Wye28gq6le9cf72vrx76vigo9P6z0nJSOgX/p
	eiSI+xVmWGkmMu86E/Mq0AjMRXeB1ugovgUURE358sGwcMYKHxaLIGHpGAoB+TA+3QXIVP+71/ruc
	R2ogQL0ORUPKqyJa4LX7UAeyvyx+1ZhbLB/ScrUY+JMDkJ5LH7NzfoM5ZWFuraL14zFl6BWGBeugc
	5hv9yPZKBjXVJ+P8DN8aarq1mCVY64VFvgNp7YnHeCj/DUIZqNWc9XBthNeidMXYORjYTAYpEo41X
	24WKmYwU9OCVj4DTMYZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCGC-00000002JdR-2atf;
	Sat, 12 Dec 2026 01:50:52 +0000
Received: from flow-b8-smtp.messagingengine.com ([202.12.124.143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCG9-00000002Jcd-0rgJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 01:50:50 +0000
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id 931C71301348
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:50:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 20:50:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797040242;
	 x=1797043842; bh=WHFlq4e/CB2yayLX7C/wHrhizBMT8s4vWEODQtEwXEs=; b=
	Z4j2AQUryI9Klk9QHPwL9y3IbDWO9NoteGnumv/mjSf6yMhZYooEhAfpBc6bCb4S
	FBHUUqDs6fz7qqy14T/GFrO80FVC9aZai09K3Hqm2xW1nvQjpOMrYm5E98yubHGW
	iKuFRUeJsFYSY8umGxi/zEX/BZ9hg0Nl9xBXu7GgPQc0MVcSPL7E/vvt0nMRUgHy
	9sk0Z5JPAIIMRLlvcz8hAZ/KG3HGqPyBxuav2UfR1pBjOX7TI2DAzajr6/24jZct
	4O4a+HpK64GfQUQZa7xETl2Ld280dlBLUGSld47UpLXWNAgLfU2FJ+et+DKIomwX
	et02sY/z5MsIhQTSCW1D1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797040242; x=
	1797043842; bh=WHFlq4e/CB2yayLX7C/wHrhizBMT8s4vWEODQtEwXEs=; b=S
	jZSTpN7lBw/+2VyEkx8rUWuP8HjubSkiTS/91X8l/1NwI6BJjsjhGjClhxNWbIw7
	fAmUCRR4u/okYSuTBmpGs7p7TvcJUUJit2uSVnYuQZrhWoQq0FbkqSH6xYFPGQg0
	tuI4M5wG1D8GpBNrJaXffJ5hyRLJyek0dcNh51NHn9CvYLtzoE9Vjdv/du5Vsb8w
	7OUCwxMfuixVxxtf8Sbi/TKCN9GqunGTaz/N0Niaf7Wn4XJLRos0HNb5BxtmGI2d
	W2Lfa5/Wob5EgHz3iC2sDxeeGg6miTcIR5ilX1+gccRAWv3oxiPH3gFIYUoJQ6/H
	lzv0xz6Ii9bIMIYXqhcig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797040242; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:vAtUHuYrjwL0lwkTvX6xd87QmcUWzGUCMMxxoqNeUDocHyE
	x8ecvnxuY2ujiyhDPmFmCXZKxXmhhW8q3BL0j1m8507NXsEamDuE4OYOA3hTSmU+
	H6H4IrrZLgR5W/kGXIvoLpqtMkxwORpqaOXKwMRZUk6kK1zgxcnC8t062we6C326
	R+EIVanf0WuRJAG8cilOacbpN4Q+mSDIwIxFAyeddIw3uZqNKZGiUHbuKHAc/CTl
	ELkSTsz95JHNe3KZHQIlouOdrCVBwCAPXkta7lSDUTLuSn6QyS6qRdHVH6ayOJZx
	ROPcPuIfq0BEBovwmkbzXvKx3a73Oz4uoct4Vrg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zernXadQOONrW7Pti8Th41chfTTA0jXnw3DWzjooTRs=:n9qjQmzkeahYx7Di1LzFTKl7yq5jnT/UZu/KpWMM4KQ=;
X-ME-Sender: <xms:cagca93GDlb0-FnWvtBBkYSHYW9kTQ28MHinz_SjoSBcOGX6l5e74g>
    <xme:cagcawe6kSXmsC_EYHUdQMI1GBkK5pfjPcp94CtH0D1LE_IfA6vBLahSgDz-xRGwL
    QccwdEMQJYynBBRwJ9wkKKcvUTaSsrN0MwOWl6t0Ox2XizZZnSd6tc>
X-ME-Received: <xmr:cagcayUQXr9rBLnU6P4pjsuJ7Xiu5tNs2I-irJ4klVip6A2vieO8s291AI96BO4K3uMPPgbQ0G07JJQmqpZEhgifBJS3tni-Rg>
X-ME-Proxy-Cause: dmFkZTFfnVtfk2/HbJ4gS9AlHrjttacgXGfaxgoE14ZRfQixFidmkeIOWsnRhm/t9xgbcd
    JE2UwweMvqLR4HSaRtThp4+EsCbvJhMLucsXOuyNhV4vVSktK8+L/bPuhcMzjOBLa8SIac
    QKboOfuXsPaF7iD3A7eqoKAk+jZZXL/UfhLmtnR2WKhzNEjhfNZ9Bq3VDzT6RpkoV3phH+
    j5hCsT43F+BjHN/0lkd5SNEwIBXgrPGGGii46IbZcVcjXsPYVHRUnBEtKfJia04VHgsN8K
    FU3hnkXprFDT/l6WKcjnA0O9LwxPtF3LCxwgdv6PUVr0Rzewa79v2N6QnW7BVyYq3LACQq
    Fc+oa99kn8izIDnS21Oza7yCkMGVsO2F0OHkzSo4K/lOkkjD+QLrPdn+rweV64jpZDG+Fi
    AWxQ0Yd9QzUenpC0gAqw9eQ5k5MBuNH++yB5Hyg6YEpmP0riaCn1oI99OruoGHWTq/HgzE
    AzSdxQZo+vJVCKyqlz2i5FC0dsx1QbBuVU/uvIv6v8ds0n063VnsTAeT9oa9KB8JXqRhNn
    uJCNl2VTU04+MrbQkDHxFsiIPeMdG3jY87cAj7BxuarVbdeSumMaDM0JsU2NkFTW2hQbWQ
    H6oGWIzFgXw/Hr537bbMUjUic7jpKPiGnij5ZyAflXGekWhD+S5ErWdj0DWw
X-ME-Proxy: <xmx:cagca48y33zI0_W9JWmrw-jhhL7U9fkgz0e0nDC5gCnN9kPO5GrckQ>
    <xmx:cagca8igD_2AlhyYBie7PVAml4SmCOn7pQ4kOROYONdVBLsLJgTszQ>
    <xmx:cagca0dJ4o3A0jugMncffg0MD6BrdpNNFh3AOazGLuaN-ShPfLU8oA>
    <xmx:cagca1ICzmpccDw4uPEk8JfxQHkt49HyMH81-5EINLKB34RCR4CrNg>
    <xmx:cqgca-1rOFbV1r3RYL19689SIxlKKpLPXW12D7xT95KpbQM4NworXW-G>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 20:50:39 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 12 Dec 2026 02:50:33 +0100
Subject: [PATCH 1/2] dt-bindings: arm: samsung: Add compatible for Samsung
 Galaxy A6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-a6lte-dts-v1-1-66de281c2791@lvkasz.us>
References: <20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us>
In-Reply-To: <20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797040235; l=1055;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=n9qjQmzkeahYx7Di1LzFTKl7yq5jnT/UZu/KpWMM4KQ=;
 b=4A8PRtOZFIdg3VD1EGwylHwi99ja+3Tij1O7ppGVGTgi6hMIczIi6ItiY1Wd7WLdeB89VjVx3
 RZG4D894bqcBR1Uz+JMa4w/aBDEtjxPEP2snxH9hLoKZOTFMr553wqb
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_175049_377578_5CB127A2 
X-CRM114-Status: UNSURE (   7.93  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add binding for the Samsung Galaxy A6 board, which is based on the
Samsung Exynos7870 SoC.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
 Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index db19a686f490..cec54f533d21 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -217,6 +217,7 @@ properties:
         items:
           - enum:
               - samsung,a2corelte               # Samsung Galaxy A2 Core
+              - samsung,a6lte                   # Samsung Galaxy A6
               - samsung,j5y17lte                # Samsung Galaxy J5 (2017)
               - samsung,j6lte                   # Samsung Galaxy J6
               - samsung,j7xelte                 # Samsung Galaxy J7 (2016)

-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CE9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hSDGkGg/;
	dkim=pass (2048-bit key, unprotected) header.d=timdoug.com header.i=@timdoug.com header.a=rsa-sha256 header.s=fm3 header.b=ZTmnok5d;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=02DcHLzp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=haZZDod+6sJEN2/A0/Yyhs/TRah1Ww7qbCMimAF4z6c=; b=hSDGkGg/2bI1WV6L459nsLdTSP
	4+ImzAexweYw4sa6axAUjcTZVepzZVHSjFFMuR0xWySZ5QEGRX89q+BwXnwMxE3plz5OnDiCLLzF1
	P5LhkX3A13facVfnvXd7Fz6M6DDM7UGoilJZrdwT6IDDBDEp8QobqHC2/r8zw3BUKfAYqLdRajK3q
	9fDWbzLoPIkSZBe43LzlJ/259ml+5aPUbkOgbEM0wyA5mToHYm0s0uCVQK/2G12Y5QjdyZJwKar0x
	mB8Ds6FXCMJCpQVGVl2n3I5Q+AmGOwE+VDw+rOPylrH8BBEuR8k0uHEwCKpQb5Rx9yKlonvZx87bv
	4F/z+b6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE4e-00000006O0V-30q6;
	Tue, 01 Dec 2026 02:58:32 +0000
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE4c-00000006NzA-0GnU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:58:31 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 3564B1D0053B
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:58:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 21:58:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timdoug.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796093904; x=1796180304; bh=haZZDod+6sJEN2/A0/Yyh
	s/TRah1Ww7qbCMimAF4z6c=; b=ZTmnok5drJyPKknHvVw0ZJc9T551OiEynNk6a
	SbxurxirRT/nukmHttzIITv/o9nqlCpZcxjOeGlwjKHxZyA2MLKKbGOf5efJKWDA
	qaQUPSpwCf0Kc1rt50WeKwzFQetwLDnIVlzcYwZYPdgkWQzxKvmiDd2TMOb4HHSU
	AghTmrUPmRbZzptT6mKvtY9ZQaHuOX76hJPktLdhCEN5KYfabu3zoWQyPGFHrcxH
	VK/MQH22L2D8ZuXIz4J33Fu8omdC4h5UnXjx+qIXU88u1ConOk3i+M7QNfur6/71
	fdweykMWakHXPpslRaCF9H/GVumyFu4B0xA+dLnBElySWqNbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796093904; x=1796180304; bh=haZZDod+6sJEN2/A0/Yyhs/TRah1Ww7qbCM
	imAF4z6c=; b=02DcHLzp6gNhniJbuox7qbT24xVlSbiHH1OrGQdGQwKg+Ap/cOO
	shAqYdc5FSmrK9DRslBy7qC0tVKj/9RJKE6/sD+ddrlSatFyxt3Mr0fqBz164fBc
	Xjos27q+ZtrpEzx7n4clROvIvJXfPHF8wciy+bPdpl0hWghOVKB0R+UZz5uRyGSr
	MJP2m+7U8YUgVDfa0wjVCsionh8XM+HnHQzFn3tk6wtLtUbEHToaAKv6UYvrSoYt
	/zO0eohIjESjVJ0oP7yOOhlNSmxuP3bZW7qk/HA53HDQvhb+PHAXaRk7p+vLFYFx
	0G7w1/yK3fA/iA+DBsX3ESxUc72qI4lVwgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=timdoug.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796093904; d=timdoug.com;
	mf=PG1lQHRpbWRvdWcuY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:dufYkhF8skse5hHdRvLGpYYwt13yI2IbOGDFV5+G5YzRuiR
	t09wwOMShFWFr/eWXXzN89s2NqJ/vkA2nhz1YarIwqHaE9oM5xhaviLuTq5tbjJ8
	M+E6Vjs78sSF8QpKBw2kQ0QthM6n3/4HJN8uC5ig4LoPvuNLjQ77hyw+QWhQtaZM
	GQuAU2EP/Onaaj1y25M79dAmR8JLTmR5KvOssSiPCjK4kauZ/QRroDhnUNun9kZl
	oW2iqF4t5GGUwyd6nR/NX+st8DV51rtxidtkVp0Z96Yg4QhWgWt+HmGciP0p6vJc
	q0hBDgPZTDG46GVKhKf6wBKW4JbUQ72rc8g6BFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:YHovFBpw0F359bBGD/QjbaMa10tX6Wu3xCgFGJ624Ww=:gQyTxyqm800xGJDaP4RPZhEV44sdG8vOrhsTZyDi0ko=;
X-ME-Sender: <xms:0DcOa2K_P8it2Ho2BStZqK5FU4wTG6c4pxpgrXwjwNBtXK3Rk1pYTQ>
    <xme:0DcOa0IAcczjhse7LWD1dBFVBIt3CtDa8hhu4YGiWVNY-mRI1RpYH4dYfbkYuVOCK
    diWpKk5hiXnvsuOWqGXmmIdONQjKqxJHIOfWOmcB3oEAeSTXRNM2A>
X-ME-Received: <xmr:0DcOaxjR8J5gsZMT_-Jtw_CKxO2DrVl8vl8dRr8uUT4wAHTy8yygbgEbTSsz>
X-ME-Proxy-Cause: dmFkZTGyoaekJ/hB9zy6glyYa8BhM0J4wD0XPdsf66Scsb1z1W+DpLHZzV1Tqa3moorcM3
    f60cgmF3KVQhDWLWrgHdtVas8J7MfPkBEaS1FGwYFRrJ8PvV2DkURK+L9f5NIlLgFEFf8X
    iprVD2oAW+xVyoRFE+U0ZJ7el4sw+pu6ZhvCeOtsy8oSxBDZehCjcl8WYGTFz/GdQT8myY
    6VLE4RhZl0o+L+/6Dt2I8gzANngbSZUPdeKN8I44k2eQcoANe5QcT/cZvB6TAbVPEX6SsU
    axl+aTMDHKd877buM+r4D4dfX60jntpIDZ34dk40ZiQaEn8rDDPSAnlFNebJGyiwTh0xhQ
    9ZCD8p0ypyA4+9szQm59XVDyVbgZcxXZYkhvavHf6L+4+sq03psRDM7BKbK2PZ+eUG0YVm
    qhjk9bVXvMuVFvClGBKH33PGwnNKG9EQjDIHkoP7ttCQCibwopNX/RZteD8YkAvc5WJewi
    /mCEgapEpUqrgFHGx8T6Tuz050RnMFW52SqYm/oNwk7ZpMMImBD04a1jCTW2BCAZOWVvXa
    gIeTyvmWe/PBe0rMfcjneXaIXfQYbJ4RmLawP9srcd2X94hHTAPsJn+M3+rIfednDmX9BW
    zqYq6gBttOqPxGKXkNnFf1gwAbRyWW0HLWOB36+KjV49cSGHmWYkII6r6teA
X-ME-Proxy: <xmx:0DcOa-On9ly5lw8O8mwnPGovclaRMNNXHpO2UdZL3RQXTYuORehzoA>
    <xmx:0DcOa8ovmlhF4jUurtM9EhxjKvLGickXuVtztUMxXwStTLHuXPeqGA>
    <xmx:0DcOaw5bRt3CxoXe8pYaROt5L14wOFHcN-grMFvzFh79TP4wsqRucA>
    <xmx:0DcOa6ic-XgDu06HA7zixq8IEHBB_BoeDWDAMxTBonhUzeRHaw5jaA>
    <xmx:0DcOa9iOpA_casWnQG9HysvT4_qr-JI7j77FKzFj047aWvPh45G7xNyX>
Feedback-ID: i12bc4175:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 21:58:24 -0500 (EST)
From: Tim Douglas <me@timdoug.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Tim Douglas <me@timdoug.com>
Subject: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Date: Mon, 30 Nov 2026 21:57:41 -0500
Message-ID: <20261201025741.74939-1-me@timdoug.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_185830_392562_1C817934 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
and the PMU node in sun8i-h3.dtsi.

Tested on a Miyoo A30 (R16) with perf stat.

Signed-off-by: Tim Douglas <me@timdoug.com>
---
 arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
index 36b2d78cd..7348fb110 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
@@ -180,6 +180,15 @@ opp-384000000 {
 		};
 	};
 
+	pmu {
+		compatible = "arm,cortex-a7-pmu";
+		interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-affinity = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
+	};
+
 	sound: sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,name = "sun8i-a33-audio";

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1



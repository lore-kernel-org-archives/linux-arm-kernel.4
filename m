Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EB2606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9IMMQfG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrLl5HCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uYu14fCaBGVpbr1ZudM3uDI7xd3QsGLTDfSofG2+JC4=; b=P9IMMQfGrE3SCgqV6dzVeiR5Yz
	20UeVR4PcyXZS40/hUSsraHJPVq0Kv7wjp495LQjRKs5h7X6kRbWHyei7sEyseXi7i00jtI3PB/0O
	jY4bEWxMOiGmY2qtIVDcSLHWALqt/LJxIwljf6VKF5SVSuMmoivd49leaxFvp8UdwcqaP3hEe7WQY
	Z7GNBjRB/qRxnhuITlrbFjdmRHdlGXsixMqA+m9jsR2IRT+4xmKdpWOAsNceg2LQKf9zEsctO9rrf
	BtshWm6QEJq2I4qbCnvZ829hisq5Ipdp3pM0ikctJ91OxVZhy5Kv8bcSXZeG3FOl2crhUYacmNKXQ
	6Pya6QDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb003-00000009zD6-2VvE;
	Tue, 08 Dec 2026 18:33:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb002-00000009zCM-0QEt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:33:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8BB8E6221E;
	Tue,  8 Dec 2026 18:33:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754793;
	b=hm7ZfkANDTS2ExJ7cloE2/TiPECQrCHhODuatBcdG5zNDUMUqz4+ejVRYmiRkkSQKxNk
	 gjoMAW68i6RUdlGXITGj2JYBn3QF/6aiaglvz/TtNACn1HVJRuohEOGMTWvAg/KQu0qxd
	 1U1gDa3IzD5mcm2+DUZlq9l6V5jDTesP+kUmmcCf+91sPY06pxShxvC2sbgthNDVnupwm
	 e86TsTu3D8q8EGpyWwLZqIRp0CjNMdgO/KeUc1IMAndPTzLkNR9egSNFljFhjgn22ubY3
	 tDzyFZGD6QXkg7lpDeR/xvZ4VUfuPvPSVEzMj0TXAZl7z3VImaaZQblr4K3cefKYHaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYu14fCaBGVpbr1ZudM3uDI7xd3QsGLTDfSofG2+JC4=;
	b=sh10zZ1QXDxDdP/GKXmJtwe6iRHezjnv9FKmKShglPRCQauHsujNny8jZLSU7UGp/KaM
	 zTdr1vjyGb+Yp2+uqIyEefa1tuA6RK/ufOdD+8omk+mVc10hUp30WO5VGaQbUybJD+N0N
	 +2a2qgmbnYbGuH3YDnMMNrOm3i121zdlHkBVr9ZR4UkcoNxEllEF4p3cvEzR1VJAt0klL
	 4IYd9BF2jhQHAikUAuo6A9uYniB/neB5htqfOSoM40RcNR+Uv9bgC0fG1hKti41PO/0/P
	 Vmlh6KWn0K8/IXhHOYOQ102kq4JTOo0hdXei1hTkjDgHcbGmQJbVcH1V1Zv9wkWEh1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FD391F00A07;
	Tue,  8 Dec 2026 18:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754793;
	bh=uYu14fCaBGVpbr1ZudM3uDI7xd3QsGLTDfSofG2+JC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VrLl5HCf6IXxFBMDPAsoTePaF6M+CwHcBpEigrgAMRKlPjIOqS1bLW2SOvS8iC17J
	 aVbPBFWICB07ltg2GRzjox+oeBqdqO29GuJw9p+UsnLFX0qRv1NbfW+84e4UVo1rTX
	 aQykCCIA1uhGDLuTCG7Sv2mmfH6KI4ruL3P4gMWeVSqiDaePCDuOjODf5LWD9T6VZP
	 r7OoXREsDCZSfg/6sY3CIECwnLH26ICnI6uBKxZlxaDgH0Rxf0KD8MSXG1rpjxZ/zQ
	 EmDEdAjkdHGEdPq4QgQ9lXue7Uj96rc2l2T9vmg3/me1izO7wbcUfjOGXPsq8f4Bsc
	 RBWY3FrvpRtaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A55035149D;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:33:14 +0300
Subject: [PATCH v7 6/6] MAINTAINERS: Add CS7542 global control support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-cs7542-syscon-v7-6-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
In-Reply-To: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=1223;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=lBEjTsPm7cMHG2pKz+o9TdTn+RrOjo7xvdhjMHWHTKU=;
 b=bguO7O+RKfSFBWRTuwbPy1RzK/AjIgPAUjeEmciMzMHESaW4KvOeUWxDO77UpaGk6FCccKZLO
 h7vOuVYJa6UDGFgeVruYusUMbUt1ufOoTAP91fpsEGR/erMN120rFJM
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add contacts and paths for the CS7542 clock, reset and pinctrl
drivers and their device tree bindings.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..528cd2932098 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,19 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 GLOBAL CONTROL
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
+F:	Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
+F:	Documentation/devicetree/bindings/soc/cortina/
+F:	drivers/clk/clk-cs7542.c
+F:	drivers/pinctrl/pinctrl-cs7542.c
+F:	drivers/reset/reset-cs7542.c
+F:	include/dt-bindings/clock/cortina,cs7542-clock.h
+F:	include/dt-bindings/reset/cortina,cs7542-reset.h
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0




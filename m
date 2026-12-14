Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A123606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wxJFnOWD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBlx7G8+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RHOZf59RJDYk5/kJI6z8LsMEgyADOP4IDo2RvCBNPq4=; b=wxJFnOWDNE7sVFK3aRes+lGIcD
	jfsyai+lP3G1tC3axCLTto7W7EnrHSJK+aAFPIGvi5hGztjr/R7dQVhlHwtu17DXNyM2bzekW2TXC
	6i6LkTxrxB+eaCWzH/+vn/CZUUUwsxMnGzc5ZH3DI8QbXXVCbhnTIpITQ+8NDHdIvJCnHEUgS6IaN
	gOK8E+e6kVxDl1bi/uqCH4hpTPdYZyzPTma0rLCqDdgIFSF8QJrCMQmnZ6VC+mUzYS0n2SJiLd4Zl
	IFlXYwuyEA++98I9/p+TNSny1eQw+YZGclbqNKMvUj0rOC65WpMu04QjC1rcn4NSQuuxtbGuYQ1Cs
	n/KwgBTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyHI-00000006EuD-0lg6;
	Mon, 14 Dec 2026 05:07:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGH-00000006Dpo-2tBH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:06:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 714404385B;
	Mon, 14 Dec 2026 05:06:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224769;
	b=hA+01Wjl27DEB2ummpK8rxgMU4I4ZrjJZClyf2ZZs5Sd6fSfdxuiq67OEfaVxaEuv+FZ
	 ZC7uR4/QqYOsyaDfqHoPr4s4iBeZJHCK6J02m8FonpFq8/uV7L78HmZrX+7oqE7ZVEdjr
	 o3mkERkTriVN8Ktip2G7bjuQVekJfCloLT6sp+GSKCGLa/R0zgFQIQSv3zz1BQjl9rx5x
	 X+0ZuDFZScF1Aqv8uZtCxxdE1rPz64C/+HkXi+9ihJZGRC974Vl1uUdz7fpuNcpXksu0c
	 FMl9+Yi501VnG3Ihw+Zzcgp2u1Im8sjHgbbsqkGOfSLqWnGRoUsic2aVKNoMHE/EzOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHOZf59RJDYk5/kJI6z8LsMEgyADOP4IDo2RvCBNPq4=;
	b=BeXG6NUY4qHsk1n9pBTzCy7I54N9QB1gX0KK1kwYBNen9igk7UUIj9fq16dD9Sg5ar69
	 /mk1mGOql1hCXJ+qf9f2YIP3UUr3roM/qhg33CwE+2gMEeis/LwGaJsDJp6zQGG54r1ly
	 H5qcF/Ap0WyUA49WiKg26q0aGANsU+Qof0cMPu54h+TGp79SwAZDR54goe6JDOJaxp3gY
	 18sTxOaXIdnXU5ygrcheWVHspaJ/lsTAAC7HYLGyOLI/4RV3g5GAxt+Kv7n7+iTxyV/As
	 rBNLm8Lkf3t4qck5clN4+Qsuxzsi05+n5zLlebsOeMB+wFODC1ON0iDItLlKhGAJe4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34D0D1F0156D;
	Mon, 14 Dec 2026 05:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224769;
	bh=RHOZf59RJDYk5/kJI6z8LsMEgyADOP4IDo2RvCBNPq4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eBlx7G8+VOzS9hoti01XErg6dP3Mt6Iq2dodhClkK/fxkEGXczG37iJSGAMvvdYnt
	 YCNXHKERLKXHGohD2XrymCXaVO/Rdip6pmPfRv1X/MzvreKU5Y9s7LcenaB9b6YkQJ
	 6HeWlyYfO9anLDpRsZogfv4qHCulytrBgfDS1EOQ8RUwM1m7n/xf1F0kHib2+cyyrA
	 IgMk34UpJNDSewUhgOipgLdw5PfKgx2u8vdibRU8GwShRsJa6y7SSBvU+nkhXTblRQ
	 tQrXHVLxwMO6fo3DKIDbKLkyxToCvyBovVi5+rgM42H9j33u0jt49yn/QsyOqDlQoN
	 0R2gAs4KFHedQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0C825396F;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:06 +0300
Subject: [PATCH v4 3/3] MAINTAINERS: Add Cortina Systems CS7542 TRNG
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-cs7542-trng-v4-3-c713bc231b9d@gmail.com>
References: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
In-Reply-To: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224764; l=855;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EjSop3EU11ozksP7HFUUBwR7o6iSG6mV6UfR/zgMJpk=;
 b=ZrDDjEKTMQ/G9q5I85tcX0Cf/ei39ekLFKNmCDYR5rD4qIxvflAhoi+wYrH/zWtnQegwtUq4Y
 oSzsY/mMNqcAxwBi7hrj9Fs4Cv9wToosZTPhfVPEbNPupSeSrRKXl+1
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Route changes to the CS7542 random number generator driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..ff17c8e65cdd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6909,6 +6909,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 RANDOM NUMBER GENERATOR
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
+F:	drivers/char/hw_random/cs75xx-trng.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3629D606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RMOPZzYk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwLOs0hk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l0RWIIEaylCAH4mvTfj2cEK7ekr5pQ2ouqK/ZIqLPZ8=; b=RMOPZzYkBRM5seumHGKQWlF1uq
	N68uIxGcS8azdhdBj7kA+5sMm1bxi+UftHBLDSxCeIbYPoxOiiHH2E7Yl8HA+4Q85TxL1tzKUQD/C
	xoExX34ekVaGAYOMQH8CJP6UUh4YkYbcLfuTvr7apuVkMZCtPZ1X3O8jAsBjS8OYrVWdJ7Gh1opgW
	fOSiMkJhL+zqJkHwyqWPhgSNaQAwYSK1CNQudJuj/aHH+n0MCqv6/URvwgdaNj1XUFrOPjrs56+A4
	Vl/qIJ9a5bU7IKZMclJ4FOXZJfAX1htWX5qg4RE/SqmUKyL7fKKETV1GwmD5llhETGq/nWPTk9WfD
	nHn7iAhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGsA-00000006E2d-09Jq;
	Sun, 20 Dec 2026 13:22:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGs8-00000006E1F-0XeV;
	Sun, 20 Dec 2026 13:22:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 474BC40854;
	Sun, 20 Dec 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772963;
	b=iIDtdciEcqjuI5HU9kUnx2mUUEdq+hrBxqd+q4xqWmv9/W3/v3Sd27WXoiuK9DZo6TRd
	 VVl8rh6e66fx6jpk7o5OuGJ8sQ7vYiP5dlTaqyLv7Kq+pPm8lc/a0vvpIOcl14tootHsQ
	 MRPJPI1ep0EkYBVVhDvjOoRXmmIaYu4nIfzllqKSLQ9a79fW9o98Xq2uiWlndPhr3xmNi
	 DRpg2Fn1lbGkk/QwsarZzcBbphI6GHhJtgoYf6LJRDOSSE8mA9Fp7vByvuIKnd5SeSX8f
	 MXXAuWh0ecBlr6JPlIUlEWTKn21iz9Atxn9PnHVyORbE+kYsSfaIZxeDc8wzxQMoDtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772963;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l0RWIIEaylCAH4mvTfj2cEK7ekr5pQ2ouqK/ZIqLPZ8=;
	b=vA3+lmKIUZQ0hm8z7mmvYoYC/Nh26KfxyjSJsLbr17ltvNAjLP+OUbnJ9oS0RObm9Vc8
	 XW30S5PXsmOQBXr/V2bbtQIf3wdTqQFYs9sKEnn+ehAvmZEMQFS3M1nxuwHx3o64Vci+h
	 KE5qXssAOweV4P5RDfk4nYMLyu9S+y1iR+dgZNAhGcJ5hABe8wXQcG01/YYp71aA0Hh+u
	 iHMyrt86EuOkR6vP27tLGfc5xujkPHDt62L8OQiNtCGWtEErV9qnHFrxlVUF+w7I2LRk5
	 leXrQfNIxmvvKMpqIJo5MdKYHgKiWYD1msZ9+7dkcaTMbFap953BULgY2Bvj1a+gD/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0A0A1F000DB;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772963;
	bh=l0RWIIEaylCAH4mvTfj2cEK7ekr5pQ2ouqK/ZIqLPZ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HwLOs0hkobz8I10x2/m3SUZ43WiohMqVrJ7SdgxiO6b9oNoGOco2o0TDqrSp1EPuz
	 tZwnqe87svu8JuvVAJCV1pYl/GR3iH+zmqFRuyybe6rK5lg3fZS8yvROwdOvr378F4
	 hDi1TOoO3oqiFN1+7MablCp+zC0aELqbARSAivtociRHUS8i/h4FwRE3XLrfYaabhV
	 Eo5fG1ZxfmKb+SmOveaxiazWugiT+r1XgZuWA3QkXH015ZNWew48LU8xmUKpdDK6MK
	 AJthALjGs0/z/cF7HxLMdpev8yTXpRGkkYiiSl6skisQNx7XsH5QyytKLLVHeaA82o
	 wwCeRBcuwzx3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D5DB55CC3;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:22:40 +0000
Subject: [PATCH 2/2] dt-bindings: arm: amlogic: meson-gx-ao-secure: Add
 Amlogic SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-sc2-soc-v1-2-0aa7688ec65a@gmail.com>
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
In-Reply-To: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772960; l=1013;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=6LLcoevUI4AiGzex+qG18zrpZbCPWC6asSNfG1F21T8=;
 b=rtLSmNkYJvOSQTJ5h9gCbrBK/5mnBPBJrP5cuA0PZBZPVBQEuqugsPRYJbAUmlO9gYWMNCQBo
 f0w7GI2b9x5ApA3zcQkA/alCV+oBv9f+xSGAVlyomLxVwskWXVuJPpi
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add the amlogic,sc2-ao-secure compatible for the Amlogic SC2 (S905X4)
SoC. Use amlogic,meson-gx-ao-secure as the fallback, as on S4.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml b/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml
index fa7c403c874a..4ae71511c6cd 100644
--- a/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml
@@ -34,6 +34,7 @@ properties:
               - amlogic,a4-ao-secure
               - amlogic,c3-ao-secure
               - amlogic,s4-ao-secure
+              - amlogic,sc2-ao-secure
               - amlogic,s6-ao-secure
               - amlogic,s7-ao-secure
               - amlogic,s7d-ao-secure

-- 
2.43.0




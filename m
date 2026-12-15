Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DF3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pVDeOEMb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0Fz6p+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8JMUEjM3bTtvHPqHWois6O0YaM8eEvFNDx/t1jTEI6I=; b=pVDeOEMb+c8vXCaTN8BR6AMsdk
	S1Wi5TA1EigmzHVPzBGU5llnEVm2dQYWDcP5ruR9CAX1OpFRlsI87ugiTtvo6PUPDV8H3EN7Yb7gw
	arGbv3ULDaWNswWzEoUpHUHVt7gkDk3+w5xKZpxm2DuvJQjum3unPUlubSte4MEZTjOQGDlL6Lwp2
	v2OrxaqXZxIzc0O+Yq+51XUXwrLj50f7nX4291txXp17tyTP4j2yog5hKcS1I2Iq647uGPxThrJCq
	hOjMceAwq1dtWvslEy7DlbuMgcsetYhDk/txVXXUWOiPPoxc4Ns24RD4/bUTIy+GLkk2YEJ3PF+MD
	ECCgnEyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIMG-00000009RjV-2OLV;
	Tue, 15 Dec 2026 02:33:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIM7-00000009Re3-0zZq;
	Tue, 15 Dec 2026 02:33:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99A7F44661;
	Tue, 15 Dec 2026 02:33:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302010;
	b=wXsiC0K7fnL8GqMDhyn7efVI+qcj3TF8dUqTQC2jhjsHkmGKpEMp1No6AfFl6uRyHTIf
	 GlnbR93OqGzNrTg30+G5ECSi/vkjPOD0Utf+6Tv0jIMGQNDF28lZ/sVGp0xwmHua/pUO1
	 bX8iz+Sb2TUCaecKbMgbSfHIjA2oNNfoM6/QH1pYAxtAqy7zzo+r7Ds16GJW1MXWrquJt
	 zdmtMcOP0Do+onyjjLsRMegLzUX/XFYrFUBQkzCvjoZnKys610ZkFvBZyEcITy3xgTCWu
	 dqxisxjbUmTX+DeghwxFlPsTdbLa9ql2CdaOjIh5kRNxkd1mW0DNS0d+NOOl6tcAyQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8JMUEjM3bTtvHPqHWois6O0YaM8eEvFNDx/t1jTEI6I=;
	b=Rh8OlDzseNYVT36jVySmideq7HhYB9Qc0f9KczxaFUOTl/WHz59sWK3fu4YmFIv0/k+W
	 34Q8gEe3O3BL2odYDm/oQefEBO50Rbrwu5eNL9MFtlomxCxGqI9z5/eY8GrPE3baCIyPD
	 nC4UcqgJkUcdZT0Y2V4avdCNVCtx0EUZAAqKeEyQ6mP8ZR14tkKm/onmKp2Uxzk7D5128
	 mlQOYS+GjwCKM/6e8+xjC7khZefJGBi4nfc8KkF0m+QjrIFD9ccMweScdNQfHiD4WBtGZ
	 ySANFIhWMG/TRJSIvNmZRUSTK+flL7WJSD26wHxT9ZGyK2+LKR+T/BOI1Xuw+ET2+Cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFB851F01566;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302010;
	bh=8JMUEjM3bTtvHPqHWois6O0YaM8eEvFNDx/t1jTEI6I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S0Fz6p+956nMLH5lvY6xQIJc+QmJpiD0MX+J0VB5yVbsat5kvdIzVY0PsrRfgLN0N
	 mpzVQDi1vh++Q/BwBEvzlCWHAEGZ1zi8eGZszTOW5porkShJBRadZcH9cbAdlWJyWf
	 vUPezbr0KbRXLSbiSenQi2/nc1LasDj2fDuRDZ7XyjORUd305Ge1hAFhvxfhk4/D5b
	 +z4feZzyq7o3YUuh0WW7LKM9Mhyn1iaEWlrLTJEvNjEivxOuUnX7JIjZYOhzYlCPaH
	 DCBHsBs7mKmY2mxCb3chjGIIDzVyYD+QjTuq+s65IkIRwPW/3lF9ZqHjppfB8pw33m
	 onF0Stqr4DP8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7737353F14;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Tue, 15 Dec 2026 02:33:23 +0000
Subject: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
In-Reply-To: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302006; l=1218;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=vqarCNHOHLCJAxY0KzZdYR+Uhs3hX/E1ji8640NdEI4=;
 b=pchp5GomuyFCZMud4IE8wBy5qXYkSNOTNAMUhdI4n1+gIERnNeLf3hLmAVdNTzuwQoxvcqkVF
 h8N0Tcw6LmBCYVhRjZaApzz3N6RY1efU06/30iEAOUcqL4DD1kcxTol
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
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
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
thermal binding.

C3 follows the same thermal data access method as T7, allowing it to reuse
the existing driver implementation without additional driver changes.

Co-developed-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index e72cb39ac635..d125e92742a0 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -21,6 +21,10 @@ properties:
               - amlogic,g12a-cpu-thermal
               - amlogic,g12a-ddr-thermal
           - const: amlogic,g12a-thermal
+      - items:
+          - enum:
+              - amlogic,c3-cpu-thermal
+          - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
           - amlogic,t7-thermal

-- 
2.52.0




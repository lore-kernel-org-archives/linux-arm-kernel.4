Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630B9606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 18:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+ciWlR5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LADCcSW/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iUhuxoNwq1ObQ8ir3thbZMB4/VIrGIgGYNqDwDmG5po=; b=O+ciWlR5/wGU9jqD222SaRzsc+
	pmRpTuOcXNSxF577FR/Eau3hAfRk+eXeDYBAnKvdQBUnTlgZTyoik8FCP60Sh9wj2odNM/skhX7SR
	9wYK89MBg+spwKLdmNw1TRuk5/vQaBN+7GYCU0ELqv0QDLQUX8zH/NfGH8GZkQdOD4+YQlreSkW8I
	V8odazg0dlDsZsQTprCoIhG/hoqHxrFBOfQP+LPjZhSWjVelnH39DRPacRLg402UFdbZwXG8c0qI9
	2E3FrakNOMwXMOZnV5sO4E67/pnmM8DTzBxsjT2m+SmotWCrc4gtTH97jMePB/WI3lxAgN8PmQQJJ
	lVjzRwhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZunh-00000002n9D-04yq;
	Sat, 05 Dec 2026 18:48:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZunc-00000002n7z-08i0;
	Sat, 05 Dec 2026 18:47:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C3F7618D0;
	Sat,  5 Dec 2026 18:47:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796496474;
	b=ibKFhNssb9Vwi1kiDsILL7ll1uNom2ekqIiU45rRVWQT6QGKyf67WlbuBkK78OBmOXwv
	 hUuSexDh8Cz67pmdmXgZ3yRiHByV1FfYLPdYuJeuXqPZ+mILOuh++qqNFTKnCeXht7wqi
	 Kmq6zG1enxFAMM6vAjOStZOCVxKCEGV5kHAqNpXy4oBMRlTDESMXQFVRPmS5siz0cXV/G
	 Vqxc94Bqqn2F0DJSlDb6p9kkK6OKts6WAyDBVja+OhACZX+aoyaixaF3KoaF79yg7kzin
	 PqQRnDTUZTiHbkIf8u+BS2yqh2XJgjqPhQao8wtEbpc4A0Pm4taTV9NaBN87uPgXqRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796496474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iUhuxoNwq1ObQ8ir3thbZMB4/VIrGIgGYNqDwDmG5po=;
	b=m2DxTlmypmrZy5tkqS97CjfytQVaYOD5xpiLMxNvUf+xwAD3w95dbtixdJflt2hj6XgY
	 zzaqb+FqLMETnkCezQ4N8+u/TJ1M5jynE8daektMCEyTr9GUcfxqRPW93yCxQj0hf+c59
	 lJs+EhUg9VUT8bYBpRK8HvgGTZ8UJ931GClJEpWZgIvyj1fiIj1CPoxoi9vmRavn68aly
	 Cgqlej5tGVbvcbyMf731iQi4L03aYMoe3hSTGbVYXiuj+YQtp+ELSiPbj4Ree6vEtMQJY
	 9dZbBRR0jBhAYYU760uDwEJNS3WENTbSSaQSdZhHjuKuHTfZhSySAL0f3hHNpus2pvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06EA91F00A07;
	Sat,  5 Dec 2026 18:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496474;
	bh=iUhuxoNwq1ObQ8ir3thbZMB4/VIrGIgGYNqDwDmG5po=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LADCcSW/mC0TEkEVkG4DXkN5/4AzQ5IuaR2Is3dxWXrh6AhtoMqWhID6vtEGIOXTa
	 uOSS7KDhFTmonqZBuSc40BImUe14fArO65112RI1b3yL7eXjhqsdRyX8MdfX3EaTxW
	 RBxsQwbrz25u8C+rDHSX/CMdbHEvFBI+K4d9ZsuVzH+pmsYKVtg38lLVRaXk/FUFHH
	 dNl4tnI1mrVHXF4Al2/tTdQTcR0PWNRXKsIjG8ZKLDMoqNpk/OW38Ed67j71w39MGa
	 1qqZqQW605bkmhgWDRAJ1qWHyE3/ZOsT8xx6PmuNmLxG+z2hfqWRGh75fA0eHFA0vb
	 /xllHnPasXggQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8826850449;
	Sat,  5 Dec 2026 18:47:53 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 05 Dec 2026 19:47:45 +0100
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Mekotronics
 R58X-Pro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rk3588-mekotronics-r58x-pro-v3-2-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=907; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=2G78J0UgfXoTrXCAbZ5jv/J7JIo2b+DqfUU1E8WzZBA=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFFxX2GSN23ByAI3fbB0UWsIW4oawG8pqXDg2N
 zXhx3TZ90SJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxRcVwAKCRA7Xj/jnsft
 6SzeCACtT0bX9tJWVE/gv7ALO6R5zntW4dHORWEbLqZKgvlQniwVGQLGoLPi2ogJtupMGKMucXr
 MHF7eCdApFu9Ol3E7gV3Xe9ojsT2StIjnAaggsgD6gNNk12q7DK/bddzXzKLUXvlY8CfqohqF8y
 fI4yEyS4/Hifby6hZOhnL+uV+f+ZqU50xW+8FwxYcBLYOzVa5JNg4keop5RqsWiGICneMU4oqO+
 sVrbauZr1mUPNr8Oaerf3yjE2bkPl7FvLhEh1yNUxdX15HPXcelauxu+6aH2DptnPivBnTuXeEv
 f518/LTvC9Wqyd0bL0nRhQ4YJLA/8WcfjDGNXgFcPxvy5BgW
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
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
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Add the compatible for the Mekotronics R58X-Pro, an industrial mini PC
based on the Rockchip RK3588 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cf..e8817cebdba9 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -864,6 +864,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Mekotronics R58X-Pro
+        items:
+          - const: mekotronics,r58x-pro
+          - const: rockchip,rk3588
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

-- 
2.47.3




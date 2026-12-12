Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA67606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vvUfD0TO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Awgm801H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v69o8kgVBQ6yo/HH5lhFE2I3YFGc7fizI2/c1h0v7tA=; b=vvUfD0TOcdZ2q20vq/MzsVd8fr
	I8GxzR5Yfp4cp4APC714+UwohEBBTWp+Q9cRc6uLQj9PD2omq/nszBhQHLKUKHTLUAE9WOo/8C7Bu
	eriAo/q+xVT/w+HSg9pxyB3vi6wErAfDiIbnki5uZh+lj6ZON7me2+fM57Ob/Vj87URnKkY21cktS
	56YucFqpxb9o0JPHkN+T0JzkTNbyN4MlIcPMHHawq5by62P0lwtNxrjkLJVUJbungx8HFLhw7d2qh
	5TQ5HX0fTdaKUe+9OeMVIXwOmC8frYzEeM/Wi/s8olmBMSRcaQK/BLro3bbI50SAW2+EUHa7G5b/c
	TI2GQKdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIL1-00000002g3B-3rQI;
	Sat, 12 Dec 2026 08:20:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKg-00000002foV-2p1F;
	Sat, 12 Dec 2026 08:19:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E7A044FCF;
	Sat, 12 Dec 2026 08:19:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063594;
	b=zq0dAXaCi7PbOZlLHhcVSsSc9uVEtQ/y9URTu1fpH9W6J2g7w0BInbkDlCqD42X1nbeQ
	 tiHSi2kCCbznt8KsNxj7pZlP5JGnOTP/r5mqoimyIkFxCEe8VNBxdG6TThWJntHB1pkhq
	 eb7A04XuksZoqTlbDUJx6ER9t8HnjtL+AdWDS9M9rVBv+nAAfEtaQ1YmGIgBcOOJQJvXJ
	 LyQRjjEt4q1mEawkW7ygfwAbMk8E/r6s8GhXrGgxezhRhvKcVJvPaBx1aDrEh9WCM4Mrd
	 YTVbXEkMb8DeJHOJYpCLHSEiKAFINSNyiJVaqCPWIsbS2orncaEsSlcUv3znTOdMnHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v69o8kgVBQ6yo/HH5lhFE2I3YFGc7fizI2/c1h0v7tA=;
	b=2i22FKyeK3SvaFxNyiLvSCLO2MenWuGEhak7T/7Vz1648unvZOkfXtbVKURNBb3V8b7Z
	 sLL5q77cBNdM8khY2efFAX+fevMNvr4lK41QlkVjNEJ8rtUQA9+jbH85htpxzfmWJGTTP
	 gA0Wj5sG4EFQfEM1H5WUzK7kieoMWGGfyrdRzfo+zJehxOEQXz6/9cLV3KQpPSNL+QceP
	 yi+Ij1J1LygFsW8ZEIZIU2YaqGS66iezGmUOs99EM7yLu0HPj2di+pU9H1h0UF3dvz8uC
	 Q1rA9X0VpfsBea1gPjtEYQhaAvr/pKFQeybfrdxpB2GSkRjAcf3rgYGcKs6Bp39TZFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A9731F00936;
	Sat, 12 Dec 2026 08:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063594;
	bh=v69o8kgVBQ6yo/HH5lhFE2I3YFGc7fizI2/c1h0v7tA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Awgm801HBPxztWjPHl3PQ2jf/+RiymP2SKDTSs6J8/unpL4IkHsNjTUxaD8uTTm10
	 RgIcsy+eSTBs3GQnhcuymVguZxpmnwRsjm/mxRXLYWZrcRCOwyfvqIrwlETLm/aX+Y
	 nnz2zwBp3DTktKxGwHc+wVJn56C2BRzC1ycP8GlEyAn8CO1xDBpOqwNhKuctXNIyW+
	 ySL1E8OP4a+bTk0GrdtyQMpAjZLD9e7vkqXkCuBUQInpUAqrZkJtphu18Bmt0wpTPH
	 gsKpvC8KqSJv40rwcA0QJ3HZ+aaixJBxmRcjmd/EQRpeh7XezaR37aEHRQin/2Gd2y
	 Koj5v3Lp0Gwyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6085A52D53;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:55 +0300
Subject: [PATCH v5 7/7] MAINTAINERS: Add CS7542 PCIe support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-cs7542-pcie-v5-7-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=1020;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=mZ7bho7la+q4LtYkXWIM34zUr5L9AAyTLYRonyayyhs=;
 b=Vkf8eE/bPVgVTj14fUQ4nWFf2IkRT2bWysaoz2ZjXXUXL6lpGfjE3dKw9/VkzA5Zgteqywoky
 nzZwqzC6rxBBR7YkAQMSXjQVoAp8dI/F5Yw2Qr/ak+xyQ334RxKVXwD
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the CS7542 PCIe controller and SerDes drivers and their bindings.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..a1e15ec97979 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,16 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 PCIE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-pci@vger.kernel.org
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
+F:	Documentation/devicetree/bindings/phy/cortina,cs7542-serdes.yaml
+F:	drivers/pci/controller/dwc/pcie-cs7542.c
+F:	drivers/phy/phy-cs7542-pcie.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0




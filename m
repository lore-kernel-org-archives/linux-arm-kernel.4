Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDBF606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bgIcWVWR;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=jhkEoHlM;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QDG6ZOwi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:References:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SutYobSCtq46d5K8EkV4HBLhUepdj8gO/YtdLfTgqfM=; b=bgIcWVWRGhvvtb
	crSrlFEOShXh6lz+DObOoBfMXjeXHaZ/rCM37gcZUTo/U5KwNElrOuuUvUgQBoSR3nmNbaRPHU2sN
	6TqFaqnFMrjIDLuJOgcLddX37iMisxIUvCrMFMOtFQaSLnkHIoJETPkM9D2AQJr1jRmdV8UnPloC/
	bt9yBznMCS8XvJg1Dyvtgku0AiYdwz7TjP6XcWQuzvGs3kuF/4hNfVpAkXY0UEiy3GlVDOfAkGpVU
	Rt6nR6247LCC5eGeEcXVi9ZXNTOIecpiU78cmKZ7ia2179ysD7b4dVaRs+CTGUQ4PDXbfaq5YbZcA
	r/FxmkaWWcmylQ3YA3Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdklx-0000000D17j-2LoQ;
	Wed, 16 Dec 2026 08:54:05 +0000
Received: from a11-163.smtp-out.amazonses.com ([54.240.11.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdklv-0000000D174-2XUq;
	Wed, 16 Dec 2026 08:54:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797411241;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=G/Sn3B+NPaUiQZeXzYx/N9kma32dwQPV/xwJuxU9ugc=;
	b=jhkEoHlMGvFp1slXO5+s692EhMLo7KLyf/jRNxTdqMQZtJGE4U8AdL627dogISjo
	o9VWtzpf75BeNbdfucfRNhvaISVjH7YaQCBXGMVr/pQDNbh+dPs8fxY2uhF3aL34nw9
	nSlQEkPCAQJ/Q0CEAT/P/OI6vAC7QGx0OdXnelOQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797411241;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=G/Sn3B+NPaUiQZeXzYx/N9kma32dwQPV/xwJuxU9ugc=;
	b=QDG6ZOwifx40GeA0QEB51cNjdsggGO0FJ/+AKQOrZ5y96ukBHw1Ig60DPtcIklg0
	TWfl1uL0ldY40Y/NUAZTJUlqyLvAWMMAVy5wweVTOFXfIY8FC6N1sam0epD48wJyRVp
	3tzsEisNrkjOdm9iAuzIuW6f3dN/UUaizY6s4R+Q=
In-Reply-To: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
References: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a27e0efdd3-0af7a4ce-fcf9-4c1d-b38b-863add0dfdd3-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 08:54:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.11.163
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005403_730670_70EBB2D1 
X-CRM114-Status: UNSURE (   4.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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

Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Signed-off-by: Arthur Saylor <me@asailor.org>
---
diff --git =
a/Documentation/devicetree/bindings/vendor-prefixes.yaml =
b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06..de58f84 100644
--- a/Documentation/devicetree/bindings/vendo=
r-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.=
yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Nippon =
Ceramic Co., Ltd.
   "^nintendo,.*":
     description: Nintendo
+  "^nlnet,.*":
+    description: NLnet
   "^nlt,.*":
     description: NLT Technologies, Ltd.
   "^nokia,.*":


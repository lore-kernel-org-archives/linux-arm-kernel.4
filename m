Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F7360A2622
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PB+P+Z1U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqspWwTl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YqfpwDv3huZwBFSt9yEfTrLSXVrTSUBDyUWIdBGl0Xk=; b=PB+P+Z1Ux2/eSOSwK7JYYhyklp
	BOCOfjTmMbfR0i7yNvtb4iOgT/Uzl6EwvvZUuLHDwD3wQ7/jHm8jmoGskf7o/I9sJNdG6HpT18taO
	SPuV7xWPEPzmqWCkhMGuv+0mrqDsNX229vc5ovUhRO9JUe87Q/rtASoaUToP8CsemJCL65gSpz9My
	FY9rwyyA19yaCN+vyX910BOTE6Aq6hnYNuPF+ud468YL55bjp0iHfGUf7GT8KqM4UNqGqIc80RQ+R
	6K8NhCIhVEX9gnk3jJSks7u2CN54ofuccnmPj+NpfVg1z0GpfwOZ0FWe9BkWa3LG3lxLbO0Mp5gCp
	56Eo+R6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGG-00000006DnU-2e6n;
	Mon, 14 Dec 2026 05:06:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyG9-00000006DlK-2iRr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:06:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2C0260CFD;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224760;
	b=BJNe44NtdcgZVntVaKGJmr2VyF1eNQI7JYicWpFi69mIEK/llhSFg8XCHwGf+I1kVXTJ
	 RTmi2+qxO+QUEVOo0sq3xGZ4SauMu/0xdg54l3t7qAWXmr9PcY3eiLGxv4xBW7hD/0xO9
	 LJ57JkuEOCOucbplvGSNwLonZXeQ3kaOYlCcuCtVphVL/fNMPqAepJMKabpDZs9pKvf2a
	 QjvQdIDEIm4CrGJdOyb0j7rfM6B/UFLqosDIWU4hUn5gaiGK7X8xdNDsk41f910s0/oN6
	 PXdmX+JT9TE1Qp3sYx9cfw8u6JPd2mkotYE5GhGYplWRX5jJeFrM2wG+4NEFxpoJJxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YqfpwDv3huZwBFSt9yEfTrLSXVrTSUBDyUWIdBGl0Xk=;
	b=OF8DlBf6jgu/i/kJ3SbJjHSiDodas/JTU3uCMJJPWdsRmj/iqb7ozZC7aepNcLgFPO2f
	 K2/787ZOPLYpM6+QluEZ6HhgL/ngkqSdIF345FqRlM18eVuDQI1/xo+ivR5uCwJNXt8qA
	 Hl4FIt2GeCYV3bJUC4Gb0lTr+EzfUpccko50c22FXis+S4+Rqqr/30RhrDj0LPv1Xokq2
	 H7S57Gskk9MFNual7bPWHrW2AEff6e1qBtXRaDJgt19fMlvfjP/XStjNmVfIKHJYCk/RE
	 DW0X8Qwa7z+f5dh3vO17nB+wS+rxb6YE6mZYcad1SThiKu93n+zbfGtWoSuhzJFO1FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE4701F01565;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224760;
	bh=YqfpwDv3huZwBFSt9yEfTrLSXVrTSUBDyUWIdBGl0Xk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kqspWwTl+PSkTnI5hPqQeY+DZORUUEiDSDtbFfwgRCw+HboDupX2Cs0SaUD8oQeUA
	 gCj/ySrvcE5CUPgsTRea6zw3D6kKM4uSUfhXvyjBqOA5Cfj2W3c5XYrL85VM3AyiRM
	 s/sQvWwv/yTEyDCsc5MsqIooIkg0vTguePJmODoXb+Cyuo2+oEJB1lx1yq0SFezGQW
	 61etlgJcywwWf9/syeiDoEfXRBvcVkSnFb4QcBl/6ZhTBup6ObVFzV6EuOchLH1Ys3
	 CqiHaff8aJULfL0dE6CpQtJJ6c8VrnqpNiNxTjvYmsCdXztB2lG19McnzEDDQRisu5
	 lgNL9QS2iOEtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54C0E5393E;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:05:56 +0300
Subject: [PATCH v11 01/10] dt-bindings: vendor-prefixes: Add Securifi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-cs75xx-v11-1-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=950;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=jw6q4OM2XfJS8C205cHhttrp6TraYJZK3GAqBQ2u+1Y=;
 b=3Yg6AGWvA7mzm92MRdiNGUwD61lzafi/hVMubz5UuokWU3pSvjnqI0mdtLfBQnwXqdbal85Ae
 +t8wRLQlNWDBA39HLvA7+BGGfTfaCzjsFgcTjyt822pjpRBkh5BNDoY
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

Securifi Ltd. makes the Almond series of touchscreen Wi-Fi routers.
Add a vendor prefix for it.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..f1f764ddb741 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1499,6 +1499,8 @@ patternProperties:
     description: SDMC Technology Co., Ltd
   "^seagate,.*":
     description: Seagate Technology PLC
+  "^securifi,.*":
+    description: Securifi Ltd.
   "^seeed,.*":
     description: Seeed Technology Co., Ltd
   "^seirobotics,.*":

-- 
2.53.0




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46B0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmNzUbIw;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=i//eX968;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=C8Vg2S3M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cbGtKJgMYGH63bn7wv5BTQigI6bfJ+SlSHLNGso0jHY=; b=lmNzUbIwy7wTTY
	d4fYByV4jojyGbH02PZCjceRaF+1ypP41WQbn1w1W95iCFZkTyZXrabfzhcUfl2Qbwj5KqWew3MmM
	YWzlFsn1nEuVcjFliFcgt0nFZSUjigxojO1HhDNt5Rh/JUGRWTZcOA1bbE3zg18o056jH5Nbg9cUm
	tE8Dw0P1W+GDn21jfaKax633hpRAjOb9rQv5AQxWL+3vFwzxo4Yyn9KrmW/u9H1bTZ/yf3trW01zP
	ojJagPz+CzpYXRN/VOOt4sLcsuKtyLDtmr6F6F9Bp+K4qxlwTJ+iRBVTAOI6eg/nINzKQKN2wqcgL
	1hX+ai9of3az5J+PcerQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmTy-0000000C0tV-035c;
	Wed, 02 Dec 2026 15:42:58 +0000
Received: from fout-a1-smtp.messagingengine.com ([103.168.172.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmTu-0000000C0sV-3NOA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:42:56 +0000
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 9BADCEC0C59
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 10:42:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 10:42:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796226173; x=1796312573; bh=cbGtKJgMYGH63bn7wv5BTQigI6bfJ+Sl
	SHLNGso0jHY=; b=i//eX968k8yKb9RD82PypXEQwl2yXjI0+Y8gQBAlykrCmTaU
	zhvcbe0EEDsjZEf+FtSSiSDOH5CCgYDGYOwY42fRlI6Aqy0H13w1A8pTh+TqvbvH
	zBs9tTw/J6yldJ1PUIb+QJQz412W8w9ef/+nbwr4hTYQ85/LIrO8iIIH3uY0t0J9
	nvK4mjWaalpKi+DUZW04PTAXnQN+ggPqB9zC3sEVoVkGdGaQTrifApNeJRuVMxBj
	m1/kw/iMY+3qJjQp5FC5SRbqtrQrq4aP2EA183yJXUrcqXOdFp7ChThOY0xq8/ro
	wWVgZ6iXpA7+GEs5iXExqj9Bpgp7Do/hMmDU3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796226173; x=
	1796312573; bh=cbGtKJgMYGH63bn7wv5BTQigI6bfJ+SlSHLNGso0jHY=; b=C
	8Vg2S3MmPiNz/D5jDhTEFrZ6YIvF7dv8zuRRhHl8dLgJ0TMuz9/L8FLMv2EBKXNQ
	zeO+KWMeC+TtjcnGuoXKyr8GUBjIFuaOO9d0ELCs+0TJFRPS1cAJ5ubeb2Y2owCc
	Yo6H6WRkPBmYl49UHmfWqhdiXbjaE7snAKmm4vOIGENkPtNSKpUEB+zumPTnZbGH
	Z+uCaxwOGo/HgkukuDQajHh3rQvPYbg5UP/O/2+X6gQO0tDAWLsKxDmyeR5Ig1qf
	CL+4TwPMzBSv89wrvrXGqwxGwHzdAB1eJrju2+WaNQk5SUfo839/6GMIYcLEIIM9
	5q14HP+JAI5uySVRmTlkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226173; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:C1N8xF3gFaQXzCkDSFk4MuFwNDetg8E/70m5aCBJ8G0Kikr
	Qzn6B7Q1r344A78byVjVbM//HuuEPz/sgBqO5wMCEuxGlQ7u58r+fdQjw8bhIiq9
	PzfA18wXWsqRZOWSIx6aLzc8NJPalZvLU52IXdlIwkHE4s8F49gAY7CqXjt2vF03
	WOibP66VwwMwJYOM5RN9vxgok+3mb9LiGuQnaw8EdWV5IOan73I/OaPpaimHMo5G
	zHRg8YIA2h9Fzi8uNjgZJz4vpetGU/lA7r9dHyaQvI30HjGmjnrJWJFXmtffL93O
	SHcTZs8Eg5I79FXrp9jK88UontApPStet5W88ug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WM5/W955KHE0UD33PLm6ZeEaUT3B9t3fYVKrmQAA/PI=:cxl6trKqP4ri9aKRWZZqKuTt0ZH2a8ZRWEddlOMUqHY=;
X-ME-Sender: <xms:fTwQa5CGcwqHrVtyhfT7AQdg22UQa61senKEsETyxDRTErZzSPVyjQ>
    <xme:fTwQa9gi2AM45G3u1hmbDjlUetZBScuFmoK9UaWdCUqzzgP9jLNWPqSbEkzdJjF7f
    mmTKRyP3KedcO4wQ9bXnK-rLgfCwZN5k-CYb1O79nkRvM7CJktMe9KC>
X-ME-Received: <xmr:fTwQa_ZONdWVHdjR1JMrXmWZV79MPtCw0Yp1mL1jclDI1KxJrDwm6Zwpb3KZO5M>
X-ME-Proxy-Cause: dmFkZTEk69G+5XqkYXqSPLeUqksi14Zsx8RXYlA/uR3Hd0cOtq76ZCP3KCFjl3jPtHbDhk
    iq1qyRrNAR38UR05N2uvaA3tt3IcArNuaZT1J1us1cPtv5XfY7AbQjwgeTWF6igEt7Sgp8
    Uk8SWUGBjvRNx34bZd+DRo9Mnu4xZ5MUNEb1bJRh3HqRcKBJwB99AOvQRauMk3j6pLk+bf
    RSgQJl7RSJ48KVSyBBG5xf+Q2NfvYO0L5g4tu7V3AuASoxC9Sy0C2xkocWpqGU3cCGSJ7H
    gvKNFBZPFeHomitq/ZSNUzvsK/caIctIULn/8zZEMyZlMj+/VX0VvWxuLQTFgu3nbm/mKx
    M8JyunNF/TAd3aOjmGFqK2Ca1BG5fDmx2BtjfuOCg7hZBWMNtt3ucBLOK4issie24YQVb+
    RyGMXPfQtdvLv2H68PzOZDthQaKG9B9A5XpNubinkNVYSvauwUhvtqqCM2uxsAwPsVVLuc
    NT3K/GkFBxyB4VM30MqQnVh4E9rnEEvUL7gjdP0zxI0sSSHenn4LqyW6GPlH4aO2Lquu2l
    SEUxadTQxp4SWmaS9S9OApBWNe7yVmgbINyCalq3g0SEMQ/ImUzfju8jyReX3LbHyS1qpf
    IMNMkl3YTxD0qOokV+L3Obph7agveh8ckk2ZuwOJoxg7qX3Vn6samLQYrP9Q
X-ME-Proxy: <xmx:fTwQa2mz3Y0QigmeIiItuXmYna8jp7_ZRQ0k6eLMloOS7tlbCBgvUw>
    <xmx:fTwQa9h73JLNmI7-1WB4HEbhNb4UjCyfV4OVPn95-PifTokA1TGYKA>
    <xmx:fTwQawRRvXzt9rO2rzCmDS1TyMleEKKfmtL1AYUXLJk-ZmG1KuCaxQ>
    <xmx:fTwQa2ZaY1IOzOKXmflLksLkRDK6ig_WuGQlj_bfz0HAoxF1qEDmUA>
    <xmx:fTwQazluP7qXBSlLTLNLu_aIlDY1kyb8BL2qO57DxqpcazTlZQl5ItZG>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:42:45 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Wed, 02 Dec 2026 12:42:18 -0300
Subject: [PATCH 1/4] dt-bindings: arm: ti: Add Aquila AM69 with Lotus board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-am69-aquila-v1-1-b0cc598db8e1@toradex.com>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=1063;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=hy+BZki5g2SIvz+PQ8K5MHj0Nzdo2Dk9SCHy5rdpksg=;
 b=VBR0UPenPa70cPGPIsR9nCceFg2+iQnsjivvul+iOIWzv0uxoMLNLQ2+D0AhuKp10jfHlmsro
 SxsY/4aaLwGDxLu8gUcmFhIiw91aB58SrrmCYp6Y1cydHepMKyFOnG7
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_074254_934477_1CE1A293 
X-CRM114-Status: UNSURE (   8.30  )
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

From: Matheus Barbosa <matheus.barbosa@toradex.com>

Add the Lotus Carrier Board mated with the Toradex Aquila AM69.

Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
Link: https://www.toradex.com/products/carrier-board/lotus
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..99894be6e9f8 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -187,6 +187,7 @@ properties:
           - enum:
               - toradex,aquila-am69-clover   # Aquila AM69 Module on Clover Board
               - toradex,aquila-am69-dev      # Aquila AM69 Module on Aquila Development Board
+              - toradex,aquila-am69-lotus    # Aquila AM69 Module on Lotus Board
           - const: toradex,aquila-am69       # Aquila AM69 Module
           - const: ti,j784s4
 

-- 
2.53.0



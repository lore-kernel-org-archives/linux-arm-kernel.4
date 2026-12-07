Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12087606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+i70xP8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twWjBkui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=; b=P+i70xP8TAqdLv
	1im7+WZIlgk9ukerGgZpgZhO8bCWrDqOAUVlmX1roAIoa0rW5xJcEM7/TSGCgQnM/MeuizVLMv+LL
	PN5/+1fnoJI7oRyC/qC2r1f/NOnftgCxW/pvoPTCcIlSv9A75lyTeZ56NHi6QH2WAFnZ7nDrOoMn9
	hIeCWSNpvcsMOD4nXO4LNFr1sPEPCr+mT9ceDOe/nV2xzLA0+oYIW0fIUD4Eu2qqhAMy5q0yoC2G7
	r/NEayOv+IxUc9sHebQ893RIM5sVj4KBbfXb0dPNgAwZvFnWdXEfqCsR6bDQlx3vpWaat6L4LpoKs
	fgyBjiW3Tdb7cMhiGfSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXY3-00000005XrR-2Ty5;
	Mon, 07 Dec 2026 12:10:27 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXY1-00000005Xqb-0ed2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:10:26 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38699cf08dfso4975987eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645424; x=1797250224; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=twWjBkuiKGSF8gI92l5aroFZFuh9GCk3wAXxlsogJOQbw+nohEw9HSnwUBlBAEXna0
         v/iRM1vp5ktHW7k8fQUIep7/o6iRC0zr5JBfVGiNIq0Gps+iQ37CkspqTSddyURVubz0
         Ohnul+tPNzCSAMfwPLhMGay5kVphynmNfO+VpfHyIi5lYN+iQB8uhQlwXTkBohJZ7xjk
         eY+w0ETHLSC1nLOAZaF4KqbeQTp2cfjA5j5PaFN3pNk5pICCXfEuQKdPLdmmNn7TQtXx
         EgQGGj62U068DA3pkXROHhdek5dCG/5oHQjIeUj0tYI1YG41QW1Ev3sAowwVeSKB25AZ
         jTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645424; x=1797250224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=inPACX0VQDqlK6749B2JJOIqEIfhIwdqDyhGwiKQUw0WVP581QrexaQ8j8PJ+FHgAA
         YP1JNpjhg/bp1yc4m0HIKAT2OBlkaitEqC8BWPdRcw0/M4dZZ+WGfw9nmmMlD4ugeRkw
         HAKp1UocvJRdlr9dNwTA0WGhzhuF3rI/05Fo5rwr7pXEGLUr5vHiMq27LUpcw7AesAtq
         g95Iy5GuOv8TWmKUsX1dAI9XAJXaZph/l8CZzYpRFp8SdG3a/w+7GivnJRxguEZoUHr5
         dzOa7N0NhrVI46wzOyacbSCfLao89j+6OGf6o6AaUw9U62sW1z1LNGCWyNE/LHYkbouA
         jB4Q==
X-Forwarded-Encrypted: i=1; AL+hErGSp04U/7xJRS8TLBIMzZ1YcHQd3gavy+uXNI1swsVwfwoMYe92MZImTj9YGUDFtgK2mSEl/Pb7Y8DRlSkDQ+7e@lists.infradead.org
X-Gm-Message-State: AB4q+uFYWDgN5f7GvOAqD9+/8T9VJocVzqmjA0Z3UCIH0WaBpTJ20yxs
	QolywS5ps9m+49pw+LCRfbzqPuoTLG1diYMOrtcSzrZc4v0kMCsW2r8+
X-Gm-Gg: AZFdTZceF9g05f3uEdQG7REXvxNCQiEOUyWg+oOLAE/3K3l/0Oun8F8mcdtf/LdBHZp
	YFGFubRd2Ge3wc+eYc6mz14eh1pg/G2dGRs1OyUPzKwPvHw0y4SLiF05pcKXF2kgitEsJbF8lHp
	gkFKY0J5U1+8E68tC5otq+Wobvz48UXqRnG3aC5quMFxKGS34cS2FcUGbX0283iDw5SVjI3iB/P
	V3yKzzqW0m46MYK+plpcf9BZYgUdZY5LJtQ/KQ71yX680sOEe7hVsfnNyw+xGXvmnc9rclJVsQ1
	tIppJIK27TwYxJnjfAnXBcjvOVPfwOXWLkJfpxKYAmPgKcp6fqjXYYR+jGwulL9OOb0xZzpDOa+
	VJo/TYv8APSymmiBLbsm1Ar7egHMFLsYstDiUjfBosS5Kwo2+yML8/5nLDK8kCSFZgyu0Bb3TLg
	OE1X2yVPO3BXDjNKW967PWwu+Ug2TqruCVI03rATJrdQXDcNSsjd+hQkc2cEaj5ohCHS6MtNfNT
	VL9lWcTzFKyF4/4US/saGrD3jhZSeOd6MDZy5c+8XlvtPxcYR7uo4qsUkboWOcVhLyClgVUBvRr
	uFegrcMERsU=
X-Received: by 2002:a05:693c:8959:20b0:386:a193:7eeb with SMTP id 5a478bee46e88-3875217eccamr8834685eec.30.1796645423531;
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Mon,  7 Dec 2026 22:09:53 +1000
Message-ID: <20261207120955.88611-2-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041025_202958_DE3DC1F2 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Pawlik <pawlik.dan@gmail.com>

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. Allow an optional shared DMA
pool, after the firmware region or after the WLAN regions, so coherent
buffers shared with the NPU can be kept inside that window. The
firmware region stays first for existing users.

The original version of this patch was written with Codex; it was
rebased onto net-next and its commit message rewritten with Claude
(Anthropic).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: allow the dma region without the optional ba region in the
 WLAN layout]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b4..85d1b2b58d 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -42,22 +42,35 @@ properties:
       - description: wlan irq line5
 
   memory-region:
-    items:
-      - description: NPU firmware binary region
-      - description: NPU wlan offload RX buffers region
-      - description: NPU wlan offload TX buffers region
-      - description: NPU wlan offload TX packet identifiers region
-      - description: NPU wlan Block Ack buffers region
-    minItems: 1
+    oneOf:
+      - items:
+          - description: NPU firmware binary region
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 1
+      - items:
+          - description: NPU firmware binary region
+          - description: NPU wlan offload RX buffers region
+          - description: NPU wlan offload TX buffers region
+          - description: NPU wlan offload TX packet identifiers region
+          - description: NPU wlan Block Ack buffers region or coherent DMA
+              pool for buffers shared with the NPU
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 4
 
   memory-region-names:
-    items:
-      - const: firmware
-      - const: pkt
-      - const: tx-pkt
-      - const: tx-bufid
-      - const: ba
-    minItems: 1
+    oneOf:
+      - items:
+          - const: firmware
+          - const: dma
+        minItems: 1
+      - items:
+          - const: firmware
+          - const: pkt
+          - const: tx-pkt
+          - const: tx-bufid
+          - enum: [ ba, dma ]
+          - const: dma
+        minItems: 4
 
   firmware-name:
     items:
-- 
2.53.0



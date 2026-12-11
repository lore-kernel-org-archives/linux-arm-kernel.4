Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5D6606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k17K178V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReM/osGf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=; b=k17K178VlWW9MK
	UisG/wb/Br4H4k6+jNOOAP85D4tVmy6HGrSstWkN5CtqEMvdJiY7Q2GHyqSQUmjWyuGnSbfbblXiA
	vPGsV2pQHgIOMihV8uYQh6etRnuqv/8xs8+XCf2sFFeQXv9hLKiXCKr6AAajWBHo4n25+OxeVhbtd
	3U3rJInzkoaS9BlHnQTs3leQ7pY4QwQrPskb4JN+TlnB98/RQN0pKgfigtnc1heLKf8cF4oiz9sVU
	nI4ZS0RLIXxN5szDQjYprgN+pTHsbieewFD1fPzhsXRmg56rUpCPOx3m3nRFaL+mg9dwCuzs6pdkr
	8h0E3s6wO9GypTL5t1Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxtc-00000000Qkf-2E8B;
	Fri, 11 Dec 2026 10:30:36 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxtX-00000000Qig-3jP2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:30:33 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so448782a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985031; x=1797589831; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=ReM/osGflxO/eWw4SLFrapqdYDK2fZ1UEaQAcBOQKAlzFA+Um2WhzvH1zL7zvJtMi8
         KmonuHAnUG9iZGQJAINj06u5yKVfCZq+WOOuT7+66462uWgmouahGC5vJGo3NHCs/+gV
         3FSnavcH/6nNf+f/O6//GMUReFM+ieomVsUFoejqlrVJ+Dq+VwTx4QdjviOjevtTkedq
         2+gyJlNdE1k9hQ33aNc18+YjjtxXL5Dkn2INf4NgsVdL4bqefW1Wc5JcPw02yZq6WIaS
         4FixF+ydI4UZcK59ABtra0IOEQk/MoOAMQt53ahuMUjxzG7E7oSKrnKli02KYd8AU2he
         Kmwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985031; x=1797589831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=Aq5UfR81kXx7iUu6xDNIAgnZl7wkK2v5mTmRvuDumAlV9EtM94KP1LVmuWOgR5vZN3
         0uUFsaqph3Jof27QaobTRs3WLHTI9BL/jeYmRYXObF/PCtEhSftIEiBch2ulweDstpkG
         hVMlnXMZdCWwGOkvwp6cJUhURbFBPI3e3sUe6fCeZlauqvZsGxC0dT1xmllak4N9tYiq
         VtvP8gFC7zzPUCaAYYSIET0sKK9wP5Iq98jE++TwGPaQzW5HTa1GLlqTDQmbej87fa1c
         /OWzS4UYlB3o9ReRHwm0Oceq/LoRgk57NUGZ03q4b+XKBOK54C/fF20372v5Z4q3LghT
         aiGg==
X-Forwarded-Encrypted: i=1; AL+hErFPGbEMNp91ZlcHamaxZYkxcaVVuow4Z7O8EUXyB0jUFsjES/Mvoo+kbnhNlDWGDCLgXYHCm1lPiXduFOfH/QQM@lists.infradead.org
X-Gm-Message-State: AB4q+uF1JhCUTU6RJ2fBrdxlyiXUlxaieRJfileFFujybHJ6pbije9fb
	3aAvCn3krJT+JWpzVxwjgOOFz3lwIrmci1olefQlCGEwinU8yhOa8SIf
X-Gm-Gg: AZFdTZduoUb49LBz7jVZOQIAGJ2W0bdXvTAt6KALnD7F6Z/H9Ht+MlGU/VNoXHGaqZx
	eWsLoEuX8L+c6A3vT9rO8p30jviwCXkPaiNPQ7ZjzaqNEqB3gKHjL29gYCmmA9iI4JxGnsDCC84
	58vQam3FBUXHhk9aXhjf7do7uPniN3Ky3+Z6YjnxV3y/MQ0XBEUiELnbcMoFBbc3i3Taky9QOxM
	CD//F3HCfwCrizT+Cc+50ilO8r1Fnpywh2ctnYgXoCmmEsxmQodvLBm28mDX2C0eyQzNI+iYhXj
	ooZ1fDIvUL2bfQmc8c0T1UV6FfUqUvp+okIFplMToH6Kpag2Bsd/GKfHtiKRjQCDBS4JclV/aHS
	q8o6lX4o81E+zQ6HniFiEEUpI3SUg8tG/GsLGMIbLTvK2wX+cmXGds4b0XNdrUMxkbDZvOApiX0
	QOHG98wAkcD09gLWusRskxn21i4BnIWynwyogotwOlHc+99N5tjDT+/E4vGXBnnv+sJJuvOqNgx
	7RJLa8+RtRzHtJLBSA9V/3G7vxBvvtYCRBCB6l7KH95mUKTnu9enTZ2hkbAlKBKyutMxNLxfYqb
	cIgkYmt1/3efme94z6ThZobm4uZ0LpYacO06F0Gr3NrrNpHnVxD3zZVeMcSlekObv9LB8euWTRG
	5e2vwVrrdyNzjFsGyoTCSQYiF
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr1874483a91.54.1796985030797;
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:20 +0800
Message-ID: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023031_949810_3C177408 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for Facebook Baliisland BMC based on AST2600.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..0a5df81f4abe 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -84,6 +84,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0



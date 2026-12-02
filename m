Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31040606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UI+Dv5v5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TLWO0Y7B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oO7YPnMu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=; b=UI+Dv5v5IVdZya
	gmU6nEbVbKAqQiI+QvcYvmp4YwxQpTqyHvy6q5Cq8stZKniHojCvMo2+CDVQ+WN/co1u2Pc7vcMoF
	s/c2TwzdSiMJLaRx71fdYA8bFCYZj6lE5Q6KftpU4Qyeg5Xst8oIrlu/oiT47RZdUju/h/wEbnCHI
	VKnG7Fs6pIk8/y4gBa5cYoSyTgAN+7/nchhQtza8QgiDQqEqUy9CY1sureHYV64UjADQqFZIFRnt6
	SCfK6DhuzxVIXJA7xZPBvkBxUJwi2ITAinKILV0wb4t5k1tZ/Su7ZJQJ1LVqfNCCKL6I5oktEXel6
	Ca9aRXMqhyVC/lLs+lqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8Z-0000000AyPv-0c6X;
	Wed, 02 Dec 2026 10:00:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8X-0000000AyMf-3Nk5
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:00:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=; b=TLWO0Y7B+Ig/LpvWCnxsw4b41C
	dUHKmfiLM8rA/jbfgKBRrLcpDNdW/jYfbRcoymFHB2fYCgTnKP7kWBNRTMLWNPGwDOdJU9xBn3odz
	UilEIn9FIp8pqbpNrhFhyAOjQOXe6nybWodAympw0QAkYinX46HA77p+tcPT7CkermS3Gbi3RGItx
	iGLa4vqroKngpWjv5zcayqvDn0Dfm9DAQLSQMuPe0/LmgiPGeRceixTGnHcAAa+J8K0gmiCnkR8RF
	YujGCuy0vjyazg43L6yqVp1MRfOyUWU3i/VDrhL/RT2AHTOf6bIRYpHWxEEBmaVmUuezr2vyjZp7W
	fBEWP+lg==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8H-0000000C7Od-2Qmz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:26 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2184792766b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205609; x=1796810409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
        b=oO7YPnMuEV7mWTRXWSa4KSIknci1UcezumVRMrXkf84U2zwlTv5IuQZTQQtmYBY2N3
         z6x1dnd2LZEdaKaUBpAXfYlKMaqGu5iAtwfsGX6JBZr3LytivX6HjzBFxGEeTTrKrYk8
         FzY0jBSMd8DRYorx5pAz/pwKiFEiNRdFQJI2VhQwMiM1q/4IuKlVai7eXjm4/5L1JIhC
         HFfTQGr53AR/BOe/Wc6uSHogkgGiZwNeB8SKj1KXxVqG7jFKxuk4KnSJ+bqNl0gDaOSk
         wgAN0y8cfbQJqJoxZiS9lz8Z7eW3bUJRIb1DO2KEJZD1kooLrh61oN9SCY1NIavx3QHy
         70Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
        b=quSn4KsXAj3vYD76AYYeOcQJd0DZ6npeLgpUE/JR1kpFFVNLH11aBdDKhyKYYGn3lr
         /6seUYioSDiLk0Jli6zM4PStIBUHSWaHkUnpWGsprCWben9ZehxyOrHlnWShVNCVI0n4
         gNMOymwHylebJEmvMyI0UTxHWDtFKbArnt5fjFTFExE1LxAGOJ4ByyBKjTAbChlxQSrf
         8zA82b/oHrGhqKujIMZJ+Y/ejxMD32ZB+XVxQWbqu5KbCxFCdKKPl/lcxhIndctkE7ds
         I1q9uhxr9gzpTYvTfLA47+sptfQ6AS4veWptgH0EpYYyTkQ0IK0o2yquqxbR1UObarqK
         tkUA==
X-Forwarded-Encrypted: i=1; AL+hErHjEMLfCZUKTXnJ0CYeGkyIvc7tKiA1ylsECcTvS7mKOKeqCpqrAAMvvs6p5qc54ke0iPMvNpAnoxOyZDWQFXwU@lists.infradead.org
X-Gm-Message-State: APuU4Z8iE+VtfwPx74/EYD5FLdFVeAtmetSvWx33MZhahYZe6kRcqPAF
	znsWR403oI08rPaKUDgmykLYTIig0PIR+K0gc3RWz0Gh7MGnPqcHV4pV
X-Gm-Gg: AZFdTZf7T/OnTrTaS8KvUaXnkNn7HuPfCAkb7HDJnzjvR86Zac4evTPHJVJfn3xUWBy
	SwmnoM5y6YCgIcyjWjK8o3DQNt0noP3OV/0wSZp3AHjgYfRa6o5PUVwKUQYZo4CONfdOxc3/I56
	VLGVE+z6A5u04JNiuSkQ/H+54L60dPQEE4M8Cw4kiKFAyHimtvpUM2eEMTBvhrWmFci6nPl0ggZ
	SGG+GIPs/QtEineNgQRV5VKfNDf1tdyObX33zp7RfCt9JYe9E53W3Mb0To+cvtNifBoMG51kHXc
	+0t68JnEGtfsuRMY9mJBLSKIOBy+D5NJkXE5/p5oVhaP/+5EOxdzomgjOwzFbmxRDGCpNy+qjZM
	EHN1cctpJehw8UoKBTnJygkUO6mEvXyjQQ8unT17chl5rFt4yrCQ7ZYAfIBnwQuYpgiYYOKzq/i
	r1RGVOc01CaG4/SjneqeQpwdG6XlZIdNGUXUzb6H9Jsf9uNefZvAgCQm6aAp7l/Cy9aoGvmp5yL
	43o5c5RL0cz0/tFg6swOfDwskpcF1lG2n2kF/gRsAVDvfAUsIHgq4N2cmvBIFns5LyGTs61KBdz
	5hFK7z6djM7vjyv/kcHFX1iW6JgHgLu2Hnvv+hzG
X-Received: by 2002:a17:907:d02:b0:c51:558c:7654 with SMTP id a640c23a62f3a-c51558cefc9mr3302207066b.7.1796205609310;
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
Date: Wed,  2 Dec 2026 11:00:05 +0100
Message-ID: <20261202100006.157858-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202100006.157858-1-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100024_865821_35520C81 
X-CRM114-Status: GOOD (  10.92  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..c766c16d8975 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -45,6 +45,7 @@ properties:
               - asus,gt-ac5300
               - brcm,bcm94908
               - netgear,raxe500
+              - tplink,archer-ax6000-v1
           - const: brcm,bcm4908
           - const: brcm,bcmbca
 
-- 
2.56.1



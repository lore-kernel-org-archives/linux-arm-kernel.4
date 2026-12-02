Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13036606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XixNq3xr;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hKaP9VmE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Ju6bWfngD9rK29pul3NvUrMc7rDU8Z+jWsL+cPSjrk=; b=XixNq3xr8VRWSY
	NKvIu6uPJcRAwz3zEgoAcrQnPELojGJl/DdcsRbCYSfUw3C8ftpOuHa1ZjgMGEMWm39Haq0of/KNB
	qVLzsS36XnqeO6A2hqFhkluRMzgtL6q9x8AkK9cM65Jcaq3zVm8C+NtEvpXs0Xi/7sgo7nfSFZzPR
	NP+I7SAml64Qmvw1DMjImobwYcapyEv9+pQCfFLqzip9gQ1zc//6pvYyAfn+bB0edRegMs7ynavE9
	kbcH2P4WPOL8fpxEoQQ62zNJcgqUrJWDzGl8td6Tju5reKzUZcvqTbmotb2grUcOYZLWPgM5ZnRRi
	6rozEwhDaCzBAP4LhItw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJQ-0000000A0s1-0VKT;
	Wed, 02 Dec 2026 02:43:16 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJN-0000000A0qq-38O6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:43:15 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1734233c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 18:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179393; x=1796784193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Ju6bWfngD9rK29pul3NvUrMc7rDU8Z+jWsL+cPSjrk=;
        b=hKaP9VmEntddJyKP1bv1bHI2TEYuLSrbuNwbd1dI86ky/eFvsMQv4Hwba9atTKcjOi
         5Ng8LO9w9okcrxH97SUuuEdcf2XH8Sf/NqI2m/p5o5xq/6LMHIwQboim7sdwul2y0mt+
         ZZQGe6lXJx4AXiX4f+cD7HgumP4UaLlMhr10rZL9aIEoVBJ300fuh17qb6Z9AOimF7m+
         CvN3OBucrCbGGRchtuUwLVoj2a9ChKxbK32y6hdYQQ9omaKBBar2ASVk/LlGtSNYIuqb
         UILASAKe2sU9zYtbD+FeUHP0QSkRcT6T8BC7qekWDlP+JvPoUXeeQtIYNG+Orvrq3BDO
         yZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179393; x=1796784193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Ju6bWfngD9rK29pul3NvUrMc7rDU8Z+jWsL+cPSjrk=;
        b=uiiBv0z8O3JLfpgLebueN7rN+Tb+gnUH07mMWz77VI+lJudK4dBKg2/NV7H+78b8rW
         WQXejhMe18m24qN0k52hZKoKSqRK4m33pdrUI5c4Gk20EzuncySdgS69EVXFdZlU69Sc
         JUn2WtzSleOs60bbCCNWIWvriIJE2tik6/dQN//C3fhR6oqsCvY0Gknhra+n0aLEt8p9
         zfSH6knCoZuTFstsYcHMNd+hHvjLAv2v2Z8Fc+jV808T5vKwLsicbLj4ONvyCDdU2gek
         FIZfHZDQI3FpdDP/I0Cb2AcgeM5gg0sLvIJiTPaviotsTxoZZTv11gCeQr8nKVBpmTnD
         jZCw==
X-Forwarded-Encrypted: i=1; AL+hErEUDzwKL3fUpNzfp1dNtkE1zfWMR/VSLD75BAAzIAXSs7Y24DcYOGiFK4v4b9J9gJWqw/o7ts7wzsC0GgCh++D0@lists.infradead.org
X-Gm-Message-State: APuU4Z/PGPbrcNxXv1MgiOnB1r4X/XkHOIs1oDebrOVwH8wZoNgcwaJN
	TTuqJDlyyoPmbGRtODIDI8i76dLLRf5C1+HrIoh4CiZYsj+zYGU9GB1dVRW+GakjlQ==
X-Gm-Gg: AZFdTZfy+dmdaO4X8TvGjNlnV3W/IL1VzwVTM2i4+wIOvu1Q+PhguH3/spChW5d7DSp
	Wbzvc8v+ybX3885Cgthx+FSkYJtiPpggitajtgcg4s8hdXA4foDLrIq6cSGlmT1M6QjnPdYbDHe
	aRIAZGu9Ey6JuYDlromlue0iBe4v+eTk2dnMN/QvORPlVZwS1uDLuc1CoCOOfKTFoCAE++q+3dV
	xP1njnZp/6FQIZPlTILEqiayb15DMJAA31w15VC8RnS3KWMX2dMtJj8NEZA8F+sB+dWQhRrdoCv
	8M0ED4vP3HJrxvZrasuqZaoVzOJ4vgcXh585/3w0MTCDTZz8nd9rX2iFblVsT9ZKsnp74oRI0Gl
	+FlCpZKm9M3SeEcVWULGb9Jx2PtohRGpGoDI4vv9cEgC421qIYHhH43KRJqPT53pLRsklizCWID
	wdMRszvg8Oj70YJ1wnEHFzrMFzyvh3Ds8XO9nEl6gUhoxEP/XSs1hZCTc7oniI/w0MyRUXY8IoW
	fEpfLGmFLOyJUYp6B/mCKmqvDVYDQyHhSWkUPHNu/LDu/0SbTShHFI09k6ZdXH+ffLuvNVARRqx
	aKoN/v5NFnERkXkFUFg1uaTVPC75cxmNc0ZvfStfxu1syv4DrlRe7K3Epdnk/8FP+UZgkzIFK/I
	mlsEh+FAX0oMp0p7KXg==
X-Received: by 2002:a05:7022:4398:b0:1b2:610b:878 with SMTP id a92af1059eb24-1b556877921mr51957755c88.6.1796179392652;
        Tue, 01 Dec 2026 18:43:12 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:12 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 1/3] dt-bindings: net: ti,k3-am654-cpts: add ti,gtc-push
Date: Wed,  2 Dec 2026 09:42:56 +0700
Message-ID: <2616eafad8a35118a41eb6085eb357a39c176d3f.1796179313.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
References: <cover.1796179313.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_184313_786994_C7FCA251 
X-CRM114-Status: GOOD (  11.90  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Global Timebase Counter (GTC) of TI K3 SoCs is the system counter,
the one the Arm cores read as the architected counter. It can export one
of its counter bits, selected by GTC_CFG0_PUSHEVT, as a push event
output, and the Time Sync Router can route that output to one of the
CPTS hardware timestamp push inputs (HWx_TS_PUSH). The CPTS then
timestamps edges that fall at known counter values, which gives pairs of
CPTS and system counter values.

Add an optional ti,gtc-push property giving the GTC CFG0 syscon and the
HWx_TS_PUSH input the push event is routed to. The CPTS driver uses this
to write GTC_CFG0_PUSHEVT. The router itself is configured separately, as
it is for ti,pps.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: James Clark <jjc@jclark.com>
---
 .../bindings/net/ti,k3-am654-cpts.yaml          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/ti,k3-am654-cpts.yaml b/Documentation/devicetree/bindings/net/ti,k3-am654-cpts.yaml
index 3572749147fb..7bf5bedc2b9c 100644
--- a/Documentation/devicetree/bindings/net/ti,k3-am654-cpts.yaml
+++ b/Documentation/devicetree/bindings/net/ti,k3-am654-cpts.yaml
@@ -101,6 +101,23 @@ properties:
       The pair of HWx_TS_PUSH input and TS_GENFy output indexes used for
       PPS events generation. Platform/board specific.
 
+  ti,gtc-push:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the Global Timebase Counter (GTC) CFG0
+              syscon
+          - description: HWx_TS_PUSH input index (0-based) the GTC push event
+              is routed to
+            maximum: 7
+    description: |
+      The GTC is the SoC's system counter (the Arm architected counter). Its
+      push event output, one counter bit selected by GTC_CFG0_PUSHEVT, reaches
+      a CPTS hardware timestamp push input through the Time Sync Router. With
+      this property the CPTS timestamps that signal to provide hardware
+      cross-timestamps of the CPTS and the system counter. The router is
+      configured separately. Platform/board specific.
+
   refclk-mux:
     type: object
     additionalProperties: false
-- 
2.56.1



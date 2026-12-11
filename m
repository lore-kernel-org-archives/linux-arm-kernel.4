Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7893606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DWRhANSt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3jGsy1p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=; b=DWRhANStIP2Iu9hQQ9/bDz7Zi6
	VqryqVDGX8jKwoFrkoCiM0XPpSTFHn3NpEd73E5GgmymxKvJUenb6RID5Lqf+7nNCQGSIbI62/8FF
	esoAT5oIMF0xeNz7LLUM7FuG/0CkfWtJ8QQCjwBOU1TiNlqgK9amyWv1+4V0eDKSUJD/KnFb3qcd5
	LfGpSP4zQm9bvwCY+mp6PZ2u4790hE/nnPx+/fL/CEp6LjIWFLMpiZPQi47WoX8alr51xUX+zU8r0
	ARopX70Gzup2pyc75e4hM6q2w4TSZlQtlxgF0RB9WCNGGqOpoa8oh56s9UrC6OvxjBqMAWJ6W5QaU
	R/nvnDTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63e-00000001lgL-31SQ;
	Fri, 11 Dec 2026 19:13:30 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63V-00000001lYf-433X
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:13:23 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso862238a91.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016400; x=1797621200; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=G3jGsy1p4O4fZWqlorxbJ622Bwgv1TrKc36zk31LPVU/lSikWsyub0++SEA3vPuKkN
         jgGkrkokHOps43a1OfehNRGjReyRK2Gtudm8NrWvGwGyWOLfpC/JDRDY/GciAtIr5Gwz
         r5bLph9z52idBKllgCZXrzd2RpbyIV2bjaKws9+7G1a+Dl9dj5Plt+VuRuV7o3L5Sr9W
         NnjxCre2nl2HsnoU1cLIr/+gcMCOawQg8ByxJ4ObFaTIS33IBsjxmO2jsXQI4U1KMgoZ
         av1PVbpZgnkSg5foOzU3IcOTVwUv8nN6wNPKGshidr8EyhF1p/I7Om+hAMaWZMynLC+f
         4SzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016400; x=1797621200;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=qVefFCz5Up//SfiIECiTFMnRE+zUEjHAv/xFnzjqtJ6duj48Ko3JKUEiVuIV1SFrQS
         P06T1aDrlcue7GSylP6TMU48qVeRfRgRcxwhIsGT5Aksfp1LunWPBHqoIhuUrYPxZGFw
         QbLPHdoU6Ide7uSMOKiRL3x7Jj+7EPQLnpVvtvHu39utH40IfgWxOgEabo0MBHZUsirc
         YCUEo+MPmMLBXHR3N5BMEDJJ2+xe7d27Y+ZefOF6zIdirtFz4dp3keMpEwD8pIipa4wt
         A9h07iNep0hvCIfsYE2Yvjo3hUbqdftOJgwC8SMEMDZWJWm74F7vR6tbMokvz6d9pVqv
         r+xQ==
X-Forwarded-Encrypted: i=1; AL+hErE58PiDH36UacGc7SJybLINrOYc2aClfK5hG4RQQUs8ap559v+Vvy98Uxk03pcrMMZMCxNHe5zFal5181spoVWR@lists.infradead.org
X-Gm-Message-State: AB4q+uHgoD6ESwQVMD+bni8cgbqEgcSqGLShT/71zee+WaeQmPIu+1Km
	77tyT0693tpxpPkU/1GvaBlwOSray1RvYLLr5i/cM3sKzHdsPVB2hfk9kVdS6tOJBBg4FsTDVMH
	kA1RZcAoASLE/dsk007fmUg==
X-Received: from pfbgo14.prod.google.com ([2002:a05:6a00:3b0e:b0:88f:9775:7fcd])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3843:b0:3ac:9669:8461 with SMTP id 98e67ed59e1d1-3b8c27fd982mr1848239a91.15.1797016400000;
 Fri, 11 Dec 2026 11:13:20 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:15 +0000
In-Reply-To: <20261211191316.1122535-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191316.1122535-2-ericchancf@google.com>
Subject: [PATCH 1/2] dt-bindings: arm: coresight-tmc: Document ETS configuration
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111322_124994_703E50A9 
X-CRM114-Status: GOOD (  11.86  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Embedded Trace Streamer (ETS) configuration alongside ETB,
ETF, and ETR in the Arm CoreSight TMC binding description. Like the
other TMC configurations, ETS uses the existing arm,coresight-tmc
compatible and is discovered from DEVID at probe time.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
index 9dc096698c65..90946d07d99a 100644
--- a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
@@ -21,8 +21,9 @@ description: |
   sink.
 
   Trace Memory Controller is used for Embedded Trace Buffer(ETB), Embedded Trace
-  FIFO(ETF) and Embedded Trace Router(ETR) configurations. The configuration
-  mode (ETB, ETF, ETR) is discovered at boot time when the device is probed.
+  FIFO(ETF), Embedded Trace Router(ETR) and Embedded Trace Streamer(ETS)
+  configurations. The configuration mode (ETB, ETF, ETR, ETS) is discovered at
+  boot time when the device is probed.
 
 # Need a custom select here or 'arm,primecell' will match on lots of nodes
 select:
-- 
2.56.1.987.g2ec0ab4260-goog



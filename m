Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20511606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DG/zNx2b;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAQwnY9i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=; b=DG/zNx2b3EHGIRYmC/Njzs6cQA
	ySWiGpSlcIm7B9vL9UbPt1XmKg2wXZaJuaARhg8a04wWoDBP1FM+OPKO022RLifvXasE81RFd8+4f
	1zPZuBVDlnPXm4PUxS9Ra+j5g+6ikG1GrisyRQSLzSF2XPe1g//Gk90ZYQXClt65RO2TYT4jSgPrZ
	WQwIkB3Dkb8vXN1exhkToj2aFAuy26XPLc4v4tYUCTCnIIhk5S8c7gPyYUAWlvuVAU8OvHoXpsoqE
	Rx8AJ2N0MHZHWe+XNcbYLCWTGL9zWWsKc+gBTfNs4LYECHiBUUcIRaBen3+FVqayrCuIxllsona6K
	nUwkP+oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUO-0000000Ac8U-3Pfk;
	Tue, 15 Dec 2026 13:22:44 +0000
Received: from mail-pj1-x1047.google.com ([2607:f8b0:4864:20::1047])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUI-0000000Ac45-2gn4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:22:39 +0000
Received: by mail-pj1-x1047.google.com with SMTP id 98e67ed59e1d1-3b45655b428so1118075a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340957; x=1797945757; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=QAQwnY9irSXJ/pTssNxTp2pImZX7UUqcAifpcVITVghpxSrqOiP9qNi5lBARHGt1sh
         W2jmnhD/zFEA8Ih+pY7pXo3panN62132E5QOjGKdONua4q6B3VANXoALwfyCRaL5g4dZ
         mhD9hTWu/jGw0jRSbl42ypqif+uuUzOSHzUJeVRxVJNm//mPi0FmBUwbw3i+rduNHrAI
         mGOKNpozSFxDCauB7mznxV8jU5ZK2kR3txEWBaXYhk0yF0hu1+iy9QfEmJFtbjs3aRSr
         erN7sww9ENlzkdUkFwXpCKcHjY6PtFqpE800rMtpniTwrlW79FH/e1wmlwEs6MmuAL0T
         Zjpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340957; x=1797945757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=iI5DYt94AJpqXiR69q65lFTYAUKjyE0GxHyrO3Wq5gTmKvO+hB6AU5FOIC6++oXKB6
         n34W5ZRcIBfCYffgub8jbulL01GoLyoAYUCcOootDxsKA303VDCf/jifFmI6mPryEwJi
         v9KBQMC8vgAGe5fBQ7yvYG8DeCOLHkFw9Nfbadb/RE5Bfny4icYMxjNY0UAD2rF4r4ry
         SRZ/FjN6emmiK4XM3awvj4Xl4ERXTSUuS08o38uAdim/+05nLo46/dks7F4AGXGhClmM
         5XmQG9NEh7kNN6ij9eAsKLOz5Cd8gqEfF1BRe9b7G1LsobMwwFiTkXt8ml9W1/VJQ4rY
         qFVQ==
X-Forwarded-Encrypted: i=1; AL+hErFyYXz43O22MjCJx+fv8yLFvPItXVAu+nFRXTQ+ncrCEQBGtLJogNOqhUF4bZ66T8JZTCBjc9Q9DAtk+bM93exU@lists.infradead.org
X-Gm-Message-State: AB4q+uHakBPOrqSNkA4cDWP9x6yPtuvAZuRTythnzmrFhrzSRYy/gjtP
	RngZavLwNBDzy6xlTrV9z+SQoeUgsvkzK2pCfxwkO3hR5BJjCgunarlLwK9Bp8loAjkNxqT6YHr
	M6icoABP2YIfMvT7VdhnDZg==
X-Received: from pjbhi4.prod.google.com ([2002:a17:90b:30c4:b0:3b4:119b:5833])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5185:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b8e9d2cc65mr9162904a91.9.1797340956727;
 Tue, 15 Dec 2026 05:22:36 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:31 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-2-ericchancf@google.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: coresight-tmc: Document ETS configuration
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_052238_710536_B5E41669 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



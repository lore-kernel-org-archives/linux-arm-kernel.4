Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF17606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rev7EYpA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bw2UfbRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=; b=rev7EYpAF0lfBd
	L6ngYJYa4rL+Wok39exZW+mC+koj36BWFCIqaJ9JX1XX9JIj6e8FxNF2AKTvP57YlXLsPd/kEuNnh
	VZQ3QZlPN8xbCDqQmV5bLzJDGQPMbTwF9xRhLYcVBzmII21mbseSt8m+pDpVZ3qC7cvnKRYmNjgyH
	iloewJve5QDAyere91m1V9KXVJQeWntrqzeqhKQTWqTNMQz3HmxpzNWhdLyyS02QUwlOt0ggPPVNa
	Q0ITfgVQkYW7h8Id1gSSV4msGMgSDJMYe8FZSlcjwpeEo7s75UnFgkk/4Xh0IQeu69DKot2OyMl88
	KBTp30Dw3KBMqu/bT/ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfV-00000003tS7-1yxW;
	Tue, 29 Dec 2026 11:47:05 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfS-00000003tPB-2Ksu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:04 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso3521379f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=bw2UfbRqjpvzopuwg5C/d3fkDpPhL5AMItBr7238ZiM/LEry1HKTgoq5vNOWGgmuTc
         E2NAoxFhZWoXsEasu4b1UaCN+E2c1QcQB/BjsVmszOGNPWQo1DxBmMgiU5LKlA/JzI1G
         rK0jmVuLIoDHod5mLSHQmPkZ5Njx4xkW8WaXqoZWh6sSFC4Q5OyXLxohxlubS8KET9Zl
         iTnDOpIZpAADLD0HZUo9CeryLK1fH+q68n64b/6SoQD05Rqo6o4D6ZqbMyCC949P93aV
         g0rjKlXPckfVAAJOwGZ3iMFP6loQUNgEEKyrRGb7ZH/ew1UP7+6UKIJV2njafsIRMCj7
         QFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=Zuwq4g8nSj2r6qEKQozhXv0fg8zWUz/1BQZlIVFn//c2+D+0KOl9lcgk16WGfmr56l
         53PU3olYXa+gzPeRBCaasVRXmM3O9QV+NaADb8WnBaN1pmSjys2gO+xggUVpnuB3tM0a
         szkv7YtC7SqsM0Q5sY7ewjiLwWfGfnakFS94KJJK0RznSCAkDy9mDnP3/TVVQai5CuMp
         oC8uNrY9gg5SZSaovH5jpX+xCqYT9zOsFT2yZrbtel4fmWLyqeCRVRTZHmYkNM7IC7/Y
         FExwRGRrCfiCmUibqC4DlKZD2Zr1VyxmPrvpmeVjvJVitV4PPp+UOXBNOTwmRnL6Mw8Q
         iPgw==
X-Forwarded-Encrypted: i=1; AL+hErF7vnPWk7c7mVb7O2d7vsg1AXhF4K2Vs33Q9Ve759/GHtVshcwEZoqN5f1YFC3WphlDzPAcjzokaYjIQBDvvRL5@lists.infradead.org
X-Gm-Message-State: AB4q+uHHBAaC1bmp5AaN5hX/SdVB7TfYovG7CPP4F/4Kepif1pOmfzn2
	7bIIuCIV3Ptwi0w2og2dLvE+hvQ5oFMmMyCSL0iO6u4on/kMtUKfazLuea0yv9fWltG/klIpz5U
	e9y5fLr4=
X-Gm-Gg: AZFdTZf0Fg7VExNXDfnePOkzIEf6Sd56E0MuLqUs5CDHCvVyU5+/DS3FULrq+tMFNY5
	gy0YJmF3uo5nLk15pmusF3dIwkV23b0YTwuRMZnNPxY5tVSv1TIz/JjLuagwe1o81NOqKyFHfII
	KenmbUBjtnvBDoUCFuFUO5YTMMrLzUzKpYVv06xkzKpBenegqryJOSNQUc8ljB7IhOSHSJVQLeq
	bI+3S2N4jHCIx10NDPHs71pmpY0Qqr2hcSVdbe4WULUyFw3OkoMvYu/wZPAuoT+B76D8CUN9tKs
	Stv2Zp4zamJEZ5TIzUvJIBWitq0VFeT8e2RO5NQOic3c9aLuJ+xZ4oFNedU2pPOEQobNWfmpG3D
	EsYTroCOPj2aG+Bk7Kb+pOXVbvpV/BDn18zya3XxCDnssd5CNZ24ukFuP8ebpN9UiuxaW3PMqqX
	DnzdVgi2xBtYGWaWxJsIrCOrJfYj43oSuzXsCgm1HIsNFaxn/3K6F7F828ZU6PwIaLUNTUKcjBE
	LXeQcBKOQogVjwysUMjIqstHLCuMlssW+rPkHSpAZ7CiCuTii72Trub0x2ZzJ+XpjRXoilNAfsr
	wck0TSO5mvouV7x71H0CnzsacfeO86GGnQumry2Qsmy2r2aXcQUwuF2o/iOCnS5DIEiJeAdYMUP
	cMcaPG3NlPtWpjQUchdivddOX/4+6MOWaPoacWnQm1L7HOhlPHH667eP3pOVHL+DL6jlXRO8NQO
	8vt6k=
X-Received: by 2002:a5d:5d0d:0:b0:4f1:3c58:4a6a with SMTP id ffacd0b85a97d-4f13c584b0cmr32807488f8f.28.1798544820674;
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:49 +0100
Subject: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034702_930962_96E7FC44 
X-CRM114-Status: GOOD (  11.03  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 capture FIFO (TODDR) selects its input in a different field than
the SM1 one, so it can't use the SM1 compatible.

Add a compatible for it. Like on SM1, it keeps the AXG fallback, which
the AXG sound card uses to find the capture FIFOs, and takes the
arbiter and FIFO resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
index b1b48d683101..638b823fdfb0 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
           - const: amlogic,axg-toddr
       - items:
@@ -68,6 +69,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
               - amlogic,g12a-frddr
               - amlogic,sm1-frddr

-- 
2.56.1



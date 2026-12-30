Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD94606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U4knMKNF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJeB+lC1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=; b=U4knMKNFaiP+kB
	8H0kfSIam5MCwIjySHuHW2ov5Gk1c+ZcKfJ4iSrL13BKoSk24JMSXMf+JMIk6fiLXmb9RSTa9vZoV
	hU/URgRto0BSLQL/aysDueIGfXEfrIGMbHWGNsAf4CzNkLTOnXHh9zamEaLRnOfY1M1G9SAudUKGR
	k+CimJFHLKpPGQ++Yn63h0vLeaWM1BhHO5GspxJFIXeScrw+y25u4qngwrx6mAFRlNsoyG/ulSXpI
	yWju1zD8BSCHMRLWcHOxdLSxpwBuBZ09kzhmvcrwwKl9plssCwlSDXIWCZXaNFD83u1kDKLsvHSdI
	ZPRaJn7QZ1uxtF1xsg0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyU-00000005CFp-0OiU;
	Wed, 30 Dec 2026 08:23:58 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyH-00000005C8w-2C1K
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:46 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso5058207f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619024; x=1799223824; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=BJeB+lC1HqPL+Wz5mQe9AREYG26MDnJMHKycEbQeLgMIR7SNThHRP257QOLSzw/OTc
         DJ/Da0WBWSMJBAQW/nQg7ecbWHR1IIgFbraeT5eSh+n98E0Tmxy1+Vu6GwTovvkc31Ej
         syS6HiDPg1jreB/FjYAjyQy2H4x4Dzior6Qz0rGhC47i0C2Ci7WKNbsE68AdKDxZOCHM
         bpI7Kp+WpbDapE86DqYEUQ5weCoJueBYQl0kAkxkqbkkYa2wtUF2WK4w78eb8d79zex0
         tJJLK5ZxXrs0fjyURdSZeYTRVuEJgDEkgEqIVBCZ/CjodnbS5U6JUoLwaro2Y5cILs9n
         jULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619024; x=1799223824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=099bMJVXHaJpFERgoEOVKm9gBvAgEbhFD05rTmLFNgvWRa3s4eOayjTxNnZDbENt7d
         ZvcJXBc96fFED4W92VvWsdExl7Oy+uvGdCvQd8GmDQ+pf9zcWkForncTRn/FgjL/ylKE
         Sh9e+3/0iEcfQUxvva2ergEe9xsw0k1u3dhcVmYeLmzjFysI4f38/A+UhXfxt9fCCQt+
         AYPnF0WTRC0TiKQKWPX/+PDSUUbvmlEPg7dQ4hwCY0b6Eog84IlGvSmS7ftm+Fbdcz2d
         sBUL4i5ftSOw9z2W6M7KS+zpBEGo0x4wvewVI9f1Wddo38npV38FZlihm+1wQIMQ37OD
         X7UQ==
X-Forwarded-Encrypted: i=1; AL+hErEjISr2AACZJ6fRrKccS6CsgFmtW2AQjogNGw/ZZspq8Ew2bChNQFRlZ3tZztHQtqi18G5zeF1c9cx0WSKUargC@lists.infradead.org
X-Gm-Message-State: AB4q+uGYdzpeoOyP6l3IRG9lIW7JJ1q/kDaXiO1yZ4ujspEePk727q6O
	48SJffirsrKXH50jtc099RGDtQZ7D3D8arC0/uyOxphOOERekuy+lIJ/
X-Gm-Gg: AZFdTZe+/26TaucyW35Q8xJOm2bDWxAVdKC4WgyyuHjN5JVdOPR0UjnFiZkAqlvjPEe
	jpJaHEpsKwV+jRyGQn7jM3jVnqOJzimHojC6aN6CE6sFwOOaPr+sxG0ZsQkclhAreCF90HYfOJQ
	fj3klcrGSgQRMKPmarh5pHSrxdqMNyKUqmJhXGzppKZINDkzOsD6Mwf9WkwA1WaMrl9W8xqv50t
	hmDJr7y26DWGn+mStbMqqpASWYHmXfXX8mQUBFKhtlAAmPMHGJFwe4m8XhbQ8cXWNLWq/2PvzuO
	zBkkTLJzfLcapE5GiqF9MMnzk+XRIMJVmjOVn5jLM8c8QVYKOmGMbDryO7L8zjb/TWDF0rWaIRM
	uFJVfKBsJxckzq600xFHkZ29DnV0gElg0dOKwoIOgfPifcUyEHv8iNS37JqMbb1B3DZN4zfKOA1
	UNSWuc7KmJvgoI6lLzhHVSc/qHz/AHf4HEyD1O99y+MQpQMAG1tsSlWVz9p8R1ZPbIHyxcDblWL
	7uxdhLMm6n0FlPgwpnnmQbVI2VuElVapei+BF/zFLL1Vsu7T14kZtnGOT7E/5TEj90E4IDtduA3
	rQhjIQ6D3EI3+3YAFaDwEw7O45NVV9wUnWFbhlSVUAy4WRU3
X-Received: by 2002:a5d:5f88:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4f00e1d6a2emr41811992f8f.51.1798619023603;
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:28 +0100
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: add Magicsee
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002345_594433_8A50FD4A 
X-CRM114-Status: UNSURE (   8.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":

-- 
2.98.0



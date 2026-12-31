Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A86606A688
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/RKiGPf;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=NQwqZKG+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=; b=d/RKiGPfgd7+H0
	4edQpN/IPIAmL5HUMDXUu+QkbZTejvX5Gm3/ID4rkGg0Jbm+l/DO13c1a7ZzSKNRv9ByviqgCKalg
	XkCEy29xRAb0AKjnMCTBcErE0RbJjqDKVgCPCn8h3RLAjpJtYkN9Ubyih+mBdpVpZI9xKM/bGzAqP
	Gh3atMnb8WHarlJ4P0uX5+9UiUiqCL3iGoC/GtnIXTd1bl7eK8FtAl4NoonLAMaXxflnerK39f9Lb
	JiJCxGtTKFpRDO8Pn2caDIE03YQUGawkIv53rTR2rB0l9bbDDzfdz43UPF4CpPEUXpgdYKmPNAQOd
	FFdo6YtLJ/2Sh//C6lKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEI-00000000MqH-1ruf;
	Thu, 31 Dec 2026 17:46:22 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKE9-00000000MlP-0JrL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:15 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so56144205e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739171; x=1799343971; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
        b=NQwqZKG+kNKKVx3zSUvdvGzSLpX2I4aZqzwHccCTnHcKPycbS2lDicngBqSg3pE8nU
         +6vZzwMVtcAsGYFNNK2IFxx7VbPngVhL1HQX0zDS+ChGtGlo1OrEM25jyfy8HkI5Xy+n
         rpGcULuQijkxkD34B0EQLEX5vPBK2Dhh43Ev7Sg1YYmW9+eyB8mfLo6nQIv8qvQ2K2K4
         7UeeWb1JUd2omiPOtZ+vUl+upMYoUmp8mT09OB2IQj+KbuO/jFdnP6d48BS5h0LZEpaL
         ExlKOG3wNwIER9z+WtWXEe6nDlXs9alpjiYkyBR0KN+e1jYzI/p8O/7FvkDpZCbcVhLA
         beXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739171; x=1799343971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
        b=npLNKQu8eZktHUF2QCDWJHUJjz+ScU/zqKuW03e3YirWgyjY99bsOKgEN8RlYh4Q6m
         AOU2y4aWZ2My83X6byL2N7P/8gA0pkAlMvdRvp+6myQ581PEIDI3+4wQBsaiSjcZoZWz
         ZvCCoQvqKJtSxU3T59AlOlX4B7hp+2/cwcCJmmAxYKr6SjXZV7C1IGSmdeWRRyUir7sE
         OpBrlatEdhRxhxlCzlAJJfIe1sRRZKyQRSEYyZeakcO2JAxaJByG53Dogy/0TKVQM9xc
         Qbc10ST1BpwGx8qYDD5B1c2iWhgJlMdh5Owf9CT+ZoogwRUDWJ2jvwVpjCSXNnRQWFLC
         3wew==
X-Forwarded-Encrypted: i=1; AL+hErFY6mTgzfv2+U492QQVmSYq4LmfYrxog8pPYsLH2zMRsWjy6Z7FixeImiQY4/5N7KLL3FSmAXw9sZ2Ytlh3YOvT@lists.infradead.org
X-Gm-Message-State: AB4q+uHr3anKdZgTmk4aKTlz9RfIv7euvGgfYdTll+XK4yroI8mI20qN
	JVE/ram5ZWjZBf2reqUEWNXUa1K5gqdRzHVVLiXzTX1FfapyMVgA6X46UbPw3OwBJVw=
X-Gm-Gg: AZFdTZftC4oo17nQ2ojyUzPFnG6rGVHTWqkb0FvgvtqxKY/tZ2USeMWiQAP4GWSnszv
	NuNvs7c/cZJ6ZVFvG2dhjjfmbpJB+3C77BCIZltAstxIGSxZ5QhNFJFky+w2Q0l8gyGmFKor1rK
	d4KPRZIAZR5YDTF1reX6QDSHvNCRjIVLQQ05cZW4ZvJCZbaQJCacIi9etRhuVasEFPlYJzkUK62
	xzAEPHGHEyova9R4D7CipZ+z0TzUEd+b0NhuJjHCV+ddo2w61IfTtOy22Xm9HxTXmMWpJTRwhAc
	FCh/f0CGsXSXPUxKRq77fMNf4usutwhPqlkguqmxj3Is+m9DcgVXMGeRGiRe9qnwG+HKvOi2m7G
	fm5tumvxyUf/i+tGCyds1S2jUHJ2gipWQsWhCOKc0LHh2J6l0tS6u+4Z39cV3v8b9+zl9SZyYK0
	BkZMKmxUOeAAkWMRQmlBacHqKyorBQv6tmz5ilwnEEwrttYOvUYpn85cBOsONoT9hOULqvfWnZC
	XG3yPqZMvEkHjB9EJ1E+7oTzWqz1eZO2Fp42/13YjD4uax0mCSExZ70v2Qp+sQJod5/WH9rN/l7
	53OHTjXq0rqkEt3gV2pSoWXFbm3eVbUOqMDhBlcpIM4Jt6peTKk7f1WGYRYDIIwIRryC2pFhBw4
	cncaAhkTuynJd83vTFmBkh4GJr1jzdog0tdnKx0s//6B8nzZeODCmfL7qCScPyC1jUUwZrMtQCU
	CngjDrOwIlWHi4E5M21EUEoyzDirmBWzoN8hN/yOX2mJDa
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr444814355e9.2.1798739171185;
        Thu, 31 Dec 2026 09:46:11 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:10 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 2/5] dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
Date: Thu, 31 Dec 2026 18:45:07 +0100
Message-ID: <20261231174601.1011498-3-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094613_127431_E8F1958E 
X-CRM114-Status: UNSURE (   7.76  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LAN969x SDHCI controller shares the SAM9X60 register layout but can
stop responding if its clocks are gated during runtime suspend.

Add microchip,lan9691-sdhci without a SAM9X60 fallback so that older
kernels cannot bind the controller and gate its clocks.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v3:
* Drop the SAM9X60 fallback to avoid unsafe clock gating on older kernels.
* Drop Conor Dooley's Acked-by as the compatible list has changed.

Changes in v2:
* Clarify the relationship between the LAN969x and SAM9X60 controllers.
* Add Conor Dooley's Acked-by.

 Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml b/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
index ba75623b7778b..107ac6aed627c 100644
--- a/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
@@ -18,6 +18,7 @@ properties:
     oneOf:
       - enum:
           - atmel,sama5d2-sdhci
+          - microchip,lan9691-sdhci
           - microchip,sam9x60-sdhci
       - items:
           - enum:
-- 
2.98.0



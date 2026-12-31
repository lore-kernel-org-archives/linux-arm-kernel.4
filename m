Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7CF606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i4eevJ1F;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Qurj45jC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=; b=i4eevJ1FuyMZjX
	hpC+J7pYwXsLljNxz/yRXyizMYrgw/kGIx+HBENfOdMr0UxyoQHQLECSIvOVOVb9hJVk/wWzNeHvY
	9s5TcGB15vUoro13HSxpIFdzsOuowHuYcJEugJ/Ra7Fd12KHUdTXaOELiZ99UwEUkC3wiqYvoi9zO
	i4/Y0XFcoRydWmd8MCYZ5cYfA7NAv8QrGxBOL9kQPlk0M7P+His3pMaAacc+I193lrOatnH6699NN
	66elMhXWxBxJzeztE+X2PhDhP8Rk0gs6gJfK53LVb1rnUk06UzunCkV8RUZJP0J2XFxccVDgAmehS
	XdL3oM4Lk7JfGOTo6E1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8E-00000000Wo0-1quI;
	Thu, 31 Dec 2026 20:52:18 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8C-00000000Wmt-1whp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:52:17 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6644370f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750334; x=1799355134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
        b=Qurj45jCas8doFV4blPj9A09NWn6xjYW75noiqSxvfY1Wqy1kd1lq/Bno6VLIAhdQZ
         3/E1yTdBHdoHESK2YrHSII4AKMO3HhkCxE4b98uarNeduxjha3IGPpXkgDCnEdQ8JW9W
         vst/Iby2yuZkiKCH7WcyZV9hpce+mMYkgpXAeK0pO7m1A7ShpnxdlT7QB5ufPrPnANMu
         XXzOdtjeNLz70RAfNz+5ZxLYCQuvPFpvL2VvOocYvcE7YSVseIkzKRh6x4G0WQCjfPFC
         tiCioknINoXdn2mVIUE5gKD/iD2jbE85d44tl7vnTNZH33rKJXj14TrN8vOdAdqkwrv7
         zLbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750334; x=1799355134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
        b=mLuAHOMhjQ9Czqh1pJWZMwDA90dk2nOToXbLskxh13Hn6peiCQFDTGN5tWTSUeBJBS
         qVLceabkPFkBz7ZtQ2WyVEAbufFfiXf3xyd/gJEVmBjhYlQnyFoFKhy3C3pvJrnUVXAJ
         OTpCGUGtvUvfenB7NdeY3/6m4nFahyRsUqJbqJGwRplWlw3iSrA6W0UG+Ij8xTO8R4HA
         a9yP3XXMGwFLxPbs7MPuUSptfyFIWXHjaYLLzkF7vC6nWCFjajXJcXFjbWOOtR11Gy3W
         X0u9jwD4+SETgJzPVapmL0fd1rcTtMIJMmNW/8Gw9Oinyf4e3Ob1Ik0dKjYBNmGZ1Sb8
         rr1w==
X-Forwarded-Encrypted: i=1; AL+hErGy8K6EZMt40khFrp803yPmFYtfj0Kqh8yWS1VnrSYfwq1o1vpV96rcXyhPZblLHGSrl8+s4qxOb40VLqx51hWP@lists.infradead.org
X-Gm-Message-State: AB4q+uHy8eDe+zYeQpvkqL6aJZVGYhD3wtR2qkq/Lth7zSoXAwJ1a4m7
	oQHmCkvWPxP9QN+HU2BjPUBCbqhjA7JwT5g3S5cyizZ7VE+ErRJih0CzTug7tvOYz3M=
X-Gm-Gg: AZFdTZfDqkyKkhwln8Z1RYs3QLsPUBZ7tRu5jehIgnNU2HZK0x9rwE+uEjlHRV+p1l/
	37Ou9DAQEcXu7wFYPW2kbKmwR1Ty9Ka7c3e9xir5p2St/YzNt/hBc4H8wt58w+J6h6Sya7kp+wE
	wVC828ZvOP0Wglwx5HxdvOShIBN0/ua8e5CjJxAw5TTyXgp4Ait4JyGWmxKp4aURFFMvqcejGRM
	Cn9ix4+USs3AzxjyMqpaQtoSJmaha/t4dI2iW2hjUc1tvOOJfCPfjtkMSyu6N6lVOgS0cUPZLEK
	PfwoxKYRXHOLr4vfmdolgAdahRP+fPqwTMjyAMTCkI3KybjLuo0rUHSVvHyRlJzRRo5NlzdGHKO
	lJWeGST6bjo2GwGaG0MsKzt80A935VLXUIvWJwgcVNeBwytW4c9OpVQgSKpHFv4boY1Kb9cW09K
	cLK9yJaizds0bYOle2G8qsbC2sscAvadvQTemAJTXI01cniP6MUJBqzigTO3cjRdGKBORWKm1o2
	cISA3BDHn4lVRwKdBoJKo3ro1i1SRGVRrep12oyOX+45hG3Ed0/Ee1Xrul1d+zOU5Qf3yoWEeoA
	gHttFDxfEESmko1PQAKy1VeGPtG+EuIQyjqijYqi9vIKTJZ7IiHo/7Ay5Io5YhWg/z3Y3FA7kIa
	pxYcdlsHCALyvqU7TyERRt3JvDahq4x0Agza9wuMHHPFlilZzmiREyd95V1zhro4KBx5k1EUq3D
	jn5VfeeAJ7MIZ84ZIZ/a9BAVimWz/UpJcPV+WDwwk=
X-Received: by 2002:a05:6000:2dc2:b0:4f1:5e0a:7c6a with SMTP id ffacd0b85a97d-4f15e0a7f40mr32187426f8f.54.1798750334671;
        Thu, 31 Dec 2026 12:52:14 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 1/4] dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
Date: Thu, 31 Dec 2026 21:51:15 +0100
Message-ID: <20261231205203.1472700-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_125216_519516_AC19B475 
X-CRM114-Status: UNSURE (   8.01  )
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

From: Robert Marko <robert.marko@sartura.hr>

Document the SDMMC controller found on Microchip LAN969x SoCs.

Despite sharing the register layout with SAM9X60, LAN969x requires a
controller reset before stopping the generated clock, making a SAM9X60
fallback unsuitable.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v4:
* Clarify why gating GCLK without a reset rules out a SAM9X60 fallback.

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



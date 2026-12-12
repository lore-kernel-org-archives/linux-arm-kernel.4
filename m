Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B832606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1L9gaB+6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOny3X6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=; b=1L9gaB+6LF4qf7
	A+CFfDI7cIZEI9OHUbaKwJVa/MonOukY6w72FJDPuL8S5Bt7NQNVYdyOiib6Qr62FjvIGuaro0TP9
	MOBorSUDxFRpYo9k7yh/gMhrhXWd2EgkFKa0QJBZL8WV4SG3ffMevCSwDjeqobk7DUcXEBvgOoqwg
	+ZwmkSxuMuFMrynoYUJWxUYEPQi+7K0rfRtWfKpwKwCe3n5oMYyadOSgJ42Y3jXL2kAfed7jBYzvM
	1lkBqK64CGc2HX7McppgTQNqdU6WJca3XL+hHUiLB/ngydW7YE7kvpsOjiSr8lJS5Ltq7pT3uiNLz
	LhfzHTR1A28Afla/1rFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMbM-000000034uH-1fxe;
	Sat, 12 Dec 2026 12:53:24 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMbI-000000034sz-0sLR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:53:22 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2293863a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 04:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079998; x=1797684798; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=xOny3X6GDBmtiPlYB4EQQI8I6BrvtYDdcvOBuzlZOjyIqNl+QvufZP8go0eIDiIg1s
         zwCtZ9NdD1S3skCyQxfDUc3x0Eu8PiKy92ikhfvZ/TTveJSgr06gSSUvIRVnS6dfZlRh
         +sfUGXVUuCxHwHuOPLQ1MlRQrPNgZG0yhEp2roCCIG5t8AX0rjhqKpC+3q5wVivvw/EU
         IpDo+ybYAuEBDbgX3PjhHPfbwqHTaETvj1eIG3VFjvA8fYeK+1rZ3LDGw5UEwr8zZ4jF
         /2SkOFIte8Fl9/8FB/SZfjiUdqUIwQpftebDR7aJj1qq5RUQ7v0DvlHIs6hZ1O3QsNvG
         lDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079998; x=1797684798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=srWHypp6ss+HrSGLDaCBKlfcmuqvht4ZUvXO7ZGimfoozuXwuEfXT7U80Z2J+J0FJh
         tsk8aMPDKP+RSOblisOWXP2tCpwTRHwyHWGBs/rooZOrRjZ/NFzpl+/0MHWDIjrl79PR
         1wszxE6tXJbcgCOW4syZoGRroFArPoFcIRgB/aUjHkjQUFDEOELpfsz+8Eyi4PNr+jyO
         yUapTf1sB7iuya/4cFkFfWgpbyk1dpAp++AAPlR3lS9ThOdTSYPI9HUB/ktMyJ080W1E
         ezYOWnyPbK1OES47gsFbl9ZzGpOb8lfISvEVrykOQzRWTf+7NjNzZdoK3ZspUDztUFLD
         l5/w==
X-Gm-Message-State: AB4q+uH/EKuYxtt6k5djMHUiW86Vp5/r5vvUBPOO8d0pG4dygjpUHZ4Y
	mkekk5LIwEfG4dMlFriD7PZBiCjNzMBd/m8PQPwoEsQfbamQKkhn6XF0gghlY6SE
X-Gm-Gg: AZFdTZdp93q4f5V0zjjhD4pyLYLmxnw4OzGgtJioQ2fZgZWQThmMoDv0sgLPqMn7xJS
	x50318Aq9XxONaWcOIvolPAm2zTZ/xzRD1NyfHDFVkmEWdOqQrfdqlbgfCjgZ2IjxqT7A5uRz1H
	ftwllJTMtX/3LjObPppA8XSVekl6vqhrgNA8BS7HRJ9Ar5h3UxgXID9inHRdLJblbn9Edo1N6RN
	HWXvp7kpc7Jk6C2LGQE8HdnobJy+utZYTacNOAQToWpGyn46DW1A2+ESoiBMqdsjBSWFb2aw3ZA
	L4OlqsYrWn3OHcpKKLI0xeUywBkYciDGde8n2gP4QesEeCF29WfFUIhijxWlGk8AhqM/tGT9nmf
	NuMJI5gn30giJPBoZ63RQPAMTZK2zAxAPDZMGEuPjs4Gz2GUI21uvBufNeI5HbfNvqd5Q91UmzG
	PM737QfYPuTu5XcORfb7uOWmj9jBnKciQAAcMZHXnHsbmSFP+l4WIC8ojiy88ncFYJGzBr8D1v9
	9mf1FIRSVmRW+f545fE4JA9MhoxH/XYci08Wr790Kv9FY0F91GVuCdmhsPXORzYDpGqhEe/jPlV
	Kzao9uXxCQPUsOuFxOyWGR/SnZs=
X-Received: by 2002:a05:6402:c743:b0:6ba:201b:ca31 with SMTP id 4fb4d7f45d1cf-6c368877fe5mr770956a12.6.1797079998184;
        Sat, 12 Dec 2026 04:53:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9de7sm106300a12.4.2026.12.12.04.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:17 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:09 +0100
Message-ID: <20261212125311.1494299-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_045320_941615_1CFBA183 
X-CRM114-Status: GOOD (  11.53  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..62f0ca8e1775 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,8 +25,11 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
-          - const: brcm,bcm47622
+          - enum:
+              - brcm,bcm6755
+              - brcm,bcm47622
           - const: brcm,bcmbca
 
       - description: BCM4906 based boards
-- 
2.56.1



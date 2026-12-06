Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331B9606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+I1SBsw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTmA9Zwk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=; b=S+I1SBswv+XS7b
	tbjUXEB2HD3edQjt7lMIR0bpfarJOBdAkoufXh5FFdKhaXEqIncoW906A7W8pm1kGtIN+HME0y/WI
	uuoFnpgsFr/dxPIjfrTPwi7ugQ6gJ8FQhJyaetAijDQrh2f9lSRKyvpzrTVZi/2A6Vt2pP8FNdwK1
	vaxlA2+Rdx5LPr3PFQRYMIMPuxdk5sDpsMKSNj9SRqZTp+JXLT6gP4EHInA7afHSvVZgf1mJ4nxmQ
	0Qfx3vl/C85V0+QFDwvnMiK/Tq6L23+ufzauawHQbvTmdk0VuTRFXL4xylGQKocK1qgk0D2iILktm
	fPXk0lWdPHf2oLpT0hbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1K-000000040IT-49Wz;
	Sun, 06 Dec 2026 19:35:38 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1I-000000040FB-1ZzX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:37 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso25340845e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585734; x=1797190534; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=zTmA9ZwksbPWTZHAOE2z304Ja7OTLou3wQTz+TBQeOB6RmoSfGvHEjJvvUdxuy0gbE
         8xoLO9BcN+Sp1YqRiuPfL1OW5GJquwIDavmkKq7uXu7PwqR4hHm0cT9tfjPiEYsHnzLh
         Kib4WZx+UhyOk8EVooNz8uYxyN/sR60xHAJClBRTk19GgWXRYdhzZBZM+W2q9VGGIWSF
         Tk00IC8d2bRENrEWDwz02W71sDWWsM7e3PmDwPpXLItEqPdbxedizWe2xDEqRr4D0uJZ
         rtwllqAwv/FilsqFaCXhqUttHR9KDkW0zXgwqeaFYVThq+RjpsicuetceV6Yqpei/VDq
         FYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585734; x=1797190534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=eQ/njIUTM8m2CNGl6QQStxEM/QD23Oy6IS2x+drRUQTbfduktNkteFS+N/gJNjKmuW
         7MKRbEAUyx3iDUjpOe8TZIpZzlG2tlDX17ThliN8gZzi9CBC6MwBT1E6cHx5l/KkcSSe
         pPF5KXXmiwHkbM5OYT9ZJSco9RZ3ZISdyFubDf4j5Uedo90/qdSBQZjloVBzXeW8MKnJ
         5kv8z89yP73PJXTxlkbFPxKLghNbahxwv4LWwhA3KO/PMh/ksvH9iRNv71YfsjpdSF0r
         LGoZmgU5SAZmQs7QDy3ZREJDhBFG0ctoPc5PUFAuVEorT9i2kIWqz0QVWkNEo7CXOpYy
         hKVg==
X-Gm-Message-State: APuU4Z/7PSfRipoqFrimU/AaBEntOWD4rxOHT0BpZZD8Q26ofAn5seRp
	V3w0Ny/5lE+WgK3uM/Dmm432uHjt8f1dK19dAzpw2RyVDlRttRpjAoZ6gqfwG18J
X-Gm-Gg: AZFdTZfxDwreyTaiVzidxEHewfam1H/BB++heH7y5ttbMKQwLDDtc8JwMizeg55I8ND
	O/9FpHTNq4xwS523YYZZhVGHKe6meiB0jq3Z4w9OsGhv5/COQQOH1xNrAUA16t6b21oPbD8/R6u
	wuA3Oro1ESff2Os0fv97SiZAR8NPs0GhmFBmH0bYH9dk2BW8B/QF8MEH3HMtlfgiCPwaPFP+G/k
	DIU3K6PyhEfekWEksdFORD7k5mJSOcQSsgyyfyd68ZKGsfLoPTh/yE6W+sBzpbNvlvkXKTlLbM5
	4gWxjxC6Nl/aXfDBbjwVP5P6JY3plZua4R4V4t4TqHMKWdDLkPCUXmu9TH88JtVDWtfWfl1zmpC
	b2e5GPPXgf/F+9MuUW75yV5GHy3XiRxPYrlyTfv6ms5RFa2JBtBT+OB1oJVlxt2JF2j3l8FIc1k
	mEck5FamMffRxZtuc5fpRHlG17UDaNgnLGHhy7Xl+7pc8VsNToxM909YWRgkn8vJf31AtxOeKJJ
	Yu6TiFsTjvCdtSHdOOlHRluzgMJCKloj6vbea2/eQId52OLO1iPSOB8VmW02HsXxFxWkMqezqNy
	hRfFSp3Zf9BaI3BhkfD6xi5CTA==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr172983005e9.18.1796585734369;
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm18612109f8f.34.2026.12.06.11.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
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
Subject: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sun,  6 Dec 2026 20:35:25 +0100
Message-ID: <20261206193528.136838-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113536_428174_AB53CE58 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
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

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..793b1949d41f 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - brcm,bcm47622-twd
           - brcm,bcm4908-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
@@ -35,6 +36,9 @@ properties:
   "#size-cells":
     const: 1
 
+  reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml
+
 patternProperties:
   '^timer@[a-f0-9]+$':
     $ref: /schemas/timer/brcm,bcmbca-timer.yaml
-- 
2.56.1



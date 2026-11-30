Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0DF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3l/8x3E8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2XjlaEL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=; b=3l/8x3E8MC1X+J
	n/VZLVOl6ggU3KFCen6vCo8b7vjsqgYLyqeyWBLUxPYQYWBRP4oZ8wp0PJSrC2SdeYZr96iETyqa3
	t3fOXbi3JrP7D9oBUna+eZm5zLfwt0077CrQuaRkvK4iMUuPBqP/q0fAhVqW+IOhDcU4VBLvQHN+g
	kdoEiJUh/r95EfZe0jlxtBxb1MU7/jlQzYfAUWJfWB6/1HZ0x1cylOL7WdIQY4X58bVNBKSBgclBH
	b4y+ize0P24uCnEWC4K2tNfOz3zkpA+rWMcpcjatWyuPX1bZNw2BFQb/wGVUE+2bXGUx+IzKoOCur
	yW5z/GSir28zDD2cuFrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXujZ-00000003PGA-47V1;
	Mon, 30 Nov 2026 06:19:29 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXujI-00000003P9e-0abW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:19:17 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-14394530ec6so4770242c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019551; x=1796624351; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
        b=f2XjlaELXrVHB5TS8RCmF2oyn83ybGdNJG36UHW+lJQWnLHWHDb7oOIzyqhkBx8r7J
         yXoe8rj91VAbQvVMWR7M6+9UymFe8087SA9QpO0AExAfNlg7hHaBE/SRZJi4FDXL4nf/
         DHIJ8BObdPsZVoJ9U/WwJ+jAUwNiMSs9teRvO0HADsMt3YeZqDUwFH+yvxeO7oZp++x0
         J2XP5whSbQq6xZSTZVxfqNd2VfNZ8LrdVuoL2rYuYVnfnZoPaYd6bt7lDHYFHq8E25xv
         Ml0opxn+HHVaV8G/U+V6HFDUOrNoy3K46Xcr36HLvC7FipcaS5bgqEsTDI84AU2n9VlP
         dT8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019551; x=1796624351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
        b=XvRwtiYOML/d6yRTYE/5e0NfppZuqKfHNIXvu3LHOthLV7yCNZrj8Y77LpwknQNmBC
         25W5G8MC/vn06GZmzMTJCddzF2HqkTQ5OhYePANGgOAxvfD6KlmM40vPlW6MlejIsoG/
         +vQPpdG2QXn5K2bBG8SEayMtixEe57qK0ycM0bDgEQ2AQjE7noZHDQnByBjtLHemlfBd
         VqmV9W28eT+V7PLPoooZAjonxwXezzHJbDRBzVg1OEtrt33FeDrlHqQOb1ZdTM1dCmmx
         2K7bWPy2w/3UFRFsLjiYPL8QjfAhTkKrtd57Ir1+XM+75UtdiWUiXPB+fRki2pEQik1h
         Gchw==
X-Forwarded-Encrypted: i=1; AL+hErE9YyA8of4Um5OiDYi3vpY/QY7WwmZZ3AcUtDFtBJCTttw0sh2bcwruUtyTMFi1tbEgtmH+euEb3StVqGPDuSAO@lists.infradead.org
X-Gm-Message-State: APuU4Z/d+AnI43e5pilmcF9mBkQ+QO5ZGLVKlCelGQYSs7HnlMQVrvDo
	u9io1jGMwKmmbax0HsQzQaxcgemmtpkgWE2/qw0CcAsoXgXiWCgcvnc/
X-Gm-Gg: AZFdTZdHe53DHyjKAY+LTbu9X5XlIZfAv6Cz3T8bNkNCbI0KR//2y0Qeg5I3CoN/Nbr
	9XivqLM+DsLq8C7xjx++EedVSnMDF8f/45wT7i4xoAZhN1xmUia+vL4yCDiqz6BpiPaUo+0Avmb
	4zzQr0m3lTPhZ03aFlrUJtirmQ3KC3lz2MszGR77kIYxomyLUkWVt+jy5I+KoTu0r+O1OFYyplq
	WbGT7wXIy9svAA7hGoQ4Uc7cEoJycBltF7BwbGDusYzc/+wCq3AGEC9YxaEck7jG4GbEO+py6Q7
	PjqNiqhMZwcsotYWxjK6mzyIUtfUCpMQ9Wp+mWJyZ5ONioJHT4ifoYnwi8tylCzaaSVLVdvqdGr
	FTxs1SUKjwaNRhXlEeVw2/0SGiiM1Ax0c/kMqLyIVqNPayQj9f//JjqE5rtxV59kaPCessj53mU
	AoXKJTEK/A49FJlhOiGYowg//kbqEN7W6rmEPg1zPvYyEeI0nO0LaPJffG4xkEVMAUB7zD8kc0O
	qFgPaJK788oLxR6JwERtTVRqL35beur6YlxXjMPMh/jrREUckQso7wrVP1HSVbso/NoVjLyNmA4
	W5g5BavZ4sXRt3L1SHLeAgwH4hQDMfjlNGw6OYwm6dI6
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr45651161c88.20.1796019551049;
        Sun, 29 Nov 2026 22:19:11 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:19:10 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>
Subject: [PATCH v6 2/3] dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
Date: Mon, 30 Nov 2026 11:48:19 +0530
Message-Id: <20261130061820.66437-3-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130061820.66437-1-dineshkumarv85@gmail.com>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221912_663105_887451EF 
X-CRM114-Status: UNSURE (   9.05  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dinesh kumar v <dineshkumarv85@gmail.com>

Document the ADLINK LEC-iMX95 SMARC 2.1 computer-on-module
based on the NXP i.MX95 application processor.

The LEC-iMX95 module is mounted on the ADLINK I-Pi SMARC Plus
carrier board. The compatible string "adlink,lec-imx95-ipi-smarc"
identifies this module and carrier board combination, while
"adlink,lec-imx95" identifies the module itself.

Signed-off-by: Dinesh kumar v <dineshkumarv85@gmail.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index cb99fb74805b..9d3464da4dd3 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1577,6 +1577,12 @@ properties:
               - fsl,imx952-frdm           # i.MX952 FRDM Board
           - const: fsl,imx952
 
+      - description: ADLINK LEC-iMX95 SMARC module on I-Pi SMARC Plus carrier board
+        items:
+          - const: adlink,lec-imx95-ipi-smarc # LEC-iMX95 module on I-Pi SMARC Plus
+          - const: adlink,lec-imx95           # LEC-iMX95 SMARC module
+          - const: fsl,imx95
+
       - description: PHYTEC i.MX 95 FPSC based Boards
         items:
           - enum:
-- 
2.25.1



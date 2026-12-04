Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8B2606A697
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xao6/p5i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUiX8O6u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=; b=xao6/p5i9VP79R
	w8YPha7bKBk38qPkBkjiATR3AqHAyFdHdS28pjsKAs7wS/TN9Fvxde0jLkiVLjGn6czuQLSp2+yvq
	Tsh+vOl2ua24rQJ0BcrZUTL0uXIGWh8hyzjGedjZDq8J5FuUO3fdBby8hCZnNs3ELmbFIZBuV610p
	ixmd4Ge3EMXMAUFbJoVCsB++B+SwES0ucGH3IkloFAWUIm4npMEvuHtEvblhWm82MhNpxBZbHo/XI
	x3NLbmMzY8TJPBeM0X1X8+qNJCknsgNatkVZFqfHS8U6R8cz7+Lw6gcEDiEJiTS6+kmxTwKJCllbt
	pse5CilAnSZRU8K//32g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHe8-0000000GI1p-0YlU;
	Fri, 04 Dec 2026 00:59:32 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHe5-0000000GI0m-18uM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:59:30 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f04bea9a93so4527735ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345968; x=1796950768; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=GUiX8O6u6rwheVg98MXeHv/2ZjZoejroST0AgKkw3caXLuHLCQAufSJqvn40I1zf2J
         XdMSOP5eaRTxtTaiEq/j7IrrqRutplptTh8wTGn5Q+JPLYqU/Og+VzgrmmrDB++9z1I7
         vqrR9zb5nThhXCuTBHLQYqeA6oStF6c9yRKwO/SbM/LqCKX4j8YB5c+TdRkARuajFMX6
         lz9LsC3MAggeqdPTmVjURFEladKMt7PeBeOxv/F/3uuGqhinSD2XK9I5joSjDKaqaScE
         XPS50s71wuwAkLzoHZ/VJkObsnj37j9isZgAnl4VDMh+qAxt02b+rH+JlOG0ZH/lm/7o
         lObA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345968; x=1796950768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=bsPfY+7sv9YbUijU3/2kPDkNVZv4/bbIf/PeL/V6jBmpV47akMNmTY1hWd82zT+18p
         cvFVh/RFopX5nAMc/FSshLKKlJ6usL/ZczsdFQHBm7ALvIV4GQhBrWWZ911pmWD1yu26
         Ihym9YiLTfcxEevYWNPOt98a3xw3qyzEkC6rxfjnKB6LK3uKM9Ot4sgjpAsXz6JCeR4o
         yloVOB6i15vzEGA0zjeU183Im0RiS0mQg/uMnDVJ/B9ejJMPIIVdzGnQtKjKDGLNtlxe
         pi3fbk1uwk7GZr3XkLasmAH+BrM0VHTmKzCE7y0EdQe9l7m/ew6Qj4ijUbqjxexN0cCy
         Qgnw==
X-Forwarded-Encrypted: i=1; AL+hErHjADTSSfpdOK0ID0QTrKNca6WKhjgcUaBTto+cspKkRBMs1NUZX4PvmQySrE9AOzVBVbbxUNnmObzUyLKc5agD@lists.infradead.org
X-Gm-Message-State: APuU4Z8WfyiQ3Ib/oNHad4UZmKutjfUi+KxyPM973yIp/pu+lqCK6Q/R
	oPGXZ6nzgeI1g+OjOUvgGsO0bOiYgqHn4cLMXvejL4SuWT5EtXzrxjpp
X-Gm-Gg: AZFdTZf3snePbgW1XL5AP1czoGbBY8OpYtQoBdFPESWXOI7oZdxGKoAciOnlGkKGnJ7
	RqpLuw8HlWdFgD+iWOuU9M4J02dTCekDgfEvYr5EASe66uSdsqPB0cfZ7eM/lRQ7Qf+sLq+7cV+
	0/nJMWwMOWP3B2WehzJBMp+VeG9i3KAuvWMB4Av0Nf8PL7GxzNspeHWojmqYr0Mp7eZUfZzWcq3
	+U0RVhk5bLneDjR5PO+heoxDKpaB+zag5MXFACgseknYDHOJJV2M0xPHJ47ewxWOwt6DyH3Z3ZX
	MdFCPY2k9XiTRVdyJKMCZ+H0gKz/9Hj5I8y/sJLjCDX4Vz/ZaGJX5wO5674bRT5WrNg1EEpgZps
	z7eaDsNeN6pYWrD2X0+moBomzr+Pqs+SWrIY/l/vMxoEZ/BE6ORCkSATBw1HOh7Lxup02NGqxty
	8Pkyj7c6iXe30Tu3x3ojey+W2TarwFgQPrYGdUPthT5t9+r8hYIh4G3v+A6lZkFynnT0/My5Crz
	93wBviLpj+cr2CCNDh+JwIZmdJO2JRu+yxWPM2pmTY7nY9eH8CgObqRKTZvPNPW7ymeUiwb0tNt
	kAHAwbrzcH/iXR/FVUAUTpFhUSRXstqciXb3QQ==
X-Received: by 2002:a17:903:2ec8:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f1ba23c31amr2760695ad.57.1796345968356;
        Thu, 03 Dec 2026 16:59:28 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:27 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:58 +0800
Message-ID: <20261204005905.29740-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_165929_312984_24D64183 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3



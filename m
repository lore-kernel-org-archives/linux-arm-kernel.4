Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7CD606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tUf4uApT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA1founm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=; b=tUf4uApTlnoVB7ICV8MgwQ2nzq
	7tGgofRBP8GQ4sCtqBcfr188I5B1NYTEXlgsxf/oINiH1PzQbU+CLCwNkVPM/FQoh/246Pbe8TWg1
	ITV1CfMy4nAixpCh9SU8xoPWc0W6sYxQiK5+CEPWurqg2wv8fm2lp6g3RPKMmVLVBf/ftsesuKnWV
	Q1Y21L5UnsErH3+BtXpBfShBcVVgIcY5k7kjaWFK++IrOGYuDB72HCFJsxOcID9OY1brOYGiiknYo
	uSsuu6fwn41/LDmgOjW3DvvNFCdh+Y39UafZfIU6tIY2iCiJF3G7ufd0tcGUUpaarTjCfXrrrawuL
	c2wJkK9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBX-0000000D3Z0-1a15;
	Wed, 09 Dec 2026 19:18:39 +0000
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBS-0000000D3XE-2awh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:35 +0000
Received: by mail-lf1-x131.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso851820e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843912; x=1797448712; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=HA1founm4K21Kks8t/Nh7shFa5pEZG+Deo6iH86BTg9/rT6LB6W8vl0nCX9GyQLEkc
         DVeZIk4tjOWTbpBPP86u3bTj0M0dqPyY74oauFrFKqAv6q+IldMlZYsAn+tvU1yNpi1l
         1+/2aiLzmsLxJ8NsuxSRojb3/uPGNP38DEY8kQ59gi8UctM0O4eO0JCTfV+ZLvQJrAri
         9ORTi+4uFUgufXNfMkg4+flNbz+zOyXMb7tD1rQ8evI6nZ46mP3TRtn46u8oSGJqgLhC
         2j6z7xX2r5R69UWsMSzkmUYsaGPu7oHIz164I94e+pSXl33BMwsRM3xrJOT4dOK0I9+s
         5y0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843912; x=1797448712;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=VIXf0EkX0F0IXlsLkyK7JLdjXn9/GD8ZgJLGWg0Tf7zG5OKbj9zdkbA+u7/Ds2/rM/
         TEsn7mZ30P+emg67We8y2ZSQrvF8Otiv9wEvMkskcPTJH9ENKnx9YTMAlo03I0coi75v
         vapA+rSiwQbDc3IJY8luuwqkDPAGdOcxUT5LBPl+bxXt13RcliQE0hGCqz2dKF8JvRqc
         nTHxWLzuyENBwEXS+HRBSLxTE4gf2LsevndI8P6k774wIVcZ+JLF8vR+qEKIE+n23u6T
         +AsGrV7crFeRMQ9CZkpA2wjMvmBHqJBHOt1RZD52kHqVMRvcwD1YWUJeeI4aAGtPwaH0
         zrfQ==
X-Forwarded-Encrypted: i=1; AL+hErFz3yQ02uonOQB6+BB2AhjST31MikZbvz3gaOlIc/YF8AhhgYScVMIuyTJosyVUfJQHYcapq7CaMMIRGGsiHixZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEl0eYn/B0DHnYq2SKrr/2SZUOY7TUT1bkzKHrWMlMwwew5vhJk
	SJoVS4PizRjrmaTyXexIoMNIUR3CjrMxLFSRj9SwVnnDB64X8OZOwElp/rLmG1TOfEwS4Q==
X-Gm-Gg: AZFdTZf6LQWPUZ0SBuNs6pjxlt8Zl6CkC+2JkqkwD7c+bFhRDeSlzAXIHRFLKwzBgTp
	8Q6ykpAXSXZEQc76sRsgigdHAaJSWeKV3xlQybwox7x4+TlG8psFVBPpiNviIyjI/edkKt0C4yZ
	d+VqyLVkCigFWPVZ4xEeydrg81HEQEDAyYj6q04ww2bpJRk44oX/q0AEyEUzl363yozrP/ZKtwk
	qx+MvW6uvJPEKCSUpw0+2j6vl49qWBhiLp0svwb1kmojR1Gal1f8CKoxdjz3s8NDfeTrzbiG1OK
	AOTa4rLupMLpXYpQzMsfAGeUakxmPijwi9bhUp7Vx8Lc9J7IDDgx8mcu+pdr60J6JHMDB9TLdnl
	qz9BJgmc6EOnFIEtGgzBNRzktDeDuHh+ZAh/wTeLOmoUnAf7sAJFNpJfOx+0De2+3R8OkydouEG
	bDKvL30A5AkqhKYkjGg2kDQSgYaIoowMFzy/A7erxuNOd2Km0HbaUcojyp5dtBeYxjGJ5Vce41W
	uRhUGyvfXuMpIjslGXxGr+riWtk1FkZe42GGL60qEDfft8wDlZMFgg2cJIKkGPeJkBOXiKt2fkR
	d6ZbeKw73qNpMlg1Vko5lpZpsdzZHnT5pRjLDrEhukl4Kt4gIdM7Zzk=
X-Received: by 2002:a05:6512:6ca:b0:5bf:b996:d8ee with SMTP id 2adb3069b0e04-5c3b4b7290bmr928641e87.47.1796843912522;
        Wed, 09 Dec 2026 11:18:32 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e287bsm720460e87.54.2026.12.09.11.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:31 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 01/10] dt-bindings: vendor-prefixes: Add Securifi
Message-ID: <20261209-cs75xx-platform-v10-1-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111834_674566_B7B0FB9B 
X-CRM114-Status: UNSURE (   9.73  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Securifi Ltd. makes the Almond series of touchscreen Wi-Fi routers.
Add a vendor prefix for it.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..f1f764ddb741 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1499,6 +1499,8 @@ patternProperties:
     description: SDMC Technology Co., Ltd
   "^seagate,.*":
     description: Seagate Technology PLC
+  "^securifi,.*":
+    description: Securifi Ltd.
   "^seeed,.*":
     description: Seeed Technology Co., Ltd
   "^seirobotics,.*":


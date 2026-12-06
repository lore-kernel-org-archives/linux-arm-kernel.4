Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD6B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bPrNbjA9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fswh/aBg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=; b=bPrNbjA978zowv
	QF185w4w6FvemxvYIgzyymtS+sNC3ckyHZwFbde8a3OyOuGGYLBcRQ7vRf9whLIQEwYBR1JrXwNmk
	GuTiLsMCTRruvrJw0dzo4X15U55pdILDyIEVGohmtuXV4mhd3MCI4Q1Raaxw5dI6KNqsknrVL8EdB
	tZzs5kSKPV5ff0hPidP9fTGyqA64i8+evAOhbUKPWnTwR3pu5ai1frV4xh4piagCQEf5lOjxSqhWk
	gIzhS+EDvysrdWk1y7FBzoUAe3YgtvR+yFvMZ4pfTYKl5J2IfvLa0CKnxB235aabghIzIp32ial90
	RSdU3X71D7/eR7dWsIhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CP-00000003CJV-2eFr;
	Sun, 06 Dec 2026 03:46:05 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CM-00000003CGa-1PYh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 03:46:03 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4422271c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 19:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528762; x=1797133562; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=fswh/aBg2EVW0u6037Jp4Nio4e21j+r3+M4OCZJSMbThZFRyy2motZtK+FVdS0PssA
         vHBBZTPPI2Ct4TcpXMua57siX6flqaeUPLtGtdf1X+OiFYPFUSmK76HXqVBJ6FO37rXR
         KNURyiXCArit9+4YtbhBbKyRehtyDEDT4kddgUCwN0hzBiC4V1XWntJWwQy8UbuhvLhe
         rmhMaDgrnxw9GirXXDO34ltkzXw8+2AcyYcEuXm6rJ53NMitz7aIGPjukdWdgnTZUDkZ
         6NMWKPEhIkTmD8iJBN/UeubfZgxGzKAQvQQescoi0+/HCZRkLlqOrwjkwQQIffKWQA52
         EGqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528762; x=1797133562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=qndkLJxKS/wbOozO1TCPZH9VxG5903j/0SuW6qA+PvcnP0Vsa+ZYLIlcGSRxOJhZ1d
         8iOnTK5/+KvruG1PYbXX0DNsqS5pq/eJYsTH4v3YgA9bGfpCl7h3ylmr6XJqhsOT/pwM
         mtt6T+sDhMoVNgB6GZyXsyv7eC7ok997H+/wpGcJJamluH35hbcjTQMgHtfaJ7y/IId7
         KdDUzrie8+25G6KxBDCsn+by/0t2oNDGaRGQmEOxmWoKtH84QevnZAuDJrTu83xKdFtR
         tykRKYpY9EjnmYeJSmsoSIZQoQmgPbLrjsJcupXLy88Y9J93isXaceT7tPtd8AxVni2v
         Wbng==
X-Forwarded-Encrypted: i=1; AL+hErH2UxivaBS6yLAM/Uc7u2UfLXsDPFfPD1R6SOcQI0rk1xSBQUY5usS7cJigk8a0ANN5Bgte3MGsSpTVlu6zUsYY@lists.infradead.org
X-Gm-Message-State: APuU4Z9IAcUOnge2jNjXPWIBGryRWYgFOrwVZbJugL5jtR5OdrGzrfZe
	G1HcMSU/0V/4/dU3EN3hGdr3bZcOyn4KsrlzeC1oSL8UqOGm4HtMWSkF
X-Gm-Gg: AZFdTZe5vLuMJRk4uscJNwYyINKlo0PMUQjtkl78Wt2mhjWmEHfXu3FtR4amdwphUCi
	/o70R4R4ZY2qiEUJx74+eLyxSoZUgjxK2eUvYJ8PBLjJZH+pWgRQJKxcAHu3I6oUucH6ZeQn6wk
	+5LJLXlFvV5tXsVNM+y20JYto5Y0tyAGxSoeTNkPlVCmcCgdGIIZjWnNx/HxMBfYiPF9S3KicOo
	Ny8f65MfkpYeBL2GfKRyVacIyb0jb0xL6JwZ2hF8VP3HCuCv1VwIC1Vf/ymvr2KAtqFosUAR1wq
	RxixryyLL80DNk4JRxuUEYiuOMPL0Fk/o2WrkJ2Id+CVpISFuVAo+emI5k34N8jYNWwyIqKbf+k
	nLRuqVxoMxm+ea8VC9c5UDj+d0y7pEN3h7D0aK9wcRn5Ts2jGqrWeRQiSuybGQhyEhdKgn69yD7
	wOkW/9fblC1cMFjCJVwUBiiFLjX5tsZ7fhTyMVYc5zic53QWlq+pE6pb6P1sOk/ka/5IcSdgZyi
	/Cbtxpvl0qLCUNUU1fiDWwE9My8GYgkzO+E/52ZOd9pXxzUGyWAa/f4OVOLLkVLLdsvZyUgjjZm
	1TYrBZyeqTmREQcJXxDo1IFAR+1gzTZ/uhmVDtg=
X-Received: by 2002:a05:7022:f50f:b0:1b5:bdf2:e1b1 with SMTP id a92af1059eb24-1b5d70e8badmr6141574c88.22.1796528761585;
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sun,  6 Dec 2026 11:45:44 +0800
Message-ID: <20261206034545.183825-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_194602_384554_DC4E3CF5 
X-CRM114-Status: UNSURE (   8.54  )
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi


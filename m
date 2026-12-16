Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7850D606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YGY/OpE+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtFD5f37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=; b=YGY/OpE+nTdCDH
	EXFGKdEtiN4i88khaUfnIubNrgwEOMOMyJK1UdsWAUO3IuAe1xUBRK97QVl2uPsy1kg9ylSY2KIlW
	JBeK6FbA7Q0ThzYJeVtXRXQBNWhu2HHSJZ6Kocm57UJLb/GrEB5kisfaS4fu5h5N/S8KMsbbZTkBI
	m3IwJq4u0l75T9SYvvSWKnjti/f4GbSqP/kaTU+TKVa5V+otTT5J5cciZQKE7rnVjKDvQes1xYAjt
	ewvHZF6apUH06KkvdKKcPNADX1Sghe0K/8Yv8HflBWd1Dh6pmIviB2KWanijVO6q46wiVCs09hu99
	pnz/dtoF8osUNeXV7HQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwt-0000000D4N1-0nHR;
	Wed, 16 Dec 2026 09:05:23 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwj-0000000D4HS-1nMk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:14 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48dee593f18so1284899f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411912; x=1798016712; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
        b=HtFD5f37F0jx7XplozZJigdswXLk4hkxORuRoYwXafbEIfbn9s8YL83VjbSdzLfD90
         zE0mzn9ZSp6+eizC7yvo4dTH4gBD03OxVI1Vhxkw0uXDyBAkd4I63je/WG7q7Vsmpdb9
         koyxv7iL9E5nXomZS0joVcV1bJflfKucUift2w1mAhDP3CjE3RSi4oQ+tj4oIpNIPoS7
         ITx9xGmwmb/BbkCAy2ZjXiihjsMfxn3hBz0sKC4OSjYeNYNAYnxIOpScx5fUtlPrQ3Z6
         xJlyq3eDFx9qQ9MyC1C1tCzpT8BacE3xTsvgDKR4IcXSKDiZ7OLJpFNX/DmjegDlMA1E
         fQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411912; x=1798016712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
        b=Df1pbY5z1l5hcg2Cs9/6aNFkgiOgZbUHoxJ3lkAOeztKZ2TnkcpXyPbcRH+sHr9zGg
         ga/5t5IBB6kc3Qvl9WX4hb8+yRBfbfaAUnuzyWeXJPEFj807Au0iCe/AbWq+1NtVYYDk
         d9sN3QoG76pxuCxTrtZB9TvGCGpNAao6NcC3M5lFEBLBIhamYGpgUmvgkEu/jLqjGsvM
         1bxllRuJdw4ZIUybIveYMI/H1x5u3cKSidr6wdPKJHR/5pPfbLbWNpqblJA1FOmdlfBS
         Ll4TYFSE+1n9HZ9uRqRUK9R0+MOSxAWvaXaQRSmsk1GREJudpBvgwsckKbqIRP1+DPbJ
         kr7g==
X-Forwarded-Encrypted: i=1; AL+hErFTapoch0g5ghUnce1QVMIx4GKIt2I5pwYUwg3PXNKDCSRQueSSK2ycUVCzHkIGve/xD4hwY4XpGuWPUr5MGQ/P@lists.infradead.org
X-Gm-Message-State: AB4q+uG8IHchDm8gth4JmGNip4KpKYI58B1cWPQ58++H5KPVEcQvD5aT
	Yb9LJQrDGYBpqSAKyYYNRZyCgXuNI7o/MDV6u6DgTkWdwhcLMwEaKlYa
X-Gm-Gg: AZFdTZcPr8CvIIxocHzNVuTLsbx6ybsZo8kZn7hOrtIRjNzkOtFLbOpwtKP6FzKpsx1
	n91vpWXJJA4Gos1O86oXCFdMcR/7ELj/G68XI5x0iVepS4sjdDEbu7HSd5AOM306alcd7VUvos5
	O0BBvhpBf5IugacITkslN1rEDoVk8+ovQ3idnazlviQXjCNplhNSlEVod8YXY6kEfoHDQnJ/B9K
	QVVjRmSp8bkLGF9SgLu7nTQdT/PoAAOsSwtnBo136/Uop6K+ZWh/oaiIaPnQhTavyXrKzu8hvkx
	HkRw2AfgUgtNMdPItdGvNosB37mD/MZi+dxUpe/6+OzVjq4IMwFa6HfmrxzgVGspJonC+pYuiUs
	4iLDed3EzVtC09Q4hwxJAi6PbCOVHGzvSJSvrDUGtqjMheBelK2D12jqWJI5dEgFGuAVS+BmLLq
	9+s0xz+PyxtTh5b4TzVtsHtxUGDHdDGIkdbrsJ2aaee6sJtKigK1XwayLk1D7f+ZGTL/OLm8nHI
	DGHQmkRxt3Egbui3QIhjd7VgNy5xgFqo/n2BBhmJfMJsZqwrWkOe1EagBc962lm7PJQWmRGolFz
	Q3/P4Sc4ns9xsAkRTsrCkhe4IQ4BPVDciGvocF0r8SfH6DAqui0HcfZAKFv7Hjq10HsrAsmHg4I
	=
X-Received: by 2002:adf:e00f:0:10b0:4ce:d427:e217 with SMTP id ffacd0b85a97d-4ea7f856b28mr1977569f8f.54.1797411911395;
        Wed, 16 Dec 2026 01:05:11 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 4/4] spi: msc313-qspi: Drop the include of mod_devicetable.h
Date: Wed, 16 Dec 2026 10:05:03 +0100
Message-ID: <20261216090503.1033030-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010513_474004_5927DAD3 
X-CRM114-Status: GOOD (  10.66  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<linux/platform_device.h> already provides struct of_device_id, so the
driver does not need <linux/mod_devicetable.h>.

Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 0c435f0a9dae2..097a56988d154 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -22,7 +22,6 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/minmax.h>
-#include <linux/mod_devicetable.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/spi/spi.h>
-- 
2.53.0



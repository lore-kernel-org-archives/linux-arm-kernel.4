Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0D7606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 01:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gn1XBaXa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1oG+8nM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=; b=Gn1XBaXa0HAJoxg3pREI6dBH56
	gRqBFIsaRz+PRFTjGO4nNb04yZJPhjph388Mkmyulq6iPCyHdyU/XRujhzvMererC5czNJ6BwQJ7t
	3vrsCWIhpskO8oaBiV3fCc6GMC7PF2StBEQrjIzI7Yv8n8HaIkzeBAZMK3KkTZCNs055SewYUBkw5
	449bw1xKw/yyXJKAg6ySyhSA/hutXv0obUTZYg272ZM33Zwg0EL+i35+vI6DPViHB4Xp6X6qHuO2c
	g73IJ9xdpVrTT4ZpS8KKsRziyJaJzCkvBCW1i5ljvRTfOd55oQyktKtfSfWq4+44eo41LRkErkkIN
	dmw772Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LZ-0000000FUpC-450u;
	Thu, 17 Dec 2026 01:31:53 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LW-0000000FUn2-37fa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 01:31:52 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc36889656so1596765e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 17:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471109; x=1798075909; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=m1oG+8nMgxD1+77osVo3IIPwApKV2lT2N7aD7OKPMRdaM1bW0BneByhtyKhfAg4Zue
         LJ+EBGdBXcOe90vMeab5LJNNjbM9OyxgjrZ+EFq5sbShFNnJJv9oaBSc/fROTwIwtkRS
         i2nXhgJCJqdRqpSi51y9LhkIxOKyGRjQ5qnmHdrINMDoW1Cqv3uJWBUfMfTTR+29iB7v
         ttUqXPS64ejCSkw2ie/hlvsdZWruVkpABToImaICJ63jtQd4VwxjHZBtLqgpIEFvOut9
         +Ngdkami11CXtJeyEVlkWSkCPgCasulK/QRvsC+0vuSaGqEXaiO+i3jpjO2hPfpkS13W
         ZQEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471109; x=1798075909;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=odQq6Vc2CK8io0CiBwQN7PYH6ZtNvaqUt2LP4yDUdpyYMk2pJf0WUk3RNU56SCEvg4
         iJrS6P3TAJKCP97FB9b1tz2CgLFyTm5BDTsYb/EYIaOLsbooGRjGhLPaYUT/3J75i/cx
         FP4XLilf1FTliRVhDngALRxyfhUBjcNr7KUPTSMD1HH+hZRbm5LaXO2HfJknbX9APfwE
         CdjhGoZHVIUEQtWuh6UaQtJIiOjOc7fUUm0UF/Ii7ZBNQwtaw86aGJMDpKdY7x2ghbS+
         2Yzgyh+bT5O+jaU/hZ8+Lcu2vl1SvFZPF4JhfPDX2ALpWd5ibmB10hvG40hMQLc4RJ12
         6JkA==
X-Forwarded-Encrypted: i=1; AL+hErHb4j7kpPcUW4N2SWZ8xBThRiS+hBNJQksvjzwBrZ6PZYQ32AyLnXp2VEj/MxDNyZILhUfAkoqDFUbsB3Fu4Jim@lists.infradead.org
X-Gm-Message-State: AB4q+uG2QyHNNF3RvjcdYGMOo6kKcuJxJvynISPHKOnwS/8qmk/MYLNZ
	8/egU6H5vMXG0D4GV7ZRx/Ge+tV0W/YOID8oTt15mP+n6XhgZL+dMw9P
X-Gm-Gg: AZFdTZcIItBDaaEhhaEEK3cXSM+lOmRjz2asgUt+HoF6QioKWsetX7xTVh+KyoJkPmS
	Ae5v/6RSqtFmCVjYkb2L6jlPN830NuLScQw7ui3Lew4dNiuzmbZqkxPByCoIwSJfGvcZVdlEjG9
	O+jxhoQzv+/EmEjjHjaZKMtKv57rQzTHvxPfhCfcAQh6YLyY28l3F2DNZ+MpKjUxlJ/5KMhFfOB
	MOoS0K5AT+inW8zq6yVEZX+GT/QdS74pvZmdmipnz82tlhFGRAXD8tyfQrvVszJ/VblI5uxe+YD
	B6iCAQ/BthVm5nrP8Z0ejFzhthflwWk88uFW+N27Z7nu0OYviqk2Fgf1CXD6wPVVWr75MHwcuAw
	77x4pD/0wpOcUzQE7pQ5SAxm3lnbvqxlUrp/dPKhAwvuBEoVRi6jN1IycOYfmPIBG5H7KfaL1FE
	UWhhSajKV1A9+BjDTs5Mb3/9mIFvgnlBpKFkZgd0p6uZpAiaAIEqLiibHivy05LOFpwh0SIgXXV
	2c1qhJzJ2cHRW0O03LjFqJhdVa3th/UuCDtqPUS0ReGACHspnWLP2sASo90t/cWwBitxDaTUvF8
	OOVnH61qWZCUKZw6qIyvZBY/q27EVT7pZPbO6peX6fL4ob4660js3jv14O4EYJglRnfOkCL/EwO
	5vI8OqqE4TEy5jxn5dRNIOo+rZHdPQuIBg9vs8rV6Skz6T7UXNA==
X-Received: by 2002:a05:600c:6308:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bd9e0df38dmr4416655e9.31.1797471108750;
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Subject: [PATCH v4 0/2] Add USB PHY support to Exynos7885
Date: Thu, 17 Dec 2026 02:30:31 +0100
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDsQ05+EXqWIGJ3UKSWVjCkp4
 t0bdfm9xVtAKDIJ3KsFIn1Z+BMKLqcK+rELT0IeikErfat1bfDNIWWcxh8GyjMaa69tEtdu5ez
 8YDujPCmCcpgiec77/dEcluRe1M/bEtb1D++HH6h/AAAA
X-Change-ID: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_173150_834848_AFC26EED 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This set of patches adds support for the USB PHY on the Exynos7885 SoC.

It was split from a set consisting of DWC3, PHY, and DT patches to
support USB on the Exynos7885 SoC [1].

The Exynos7885 has a DWC3 compatible USB controller and an Exynos USB
PHY that theoretically supports USB3 SuperSpeed, but is not implemented
in any known device. The vendor kernel also stubs out USB3 functions, so
we do not support it.

Changelog is filtered to the changes relevant to the split out changes.

Changes in v2:
- Use unsigned long for set_ref_clk_rate
- (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
  error.

Changes in v3:
- Add Tested-by and Acked-by tags to phy driver support patch.

Changes in v4:
- Split out PHY changes to separate patchset
- Rebase on, and fix compatibility with current linux-phy next tree,
  and fix typo in commit message as suggested by Paul Menzel
- Add Tested-by tag

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

---
David Virag (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos7885 support
      phy: exynos5-usbdrd: support Exynos7885 USB PHY

 .../bindings/phy/samsung,usb3-drd-phy.yaml         |  2 ++
 drivers/phy/samsung/phy-exynos5-usbdrd.c           | 27 ++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h        |  3 +++
 3 files changed, 32 insertions(+)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e

Best regards,
--  
David Virag <virag.david003@gmail.com>



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287FB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+0eIG8i;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGtW1SH1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=; b=U+0eIG8isFNonaj5ycZmgVOGU4
	rrIzlwCcX9+kATMx9uNFUKK1CGiCxX79cWCEoJyxzdfNqRIzxOmZsehF+1rgxDBgjVvwqjBN0RDRC
	rugXRJsYLeSmjR8n3V/TvEXHcuDgH0mo5NFQyKHlSvRljoznk1GKj35rKIWgpH2fKuNPMdUDm004s
	35S1g9q55W5HLXg82N56rIQuSH6ZPnMroia3rXoKiGNVHtmO4QxGYDGY4YafPudYQP83IX6YUOIz2
	df0oGV3xhcncG4aG+N/PUvY8GF0iDMOdFJuQt4GU+oTTE//PAJLM80geIJ7O0uO9iREgQe6GGdaBS
	99wqME4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIe-00000008gFW-0PvP;
	Mon, 14 Dec 2026 19:01:28 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIX-00000008gBk-3uVi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:01:23 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-574f8578e48so4593390b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274880; x=1797879680; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=BGtW1SH1ZFdCXBLU16hzoqeZhqz20XTxsnMLC0CGO8J5zfLm4Fr7biddz2Jrxc7OnV
         j+XY5tssHLQ2UsACoTUJRp1j5ffq2Mz4LscZdLCy8a8jRTKS1qkjkLC1zn+SMBF0HTON
         vsjjIFh277e7HP7BoA9jKg67hUQRp0VAmmJt9AMHHrTo0HMkPQVMdKTzuQ3U7t07nsyN
         k8cJ9f7C6DFyK+zvc+P2JPHyvpAoxX3asAIB7BGlrlHXjfaJjV5FlmjQJLkbKPDW11dZ
         +KCJO3g85oh0ZZ0j8SAPT0XC+Fx3Fn6Mu3J0zoj4O5aLoNlyoPTR6YnNE9ruDaos4/AZ
         0YbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274880; x=1797879680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=ZFx6kJdGuP/YaM+sTSdZgeOJiUBQGmj2e8MslV0NcgQPNMcjyzbzOlfiiBVPSxd6ni
         40L3pApzMq+OM/m/XzZDn2yv2R0Y9eFRSN0eNvUUDj4aKt7dYGIbhd8Ml0thqZ94kQdp
         Iobib9AiGfVoxpn37WGmN7X6B6xgThbY6kBX9x8Iip5hRWxdH1XBV5WgGkyiVFm1rpTh
         1jd6Ym3KpmLS8HwzdPyDuUjnWGnqrGlb2/jW3yJ4ElB+d0Vj1078QF+N1sVzYtu7v3iQ
         +Qc4JkTb0hlOuiQ8d0qcImUnfeA9OXGAPbHuOEMxg5eGePjQWc+XJx6hyZxIEIM4DX8S
         e1wg==
X-Forwarded-Encrypted: i=1; AL+hErEP0u6vdBstrAVhusi9SLPkwhdDWlEj7+TVcpIeSw2kHukQ3dyT5OLyw4VkHrP2/+YFvkP+JXCX4VwnolPRDvuQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/H8yJ6TqCQgyL1DT4vJgSEyVqTvjS22cC1CVvRU5alnclSRZA9
	EQPvNUliF5a/o08GyCqSgx7EeIaYqff3D7xx3hvoSe+MbUY207PkMXDmSjuqzlyqW3VdWmdyjtv
	SgikYYQBNjg==
X-Received: from oijd7.prod.google.com ([2002:a05:6808:5c7:b0:580:1469:65da])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5193:b0:56a:dc07:f216
 with SMTP id 5614622812f47-57fed857a3fmr7945361b6e.5.1797274880346; Mon, 14
 Dec 2026 11:01:20 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:11 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-2-irogers@google.com>
Subject: [PATCH 1/3] ARM: dts: broadcom: bcm2835: Add AXI PMU node
From: Ian Rogers <irogers@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stefan Wahren <wahrenst@gmx.net>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_110121_987718_3F10035E 
X-CRM114-Status: GOOD (  10.02  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Broadcom AXI bus performance monitor node for BCM2835, BCM2836,
and BCM2837 SoCs in bcm2835-common.dtsi. The two register ranges describe
the System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee08000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
index 39eea8ce1058..9976d57dfd81 100644
--- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
@@ -49,6 +49,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x7f35>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2835-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee08000 0x100>;
+		};
+
 		intc: interrupt-controller@7e00b200 {
 			compatible = "brcm,bcm2835-armctrl-ic";
 			reg = <0x7e00b200 0x200>;
-- 
2.56.1.987.g2ec0ab4260-goog


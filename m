Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046D2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OdtME9c;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EmNWJKpR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=; b=1OdtME9ceJ6nceTuUAxeWMvfrx
	/qKADQjG/y6ub/a1OMF69lt0V1ZoO0O+aipHGv582OHXVdPmAhuvOX6xuaX4dv5uzZYk4Xej8bo2g
	lK3JiY01WbSUS6Jg4asYAj+d3yr+z/VHpxp2yLX4LJ0QEbH6plnLIb5p/LqTxbjptdm+fZO2TZrC4
	Wyh5D4Xb/Hmx+5aqyPFybsSMqOI5ejvAfrPcj066Yb6zxnQMam6xboRt6qBUZq1DVyO//9ob1/o3V
	uGvDHZXCw2rEi77F/KE8U7D4pdu8lULes+CLiJ7xgEoZRsyDv7yaAWia1a3o08Fk1SFuBlHXjVLss
	qkJo4TlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIe-00000008gGA-3uou;
	Mon, 14 Dec 2026 19:01:28 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIa-00000008gCr-0umr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:01:25 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-38a3be03de8so409198eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274882; x=1797879682; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=EmNWJKpRoDOysTvPtE0rRBxTFedu83wSn+W8SWWjhzIkrkmDaFVbocVCdT+i27Ar3O
         P1flb1Ns8NbtdHZxqdR1sH+XbBG2xDAfvwvATKN8gLOt20g6rN5U1M/1Mp+myAWVhTlf
         spGU7n248LZcWQ0Xw0vzuov+Oz9iB+0+tYiQ8KBZlYttwSh1X/lMMRTIs2h2AVjwSUAA
         4eFTiionxp9RJ0wtxuzyf+ymBB0NOkXXukFnpC2GWPF5l4etkfRIFz7SdRwEJGrJmLK0
         gyu+AwVzRurgBt1Bd1HZ8yBbHwPRLv1J0LOiZ+ucatDjz2jVacgZSWQkWjzl+mCr8WYX
         4Gdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274882; x=1797879682;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=ZoqkZxC4t3duCTEbYvc8AWyqe/4jVTPaN3oEkWVb396YLGKiDzj0RoYN2NHnmJnJme
         gpc2lzbBYhNvQgi6maSbr3dhvKhRb5NcS5X1ahayGsuON5au8nZN3YFqIOt8qr/5uwZb
         q90pDJJsL07MSvFsysIYsmuLbyZszlYt7U07CvBmpouLwCGRcGo3n+0LEn8m/gkHSudd
         +GCVrKIMHPhXHViZIeju5z3pVaN8YVGXioILt8UHMaBO4ixnRycvwUoOwaHyPcBaH9HA
         64JHcwSx2ppeZzfjc41I+wPI3/W2fzEUy7ExxWC3vkFJpwHsK5nKfig/reBvnaPtXlY+
         5jFg==
X-Forwarded-Encrypted: i=1; AL+hErH/DVIbZF+YAVryAZjb2Tk6pJilCp2SM/xTQjFCae4Is2WsXty0zR5TrYSUTb4RVocJ/o+zxn9LB0lyXTgQdjjp@lists.infradead.org
X-Gm-Message-State: AB4q+uF9BZGSbJVmhD4DTCUKp1sWD5Hs1fOGBiImEEoCYvbPPAwNbsEy
	ZIEsXFWrQCjIGDQLjl5/3+3Ng3oJLzXLaAguDUQJEXJeESp4i142Ev0r2DgvDZnHYdymPRwCETF
	FiCTlGDNoxw==
X-Received: from dyw27.prod.google.com ([2002:a05:7300:881b:b0:389:e839:7f8b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b07:b0:386:bb1a:bd09
 with SMTP id 5a478bee46e88-389fc909177mr9245662eec.12.1797274882048; Mon, 14
 Dec 2026 11:01:22 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:12 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-3-irogers@google.com>
Subject: [PATCH 2/3] ARM: dts: broadcom: bcm2711: Add AXI PMU node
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
X-CRM114-CacheID: sfid-20261214_110124_271353_575D561A 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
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

Add the Broadcom AXI bus performance monitor node for BCM2711 SoCs
(Raspberry Pi 4 / CM4 / Pi 400). The two register ranges describe the
System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2711.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
index 5e3b4bb39396..f3111e562fa6 100644
--- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
@@ -106,6 +106,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x07f5>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2711-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		pm: watchdog@7e100000 {
 			compatible = "brcm,bcm2711-pm", "brcm,bcm2835-pm-wdt";
 			#power-domain-cells = <1>;
-- 
2.56.1.987.g2ec0ab4260-goog


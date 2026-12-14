Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B07606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQoSuC47;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=di7WKKIU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=; b=MQoSuC47gW+XY8/B2PcaVLBWxP
	Cy94FdyaiI9LZHCAC9HsdmxiipDbrK7OjIf9+Vi2V7E72XsSarMrIuQF8J5+ax9nGrABeoO28ySJc
	Kbaqz4p7yPyIIAg0fR5WLCYAd7YNmFk7i2EODWSEa5cTEDcDBR+wJjw8scO4CbVVL92g9PZClFXpb
	MxSLmiuk6Lbq/dzNCPZEyJ0RhhkdNKopMaGHQkUSe8Br/d/TQ14sxjvTV97r+iYh14ydupajtvtHf
	+UfcADYCLl981abGwbMjf4UltwnEo6ByY82kl4NHGGIAb0sCU51X6bdTDJoTk/YnsGdoMkA8QoVAG
	2xO5xb4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIs-00000008gNI-0ZOU;
	Mon, 14 Dec 2026 19:01:42 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIb-00000008gDv-3jsh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:01:26 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso508614eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274885; x=1797879685; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
        b=di7WKKIUGiDLOcaesJio8sHW+XxlrBKuoUK0l7zN+bHSYF/IDrukgYBAVEslqHC3iz
         R4CLxJmnOhR1zhmpyAb6zxVwKnUacnVjUhnYL7Arcmjy35errRESt3BQpucnvreANX7k
         YZm8cDdnKJN8JePtzUtyUjhEGyqCJwk6unREwaAmNRNoSpY3bzNZ/g3vZaLRU36rZudE
         IqWcgn1e/f+0Ty34odazNIOyFOUgO3xK6mZLjx4FfwSVt1qhCaVhXrchqwTcGD9A5vpv
         RTBxEGQ7yO7F4I/OV0IRyps9Xz7DjdFN+tXxL9n0KWWiCzHwzPU4DSZUh3hSQPCnNjEn
         axBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274885; x=1797879685;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
        b=WEjsMe5G+PvQohmd6kT+jz9DMoPYhTA/2hKYGP/Wghv4/x9S4NF1Fr2nz8IpnY+doC
         kNWLH7ZyMfeGKkdmJIDPTwUeJqs96Gw48s2MgFdImYudVAalQ4lMIeFd3n5G/MhKhgmN
         Xbz5XWoAvvcfFY30tbhGo4SHJQjLmuEFeVj8uWK+xnPlApYGySaXtrZyfkstOi9F+mNy
         vqeJmuOnfy4SpL381RH9VuwE+QhGnDcSAQwxCC28kCbcBfjYDzlXnh7oNLTsNxGK2KWC
         ctrHu/p0lf17Gggv0NwfRkZmuJPqFrR9LOdmih6bN8R/qOteJ0nglYQi2odtFZCwnOap
         bDIA==
X-Forwarded-Encrypted: i=1; AL+hErFBjdIuTBuUyeTCSnPQMTyBLx1nS4SPO+/xbIpDlMidsKnKXFF8Z8YvCQK+yBNKNhT1wjnpnWe223Ws1TGrFSly@lists.infradead.org
X-Gm-Message-State: AB4q+uHZnRY7q2RA1Mr/VPz9EA/e2/7+dE41EBVEog2DFNI9XWitKY9D
	PeXZMXGInhZevwgaeZJh7fqtw7LAvfnh9WF3eT7dVcxfCYYhfOMOf3D9svPoGhy+V/ksc4+s2eK
	FnwzIiC9wSQ==
X-Received: from dyvp21.prod.google.com ([2002:a05:693c:8855:b0:387:484b:dc7d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:818c:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-389f63a851dmr9155962eec.26.1797274884446; Mon, 14
 Dec 2026 11:01:24 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:13 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-4-irogers@google.com>
Subject: [PATCH 3/3] arm64: dts: broadcom: bcm2712: Add AXI PMU node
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
X-CRM114-CacheID: sfid-20261214_110125_937263_DABD4AEB 
X-CRM114-Status: UNSURE (   9.37  )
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

Add the Broadcom AXI bus performance monitor node for BCM2712 SoCs
(Raspberry Pi 5 / CM5 / Pi 500, both C0 and D0 steppings). The two
register ranges describe the System AXI monitor (0x7c012800) and the
VideoCore VPU AXI monitor (0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8..5d3d951aefc0 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -250,6 +250,12 @@ system_timer: timer@7c003000 {
 			clock-frequency = <1000000>;
 		};
 
+		axiperf: pmu@7c012800 {
+			compatible = "brcm,bcm2712-axiperf";
+			reg = <0x7c012800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		mailbox: mailbox@7c013880 {
 			compatible = "brcm,bcm2835-mbox";
 			reg = <0x7c013880 0x40>;
-- 
2.56.1.987.g2ec0ab4260-goog


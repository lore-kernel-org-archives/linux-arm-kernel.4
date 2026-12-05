Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B80D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AxBOi6Hc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CYH2xuna
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=; b=AxBOi6HcgTcLu/
	1mWdhEIg7I+ZVTMLo2fgyubw3Fp0X9vhHnf1GQjXRfebuwfvqM4OvTqrhJGTHFLeL6SOMFSb7GKtr
	DBhmUJmBroDa7ybnnvJklh6EqGusR+dE1ZBhGZJXYBVa3ZN5HAfwvso134TFQRAK6VoMwPS+nqxyA
	pRVa0+ZYl6s9gV1zhSy95pyER0Mr0oKqJ8lcaIfwIxWkuKSfxYIQYfLTDJE9oAgrUTe/MNCycudHz
	vEhn3+hQu7BAUbvdqYfS4omQO4IES/aDkjxE2XkODWWqj9LLVNWUNUXpEGtuGX6WORuPPgvqmE1+p
	Zz7qXXvh+L8w89XtES4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlMG-00000002C58-01Bm;
	Sat, 05 Dec 2026 08:43:04 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlMC-00000002C1q-2TvE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:43:01 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so986155a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460180; x=1797064980; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
        b=CYH2xunaKVhQZvnLp+YNljSecQFIoWrutlz83AP5DP9KSr/ZA1KZkOlmmcTum+Ht32
         nCz0eQX+Ng6n3R/tpzNO6ElOy2np6zmb+QXZJ3y1yfpc5INmQ+5esH8qj+PX2y+nVtco
         XXHSilB9GSY9YzLzKsE2GjeIb2B6jYTCxs7ff4edAk5pyRO+q2Me7n/6up/K6OZ2KNfp
         DgNfrLdcdqLHAfDaRbI3dg/Dum9/0oaHWCJCx8hCEJMIn57O3Z3fK+JPLCFbg+ybAPfn
         CYgNSkF4jFvYihlPb+LnEJARL3qGBIGInRsjyimq+sNBE0irYVtR1S9mDEW2qrStqk+X
         /Y3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460180; x=1797064980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
        b=QUTcK7Qiwvo4sQ/I8RRsImQ5jUsSnw4pXtp2gInCSvSSjXALS4MAA0qw9QoOM4SqiB
         4dz6DCEpt2m7vVmIRLmjl6c7O5RWoLy4eOvwn1b7D8fH4t3A0posblI/X+2gF2p+tIL9
         mq0nDyAZNnj2Kxt/ygxxr84q5/h3XxlrbdVQ54+KpWgOJmpc/l+3badNlU/0J/cxP/59
         RwsMWlzz5xqUJIljafUvA/b4naNsL5aAQMK41AXpmcqGl7EXuemW/o1JNzLkpDDE5Y6y
         2sB+8/vtUHTlG8iOMVxUD3GWSsce4sdm7Lo0dZGCdr31ntM3acPJGWZPAZSj/PZdMnXB
         +YKQ==
X-Forwarded-Encrypted: i=1; AL+hErEt7KNu5/904NNelU+p98IUl33h5X9izCF2knxCJs68mNFfyvADnjhwj849NuiGxTkg0yAkZubCGhzLEvULAmQt@lists.infradead.org
X-Gm-Message-State: AB4q+uHs75rtUQOCDw/bsKrRmdJMisWQ9nJ89YS6nbt8I4FmwJQeNC4F
	6U2kz4kD/2uiqIxiBF7ZznylUq8kYshsp71uG8xPrBdxH81BFarJZX72
X-Gm-Gg: AZFdTZeZ2sNud20GEpxzswxOJoSohycaCVAXhe6lABCKdjZPJTaiNrPbLpq51CSTQUZ
	8sWbK0I9KscU1r+qItPPTTQiV2SwhhikOEn/YwyXKaSnXuAcqJ7LDlhQaFTL1VGSuaoW8meQiva
	SJ1L5T35d1gfbSrss92bgZKdQKZ1r+xVVVow7WXFUogKAu/zl6VB8bSbGs3kpXtI7ikEaTK77y4
	To8DkSMgavZRNvV7Rnw5sBU1ouH22OThxLtznFLrScOyWQ3nY5+XohfyEHTlKGYH4Wvkn/RPCpP
	nA9V5IZzErnX7Kah6O09p9xNjAwRqTzLR9Aov/R9V+7/LxM2ZPRCpuo4EgCRFIQMREKzmRTywXL
	HLRIvj+2900AXQ9TdcB5KrIoOMvPuKcSI64UmDK+4vVDkRBSbXph9umgsy/c3wyY+YMxt9RHzUb
	Go7seg832W7i97By6mdL5yyg+uh5JFTqH0RNBWpsnvoW3IjFxBNHa182SXxoKiC7qQWg1b3tqKU
	JnNFghdd/Jd52SafFg0uS4OOane7dWTCHSoQDmwlfp60VEmWP/kvGoQ7kAS+cbGoU87mbXKZXWv
	ET/PTJLOwru7Ik/uilAGRHGBnA7wv27+6tCVrbZWUdsrWu/PW4o1tKqioPtUN91OosRprVsZeiE
	PNKTJvCpFR371TEUs/qmicte2VYzpaA5BkNbPvk1mPso=
X-Received: by 2002:a17:90b:2882:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b5e0699432mr3877289a91.46.1796460179643;
        Sat, 05 Dec 2026 00:42:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:59 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 5/5] ARM: dts: bcm47622: Add SPU-M crypto engine and PDC mailbox
Date: Sat,  5 Dec 2026 16:42:21 +0800
Message-ID: <20261205084221.1564842-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_004300_652092_B1956837 
X-CRM114-Status: GOOD (  10.02  )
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

The BCM47622 integrates an SPU-M symmetric crypto offload engine and
the iProc PDC DMA mailbox that feeds it, matching the existing
brcm,spum-crypto and brcm,iproc-pdc-mbox bindings.

Add both nodes to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 182ec9bcd3..60e1f556a1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,21 @@ psci {
 		method = "smc";
 	};
 
+	pdc: mailbox@8001c000 {
+		compatible = "brcm,iproc-pdc-mbox";
+		reg = <0x8001c000 0x448>;
+		interrupts = <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+		brcm,rx-status-len = <4>;
+		brcm,use-bcm-hdr;
+	};
+
+	crypto@8001d000 {
+		compatible = "brcm,spum-crypto";
+		reg = <0x8001d000 0x64>;
+		mboxes = <&pdc 0>;
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0


